# README GLOBAL — `README.md`

# TP-01 INF361 — Automatisation de l’administration système Linux

## Objectif du TP
Ce TP vise à automatiser la création et la gestion des utilisateurs Linux
en utilisant trois outils complémentaires :
- Bash (approche impérative)
- Ansible (approche déclarative)
- Terraform (orchestration via SSH)

Le projet met également en œuvre les bonnes pratiques de sécurité
et de validation des opérations d’administration système.


## Structure du projet

TP-01-INF361/
├── README.md
├── Partie0/        # Sécurisation SSH (théorie)
├── Partie1/        # Automatisation Bash
├── Partie2/        # Automatisation Ansible
└── Partie3/        # Orchestration Terraform


## Prérequis
- Ubuntu Server 20.04 ou plus
- Accès sudo
- OpenSSH fonctionnel
- Git
- Ansible (Partie 2)
- Terraform (Partie 3)

## Environnement de test
Le TP est conçu pour être testé sur :
- une VM Ubuntu Server sous VirtualBox
- une connexion SSH locale (Host-only Adapter)

---

## Ordre conseillé d’exécution
1. Partie 1 : Script Bash
2. Partie 2 : Playbook Ansible
3. Partie 3 : Terraform

