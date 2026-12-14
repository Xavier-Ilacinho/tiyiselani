@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "PATH=%USERPROFILE%\dev\flutter\bin;%PATH%"
echo A preparar o Tiyiselani (a primeira vez pode demorar alguns minutos)...
(
call flutter create . --platforms=android --org com.example --project-name tiyiselani
call flutter pub get
call flutter analyze
call flutter test
) > preparar.log 2>&1
echo.
findstr /i /c:"No issues found" /c:"All tests passed" /c:"error" /c:"Some tests failed" /c:"issues found" preparar.log
echo.
echo Resultado completo em preparar.log
pause
