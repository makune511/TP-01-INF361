#!/usr/bin/env bash

set -euo pipefail

USERS_FILE="${1:-users.txt}"
TARGET_GROUP="students-inf-361"

echo "=============================================="
echo " Vérification des utilisateurs et du groupe"
echo " Groupe cible : $TARGET_GROUP"
echo " Fichier source : $USERS_FILE"
echo "=============================================="
echo

ERRORS=0

# Lecture du fichier users.txt
while IFS=';' read -r username _; do
    # Ignorer lignes vides ou commentaires
    [[ -z "${username// }" ]] && continue
    [[ "${username:0:1}" == "#" ]] && continue

    printf "Utilisateur %-20s : " "$username"

    # 1️⃣ Vérifier existence
    if ! id "$username" &>/dev/null; then
        echo "N'EXISTE PAS"
        ((ERRORS++))
        continue
    fi

    # 2️⃣ Vérifier appartenance au groupe
    if id -nG "$username" | tr ' ' '\n' | grep -qx "$TARGET_GROUP"; then
        echo "existe et appartient au groupe"
    else
        echo "existe MAIS PAS dans $TARGET_GROUP"
        ((ERRORS++))
    fi

done < "$USERS_FILE"

echo
echo "=============================================="

# Résumé final
if [[ $ERRORS -eq 0 ]]; then
    echo " Tous les utilisateurs sont corrects."
    exit 0
else
    echo "$ERRORS problème(s) détecté(s)."
    exit 1
fi

