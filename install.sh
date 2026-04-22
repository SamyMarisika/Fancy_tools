#!/bin/bash
set -e

REPO_URL="https://github.com/SamyMarisika/fancy_tools.git"
SRC_DIR=~/src/fancy_tools

# Fonction utilitaire : ajoute une ligne si absente
add_if_missing() {
    grep -qF "$1" ~/.bashrc || echo "$1" >> ~/.bashrc
}

echo "=== Sauvegarde de ~/.bashrc ==="
cp ~/.bashrc ~/.bashrc.bak.$(date +%Y%m%d_%H%M%S)

echo "=== Création de ~/bin si absent ==="
mkdir -p ~/bin

echo "=== Ajout de ~/bin au PATH ==="
add_if_missing 'export PATH="$HOME/bin:$PATH"'

echo "=== Source .aliases ==="
add_if_missing 'source ~/.aliases'

echo "=== Source fancy_functions.sh ==="
add_if_missing 'source ~/src/fancy_tools/fancy_functions.sh'

echo "=== Clonage du dépôt si nécessaire ==="
if [ ! -d "$SRC_DIR" ]; then
    mkdir -p ~/src
    git clone "$REPO_URL" "$SRC_DIR"
else
    echo "Le dépôt existe déjà, aucun clonage nécessaire."
fi

echo "=== Installation terminée ==="
echo "N'oublie pas de recharger ton shell : source ~/.bashrc"
