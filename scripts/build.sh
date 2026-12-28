#!/bin/bash
# Uso: build.sh windows|linux|tudo. Chamado pelo iniciar.cmd, dentro do Arch.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
target=${1:-windows}

if [ "$(cat /etc/opengl-setup 2>/dev/null)" != "$(sha256sum scripts/setup-arch.sh | cut -d' ' -f1)" ]; then
  echo "== Preparando o Arch (demora alguns minutos)"
  bash scripts/setup-arch.sh
fi

# O projeto está no disco do Windows, com outro dono; os intermediários ficam no disco do Linux, bem mais rápido.
build() {
  local name=$1 exe=$2
  shift 2
  local work=/var/cache/opengl-build/$name out=$root/build/$name
  echo "== Compilando para $name"
  cmake -S "$root" -B "$work" -G Ninja -DCMAKE_BUILD_TYPE=Release "$@"
  cmake --build "$work"
  mkdir -p "$out"
  cp "$work/$exe" "$out/"
  rm -rf "$out/res"
  cp -r "$root/res" "$out/res"
  echo "== Pronto: build/$name/$exe"
}

case $target in
  windows | linux | tudo) ;;
  *) echo "Uso: iniciar [windows|linux|tudo]" >&2; exit 2 ;;
esac
if [ "$target" != linux ]; then
  build windows opengl.exe -DCMAKE_TOOLCHAIN_FILE="$root/cmake/mingw.cmake"
fi
if [ "$target" != windows ]; then
  build linux opengl
fi

# O clangd do editor lê as opções da versão Linux; configura mesmo quando só a do Windows foi compilada.
linux_work=/var/cache/opengl-build/linux
if [ ! -f "$linux_work/compile_commands.json" ]; then
  cmake -S "$root" -B "$linux_work" -G Ninja -DCMAKE_BUILD_TYPE=Release
fi
cp "$linux_work/compile_commands.json" "$root/build/"
