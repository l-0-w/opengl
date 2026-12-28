@echo off
rem Remove do WSL o Arch "opengl-arch" criado pelo iniciar.cmd. Nao mexe no projeto nem em outras distribuicoes.
setlocal
set "DISTRO=opengl-arch"

wsl -d %DISTRO% -u root -- true <nul >nul 2>&1
if %errorlevel% neq 0 (
  echo O sistema "%DISTRO%" nao foi encontrado no WSL.
  pause
  exit /b 0
)

echo Isto apaga o sistema "%DISTRO%" do WSL e tudo que ha dentro dele.
echo A pasta do projeto e a pasta build continuam aqui.
set "RESPOSTA="
set /p "RESPOSTA=Digite SIM para confirmar: "
if /i not "%RESPOSTA%"=="SIM" (
  echo Cancelado.
  pause
  exit /b 1
)

wsl --unregister %DISTRO%
if %errorlevel% neq 0 (
  echo Nao foi possivel remover; veja a mensagem acima.
  pause
  exit /b 1
)
echo Removido. Para criar de novo, rode o iniciar.cmd.
pause
