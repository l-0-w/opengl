@echo off
rem Uso: iniciar (windows, linux, tudo). Sem argumento: windows.
rem Cria o Arch "opengl-arch" no WSL na primeira vez, compila o projeto, abre o VSCodium dentro dele e o programa.
setlocal
set "DISTRO=opengl-arch"
set "ALVO=%~1"
if not defined ALVO set "ALVO=windows"
if /i "%ALVO%"=="windows" set "ALVO=windows" & goto ok
if /i "%ALVO%"=="linux" set "ALVO=linux" & goto ok
if /i "%ALVO%"=="tudo" set "ALVO=tudo" & goto ok
echo Uso: iniciar [windows^|linux^|tudo]
exit /b 2

:ok
wsl -d %DISTRO% -u root -- true <nul >nul 2>&1
if %errorlevel% equ 0 goto compilar
echo == Criando o Arch Linux "%DISTRO%" no WSL
wsl --install archlinux --name %DISTRO% --no-launch
if %errorlevel% neq 0 goto erro

:compilar
wsl -d %DISTRO% -u root --cd "%~dp0." -- bash scripts/build.sh %ALVO%
if %errorlevel% neq 0 goto erro

where codium >nul 2>&1
if %errorlevel% neq 0 (
  echo VSCodium nao encontrado; pulando o editor.
  goto abrir
)
set "PASTA="
for /f "usebackq delims=" %%P in (`wsl -d %DISTRO% -u root --cd "%~dp0." -- pwd`) do set "PASTA=%%P"
if not defined PASTA goto erro
echo == Abrindo o VSCodium no WSL
call codium --remote wsl+%DISTRO% "%PASTA%"

:abrir
if "%ALVO%"=="windows" start "" /d "%~dp0build\windows" "%~dp0build\windows\opengl.exe"
if "%ALVO%"=="linux" wsl -d %DISTRO% -u root --cd "%~dp0build\linux" -- ./opengl
exit /b %errorlevel%

:erro
echo.
echo Algo falhou; veja a mensagem acima.
pause
exit /b 1
