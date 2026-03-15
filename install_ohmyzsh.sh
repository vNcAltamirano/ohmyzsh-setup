#!/usr/bin/env bash
set -euo pipefail

echo "1. Instalando git, zsh y curl..."
if command -v sudo >/dev/null 2>&1; then SUDO="sudo"; else SUDO=""; fi
$SUDO apt update -y
$SUDO apt install -y git zsh curl ca-certificates

echo "2. Verificando versiones..."
git --version || true
zsh --version || true

echo "3. Cambiando zsh como shell por defecto..."
if command -v zsh >/dev/null 2>&1; then
  # chsh pedirá tu password en sistemas con login
  CHSHELL="$(command -v zsh)"
  if [ "${SHELL:-}" != "$CHSHELL" ]; then
    chsh -s "$CHSHELL" || true
  fi
else
  echo "Error: zsh no se encuentra instalado correctamente."
  exit 1
fi

echo "4. Instalando Oh My Zsh..."
export RUNZSH=no  # Evita cambiar a zsh automáticamente al terminar
# Si ya existe, solo actualiza
if [ -d "${ZSH:-$HOME/.oh-my-zsh}" ]; then
  git -C "${ZSH:-$HOME/.oh-my-zsh}" pull --ff-only || true
else
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

echo "5. Personalizando el tema..."
if [ -f "$HOME/.zshrc" ]; then
  sed -i 's/^ZSH_THEME=".*"/ZSH_THEME="agnoster"/' "$HOME/.zshrc"
else
  # Crear un .zshrc mínimo si no existe
  cat > "$HOME/.zshrc" <<'EOF'
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git)
source $ZSH/oh-my-zsh.sh
EOF
fi

ZSH_CUSTOM_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "6. Instalando plugin: zsh-autosuggestions..."
if [ -d "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions/.git" ]; then
  git -C "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions" pull --ff-only || true
else
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"
fi

echo "7. Instalando plugin: zsh-syntax-highlighting..."
if [ -d "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting/.git" ]; then
  git -C "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting" pull --ff-only || true
else
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting"
fi

echo "8. Agregando plugins al .zshrc..."
# Reemplaza línea plugins=… por la lista deseada
if grep -q '^plugins=' "$HOME/.zshrc"; then
  sed -i 's/^plugins=.*/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' "$HOME/.zshrc"
else
  printf '\nplugins=(git zsh-autosuggestions zsh-syntax-highlighting)\n' >> "$HOME/.zshrc"
fi

echo "9. Nota sobre recarga de configuración:"
echo "   'source ~/.zshrc' dentro de este script (bash) no afecta tu shell actual."
echo "   Abre una NUEVA sesión (o ejecuta 'zsh' ahora) para ver los cambios."

echo
echo "✅ INSTALACIÓN COMPLETA."
echo "   • Cierra sesión y vuelve a entrar, o ejecuta:  zsh"
echo "   • Verifica tu shell por defecto con:  echo \$SHELL"
echo '   • Verifica tu shell por defecto con:  chsh -s "$(which zsh)"'
