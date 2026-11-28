#!/usr/bin/env bash
set -euxo pipefail

klayout_dir="$PREFIX/lib/klayout-ruby"
./build.sh \
    -expert \
    -prefix "$klayout_dir" \
    -qmake "$PREFIX/bin/qmake6 -early QMAKE_CC=$CC QMAKE_CXX=$CXX -before" \
    -nopython \
    -without-qtbinding \
    -ruby "$PREFIX/bin/ruby" \
    -libpng -libcurl -libexpat \
    -option "-j${CPU_COUNT:-2}"

mkdir -p "$PREFIX/bin"
ln -s ../lib/klayout-ruby/klayout "$PREFIX/bin/klayout-ruby"
