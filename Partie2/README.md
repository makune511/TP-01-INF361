# README PARTIE 2 

```markdown
# Partie 2 — Automatisation avec Ansible

## Objectif
Réaliser la même opération que la Partie 1,
mais de manière déclarative et idempotente avec Ansible.

---

## Fichiers
- `create_users.yml` : playbook Ansible
- `inventory.ini` : inventaire des hôtes
- `users.txt` : fichier des utilisateurs

---

## 🛠️ Configuration de l’inventaire (local)
```ini
[serveurs]
localhost ansible_connection=local
````

---

## Exécution du playbook

```bash
cd Partie2
ansible-playbook -i inventory.ini create_users.yml --ask-become-pass
```

---

## Vérification

```bash
ansible all -i inventory.ini -m command -a "id makune" --become
```

---

##  Avantages d’Ansible

* Idempotence
* Automatisation propre
* Adapté aux environnements multi-serveurs

````

---

