#!/usr/bin/env bash
set -euo pipefail

# Resolve the absolute path of the directory containing this script
REPO_VIM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_VIMRC="${REPO_VIM_DIR}/vimrc"
TARGET_VIMRC="${HOME}/.vimrc"
PLUG_PATH="${HOME}/.vim/autoload/plug.vim"

# 1. Verify the source vimrc exists in your repo
if [[ ! -f "$SOURCE_VIMRC" ]]; then
    echo "Error: Cannot find ${SOURCE_VIMRC}" >&2
    exit 1
fi

# 2. Backup existing .vimrc (if it's a real file and not already a symlink)
if [[ -f "$TARGET_VIMRC" && ! -L "$TARGET_VIMRC" ]]; then
    BACKUP_FILE="${TARGET_VIMRC}.bak.$(date +%Y%m%d_%H%M%S)"
    echo "Backing up existing .vimrc to ${BACKUP_FILE}..."
    mv "$TARGET_VIMRC" "$BACKUP_FILE"
fi

# 3. Create or update the symlink
echo "Linking ${SOURCE_VIMRC} -> ${TARGET_VIMRC}..."
ln -sfn "$SOURCE_VIMRC" "$TARGET_VIMRC"

echo "Vim environment initialization is complete."
echo "Open vim to complete environment preparation."

