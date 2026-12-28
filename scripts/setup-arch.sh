#!/bin/bash
# Instala no Arch (WSL) o que o projeto precisa para compilar para Linux e Windows. Roda como root.
set -euo pipefail

if [ ! -s /etc/pacman.d/gnupg/pubring.gpg ] && [ ! -s /etc/pacman.d/gnupg/pubring.kbx ]; then
  pacman-key --init
  pacman-key --populate archlinux
fi

# O Arch não suporta atualização parcial: sempre atualize tudo ao instalar.
pacman -Sy --noconfirm --needed archlinux-keyring
pacman -Su --noconfirm --needed \
  base-devel cmake ninja git curl clang gdb \
  mingw-w64-gcc \
  mesa libglvnd libx11 libxrandr libxinerama libxcursor libxi libxext

# Marca a preparação como concluída; se este arquivo mudar, o iniciar.cmd prepara de novo.
sha256sum "$0" | cut -d' ' -f1 >/etc/opengl-setup
