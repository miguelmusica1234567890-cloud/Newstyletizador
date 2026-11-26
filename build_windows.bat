@echo off
echo === Newstyletizador: compilando (la primera vez tarda varios minutos) ===
cmake -B build -G "Visual Studio 17 2022" -A x64
if errorlevel 1 goto fail
cmake --build build --config Release --parallel
if errorlevel 1 goto fail
echo.
echo LISTO. Tu plugin esta en:
echo   build\Newstyletizador_artefacts\Release\VST3\Newstyletizador.vst3
echo Copialo a:  C:\Program Files\Common Files\VST3\
pause
exit /b 0
:fail
echo.
echo Algo ha fallado. Revisa los mensajes de arriba.
pause
exit /b 1
