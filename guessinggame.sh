#!/usr/bin/env bash

count_files() {
    echo $(ls -1 | wc -l)
}

correct_answer=$(count_files)

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true
do
    read guess

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre valide."
    elif [ "$guess" -lt "$correct_answer" ]
    then
        echo "Trop bas. Essayez encore."
    elif [ "$guess" -gt "$correct_answer" ]
    then
        echo "Trop haut. Essayez encore."
    else
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers."
        break
    fi
done
