#!/bin/bash

set -e  # Salir si ocurre un error

echo "1. Instalando git y zsh..."
sudo apt update
sudo apt install -y git zsh curl

echo "2. Verificando versiones..."
git --version
zsh --version

echo "3. Cambiando zsh como shell por defecto..."
if command -v zsh >/dev/null 2>&1; then
  chsh -s "$(which zsh)"
else
  echo "Error: zsh no se encuentra instalado correctamente."
  exit 1
fi

echo "4. Instalando Oh My Zsh..."
export RUNZSH=no  # Prevenir que se cambie al shell automáticamente
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

echo "5. Personalizando el tema..."
sed -i 's/^ZSH_THEME=".*"/ZSH_THEME="agnoster"/' ~/.zshrc

echo "6. Instalando plugin: zsh-autosuggestions..."
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"

echo "7. Instalando plugin: zsh-syntax-highlighting..."
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"

echo "8. Agregando plugins al .zshrc..."
# Evita duplicados y asegura la inserción correcta
sed -i '/^plugins=/c\plugins=(git zsh-autosuggestions zsh-syntax-highlighting)' ~/.zshrc

echo "9. Recargando configuración..."
source ~/.zshrc

echo ""
echo "INSTALACIÓN COMPLETA. Por favor, cierra la sesión y vuelve a iniciarla para usar Zsh como tu shell por defecto."
echo "Luego puedes verificar con: echo \$SHELL"
echo "9. Nota sobre recarga de configuración:"
echo "   'source ~/.zshrc' dentro de este script (bash) no afecta tu shell actual."
echo "   Abre una NUEVA sesión (o ejecuta 'zsh' ahora) para ver los cambios."

echo
echo "✅ INSTALACIÓN COMPLETA."
echo "   • Cierra sesión y vuelve a entrar, o ejecuta:  zsh"
echo "   • Verifica tu shell por defecto con:  echo \$SHELL"
echo "   • Ejecuta:  chsh -s '$(which zsh)'"


