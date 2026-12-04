require 'fileutils'
require 'rbconfig'

def run(*args)
  system(*args, exception: true)
end

library = ENV.fetch('LIBRARY_PREFIX').tr('\\', '/')
source = ENV.fetch('SRC_DIR').tr('\\', '/')
install = "#{library}/lib/klayout-ruby"
build = "#{source}/build-release"
aliases = "#{build}/lib-aliases"
FileUtils.mkdir_p(aliases)

{
  'curl.lib' => %w[libcurl.lib libcurl_imp.lib],
  'expat.lib' => %w[libexpat.lib libexpatMD.lib],
  'png.lib' => %w[libpng16.lib libpng.lib png16.lib],
  'z.lib' => %w[zlib.lib zdll.lib],
  'zlib.lib' => %w[z.lib zdll.lib],
  'git2.lib' => %w[libgit2.lib]
}.each do |name, candidates|
  next if File.file?("#{library}/lib/#{name}")

  candidate = candidates.find { |item| File.file?("#{library}/lib/#{item}") }
  FileUtils.cp("#{library}/lib/#{candidate}", "#{aliases}/#{name}") if candidate
end

ENV['INCLUDE'] = ["#{library}/include", ENV['INCLUDE']].compact.join(';')
ENV['LIB'] = [aliases, "#{library}/lib", ENV['LIB']].compact.join(';')
qmake = %w[bin/qmake6.exe lib/qt6/bin/qmake6.exe bin/qmake.exe].map { |path| "#{library}/#{path}" }
                                                           .find { |path| File.file?(path) }
abort 'Qt 6 qmake was not found' unless qmake

rb = RbConfig::CONFIG
ruby_lib = File.join(rb.fetch('libdir'), rb.fetch('LIBRUBY')).tr('\\', '/')
abort "Ruby import library missing: #{ruby_lib}" unless File.file?(ruby_lib)
ruby_version_code = rb.values_at('MAJOR', 'MINOR', 'TEENY').map(&:to_i).zip([10000, 100, 1]).sum { |part, scale| part * scale }

Dir.chdir(build) do
  run(qmake, '-spec', 'win32-msvc', '-recursive',
      'CONFIG+=release', 'CONFIG+=c++20', 'HAVE_CPP20=1', 'QMAKE_CXXFLAGS+=/std:c++20',
      "PREFIX=#{install}", "KLAYOUT_VERSION=#{ENV.fetch('PKG_VERSION')}",
      'KLAYOUT_VERSION_DATE=unknown', 'KLAYOUT_VERSION_REV=conda-forge',
      'HAVE_PYTHON=0', 'HAVE_QTBINDINGS=0', 'HAVE_RUBY=1',
      "RUBYINCLUDE=#{rb.fetch('rubyhdrdir').tr('\\', '/')}",
      "RUBYINCLUDE2=#{rb.fetch('rubyarchhdrdir').tr('\\', '/')}",
      "RUBYLIBFILE=#{ruby_lib}", "RUBYVERSIONCODE=#{ruby_version_code}",
      'HAVE_PNG=1', 'HAVE_CURL=1', 'HAVE_EXPAT=1', 'HAVE_GIT2=1',
      "INCLUDEPATH+=#{library}/include", "LIBS+=-L#{aliases}", "LIBS+=-L#{library}/lib",
      'LIBS+=-lzlib', 'LIBS+=-lpng', "#{source}/src/klayout.pro")
  run('jom', "/J#{ENV.fetch('CPU_COUNT', '2')}")
  run('jom', '/J1', 'install')
end

app = %w[klayout_app.exe klayout.exe].find { |name| File.file?("#{install}/#{name}") }
abort "KLayout executable missing from #{install}" unless app
FileUtils.mkdir_p("#{library}/bin")
File.binwrite("#{library}/bin/klayout-ruby.bat", <<~BAT.gsub("\n", "\r\n"))
  @echo off
  setlocal
  set "PATH=%~dp0..\\..\\bin;%PATH%"
  "%~dp0..\\lib\\klayout-ruby\\#{app}" %*
  exit /b %errorlevel%
BAT
