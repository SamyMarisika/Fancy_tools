gco() {
  # Vérifier si on est dans un dépôt git
  if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "Erreur : vous n'êtes pas dans un dépôt Git"
    return 1
  fi

  # Récupérer la branche courante
  branch=$(git branch --show-current)

  # Vérifier si un message est fourni
  if [ -z "$1" ]; then
    echo "Erreur : veuillez fournir un message de commit"
    return 1
  fi

  # Faire le commit avec format
  git commit -m "[$branch] $1"
}
