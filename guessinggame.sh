#!/bin/bash
# guessinggame.sh
# Jeu : deviner le nombre de fichiers du répertoire actuel

# Retourne le nombre de fichiers (non cachés) du répertoire actuel
count_files() {
    find . -maxdepth 1 -type f ! -name ".*" | wc -l | tr -d ' '
}

# Vérifie que la saisie est un nombre entier positif
is_number() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

nb_files=$(count_files)
guess=""

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    read -p "Entrez votre réponse : " guess

    if ! is_number "$guess"
    then
        echo "Veuillez entrer un nombre entier positif."
    elif [[ $guess -lt $nb_files ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $nb_files ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Il y a bien $nb_files fichiers."
        break
    fi
done
