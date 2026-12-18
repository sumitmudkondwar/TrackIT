@echo off
setlocal
pushd "%~dp0" || exit /b 1
"runtime\bin\java.exe" "-Dtrackit.port=0" "-Dtrackit.web=web" "-Dtrackit.openBrowser=true" -jar "trackit.jar"
set "TRACKIT_EXIT=%ERRORLEVEL%"
if not "%TRACKIT_EXIT%"=="0" pause
popd
exit /b %TRACKIT_EXIT%
