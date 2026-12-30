# ⚡ Instalador Oh My Zsh + Tema + Plugins

Script de instalación para configurar **Oh My Zsh** con el tema **agnoster** y los plugins:
- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

Funciona en Ubuntu (22.04+). Requiere `apt`.

---

## 🚀 Instalación rápida (curl | bash)

> Reemplaza `TU_USUARIO` y `TU_REPO` por los tuyos si hiciste fork.

```bash
curl -fsSL https://raw.githubusercontent.com/vNcAltamirano/ohmyzsh-setup/main/install_ohmyzsh_ok.sh | bash
```
---

## 🚀 Instalación de Tipografías nacesarias

### 1. Crea la carpeta de fuentes local y descarga FiraCode Nerd Font

```bash
mkdir -p ~/.local/share/fonts/FiraCode
wget -qO /tmp/FiraCode.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.zip
```

### 2. Descomprime y actualiza la caché de fuentes del sistema

```bash
unzip -o -q /tmp/FiraCode.zip -d ~/.local/share/fonts/FiraCode
rm /tmp/FiraCode.zip
fc-cache -fv
```
