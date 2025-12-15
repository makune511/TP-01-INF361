
# README PARTIE 3 

```markdown
# Partie 3 — Orchestration avec Terraform

## Objectif
Utiliser Terraform pour orchestrer l’exécution du script Bash
sur un serveur Ubuntu distant via SSH.

---

##  Fichiers
- `main.tf`
- `variables.tf`
- `terraform.tfvars`

---

## Prérequis
- SSH fonctionnel vers la VM Ubuntu Server
- Clé SSH configurée
- Accès sudo sans mot de passe

---

## Configuration
Modifier `terraform.tfvars` :
```hcl
host             = "192.168.56.101"
user             = "makune"
private_key_path = "/home/makune/.ssh/id_ed25519"
````

---

## Exécution Terraform

```bash
cd Partie3
terraform init
terraform plan
terraform apply
```

---

