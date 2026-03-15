#!/usr/bin/env bash
set -euo pipefail

echo "1. Instalando git, zsh y curl..."
if command -v sudo >/dev/null 2>&1; then SUDO="sudo"; else SUDO=""; fi
$SUDO apt update -y
$SUDO apt install -y git zsh curl ca-certificates

echo "2. Verificando versiones..."
git --version || true
zsh --version || true

echo "3. Instalando Oh My Zsh..."
export RUNZSH=no  # Evita que el instalador de OMZ tome el control de la terminal
if [ -d "${ZSH:-$HOME/.oh-my-zsh}" ]; then
  echo "Oh My Zsh ya existe, actualizando..."
  git -C "${ZSH:-$HOME/.oh-my-zsh}" pull --ff-only || true
else
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "4. Personalizando el tema..."
if [ -f "$HOME/.zshrc" ]; then
  sed -i 's/^ZSH_THEME=".*"/ZSH_THEME="agnoster"/' "$HOME/.zshrc"
else
  cat > "$HOME/.zshrc" <<'EOF'
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git)
source $ZSH/oh-my-zsh.sh
EOF
fi

ZSH_CUSTOM_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "5. Instalando plugin: zsh-autosuggestions..."
if [ -d "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions/.git" ]; then
  git -C "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions" pull --ff-only || true
else
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"
fi

echo "6. Instalando plugin: zsh-syntax-highlighting..."
if [ -d "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting/.git" ]; then
  git -C "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting" pull --ff-only || true
else
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting"
fi

echo "7. Agregando plugins al .zshrc..."
if grep -q '^plugins=' "$HOME/.zshrc"; then
  sed -i 's/^plugins=.*/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' "$HOME/.zshrc"
else
  printf '\nplugins=(git zsh-autosuggestions zsh-syntax-highlighting)\n' >> "$HOME/.zshrc"
fi

# --- PASO FINAL: CAMBIO DE SHELL ---
echo "8. Cambiando zsh como shell por defecto..."
if command -v zsh >/dev/null 2>&1; then
  CHSHELL="$(command -v zsh)"
  # Comparamos el shell actual. Si no es zsh, procedemos.
  if [[ "$SHELL" != *"/zsh" ]]; then
    echo "Se te pedirá tu contraseña para cambiar el shell por defecto:"
    # Redirigimos la entrada desde la terminal física para que no se ignore
    chsh -s "$CHSHELL" < /dev/tty || echo "⚠️ No se pudo cambiar el shell automáticamente. Intenta: chsh -s $(which zsh)"
  fi
else
  echo "Error: zsh no se encuentra instalado correctamente."
  exit 1
fi

echo
echo "✅ INSTALACIÓN COMPLETA."
echo "   • Abre una NUEVA terminal o ejecuta: zsh"
echo "   • Para confirmar el cambio definitivo tras reiniciar, usa: echo \$SHELL"
