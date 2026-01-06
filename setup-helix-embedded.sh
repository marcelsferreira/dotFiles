#!/usr/bin/env bash

set -e

echo "=== Preparando ambiente Helix para Embarcados (C/C++ / ARM) ==="

# -------------------------------------------------
# Atualização do sistema
# -------------------------------------------------
sudo apt update

# -------------------------------------------------
# Função utilitária
# -------------------------------------------------
install_if_missing() {
  if ! dpkg -s "$1" >/dev/null 2>&1; then
    echo "Instalando $1..."
    sudo apt install -y "$1"
  else
    echo "$1 já está instalado."
  fi
}

# -------------------------------------------------
# Pacotes essenciais
# -------------------------------------------------
ESSENTIAL_PACKAGES=(
  git
  curl
  build-essential
  cmake
  make
  clang
  clangd
  clang-format
  gdb-multiarch
  openocd
)

for pkg in "${ESSENTIAL_PACKAGES[@]}"; do
  install_if_missing "$pkg"
done

# -------------------------------------------------
# Toolchain ARM
# -------------------------------------------------
if ! command -v arm-none-eabi-gcc >/dev/null 2>&1; then
  echo "Instalando toolchain ARM (arm-none-eabi)..."
  sudo apt install -y gcc-arm-none-eabi binutils-arm-none-eabi
else
  echo "Toolchain ARM já instalada."
fi

# -------------------------------------------------
# Helix Editor
# -------------------------------------------------
if ! command -v hx >/dev/null 2>&1; then
  echo "Instalando Helix Editor..."
  sudo apt install -y helix
else
  echo "Helix já está instalado."
fi

# -------------------------------------------------
# Diretórios de configuração do Helix
# -------------------------------------------------
HELIX_DIR="$HOME/.config/helix"

if [ ! -d "$HELIX_DIR" ]; then
  echo "Criando diretório $HELIX_DIR"
  mkdir -p "$HELIX_DIR"
fi

# -------------------------------------------------
# Copiar configs
# -------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -f "$SCRIPT_DIR/config.toml" ]; then
  cp "$SCRIPT_DIR/config.toml" "$HELIX_DIR/config.toml"
  echo "config.toml copiado."
else
  echo "config.toml não encontrado (ignorado)."
fi

if [ -f "$SCRIPT_DIR/languages.toml" ]; then
  cp "$SCRIPT_DIR/languages.toml" "$HELIX_DIR/languages.toml"
  echo "languages.toml copiado."
else
  echo "languages.toml não encontrado (ignorado)."
fi

# -------------------------------------------------
# Finalização
# -------------------------------------------------
echo
echo "=== Ambiente Helix para Embarcados pronto ==="
echo "Verifique:"
echo " - hx --health"
echo " - clangd --version"
echo " - arm-none-eabi-gcc --version"
echo

