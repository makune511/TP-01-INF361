#!/usr/bin/env bash
set -euo pipefail
GROUP="${1:-students-inf-361}"
USERS_FILE="${2:-users.txt}"

getent group "$GROUP" >/dev/null || groupadd "$GROUP"

while IFS=';' read -r username password fullname phone email shell; do
  [[ -z "$username" || "$username" =~ ^# ]] && continue
  useradd -m -s /bin/bash -c "$fullname" "$username" 2>/dev/null || true
  echo "$username:$password" | chpasswd
  usermod -aG "$GROUP" "$username"
  chage -d 0 "$username"
done < "$USERS_FILE"
