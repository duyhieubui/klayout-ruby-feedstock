@echo off
"%PREFIX%\bin\ruby.exe" "%RECIPE_DIR%\build_windows.rb"
if errorlevel 1 exit /b 1
