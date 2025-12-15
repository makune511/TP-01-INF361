# README PARTIE 1

# Partie 1 — Automatisation avec Bash

## Objectif
Automatiser la création des utilisateurs Linux à partir d’un fichier texte
en utilisant un script Bash exécuté avec les privilèges root.

## Fichiers
- `create_users.sh` : script de création des utilisateurs
- `users.txt` : fichier source des utilisateurs
- `verification.sh` : script de vérification

## Format du fichier users.txt

username;password;nom_complet;téléphone;email;shell


Exemple :

makune;Pass17;Makune Kougoum Bijoel;+237693560524;makunebijoel@gmail.com;/usr/bin/zsh

## Exécution du script de création

cd Partie1
chmod +x create_users.sh
sudo ./create_users.sh students-inf-361 users.txt


## Vérification des utilisateurs créés

chmod +x verification.sh
./verification.sh users.txt



## Résultat attendu

* Tous les utilisateurs existent
* Ils appartiennent au groupe `students-inf-361`
* Le changement de mot de passe est forcé


