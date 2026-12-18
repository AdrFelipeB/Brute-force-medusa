#!/bin/bash
# ==========================================================
# 01_descobrir_host.sh
# Confirma conectividade com o Metasploitable2 na rede
# host-only e mapeia as portas/serviços relevantes com Nmap.
#
# Pré-requisito: Kali e Metasploitable2 na MESMA rede
# host-only (ex: VirtualBox Host-Only Adapter, 192.168.56.0/24)
# ==========================================================

set -e

ALVO="${1:-192.168.56.101}"   # passe o IP como argumento, se for diferente

echo "[*] Testando conectividade com $ALVO..."
ping -c 3 "$ALVO"

echo ""
echo "[*] Mapeando portas e serviços..."
nmap -v -p 21,22,80,445,139 "$ALVO"
