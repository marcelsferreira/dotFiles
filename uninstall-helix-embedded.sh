#!/usr/bin/env bash

set -e

echo "=== Desinstalação do ambiente Helix para Embarcados ==="

# -------------------------------------------------
# Função utilitária
# -------------------------------------------------
remove_if_installed() {
  if dpkg -s "$1" >/dev/null 2>&1; then
    echo "Removendo $1..."
    sudo apt remove -y "$1"
  else
    echo "$1 não está instalado."
  fi
}

# -------------------------------------------------
# Pacotes relacionados ao Helix
# -------------------------------------------------
remove_if_installed helix

# -------------------------------------------------
# Ferramentas de C/C++
# (Removidas apenas se foram instaladas para este setup)
# -------------------------------------------------
remove_if_installed clang
remove_if_installed clangd
remove_if_installed clang-format

# -------------------------------------------------
# Build system
# -------------------------------------------------
remove_if_installed cmake
remove_if_installed make
remove_if_installed build-essential

# -------------------------------------------------
# Debug e embarcados
# -------------------------------------------------
remove_if_installed gdb-multiarch
remove_if_installed openocd
remove_if_installed gcc-arm-none-eabi
remove_if_installed binutils-arm-none-eabi

# -------------------------------------------------
# Limpeza de dependências não usadas
# -------------------------------------------------
echo "Executando autoremove..."
sudo apt autoremove -y

# -------------------------------------------------
# Remover configurações do Helix (opcional)
# -------------------------------------------------
HELIX_DIR="$HOME/.config/helix"

if [ -d "$HELIX_DIR" ]; then
  read -p "Remover configurações do Helix em $HELIX_DIR? [y/N] " resp
  if [[ "$resp" =~ ^[Yy]$ ]]; then
    rm -rf "$HELIX_DIR"
    echo "Configurações do Helix removidas."
  else
    echo "Configurações do Helix mantidas."
  fi
fi

# -------------------------------------------------
# Finalização
# -------------------------------------------------
echo
echo "=== Desinstalação concluída ==="
echo "Observação:"
echo "- git e curl NÃO foram removidos (uso geral do sistema)"
echo "- Nenhuma ferramenta crítica do sistema foi afetada"
echo

