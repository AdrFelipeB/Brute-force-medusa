#!/bin/bash
# ==========================================================
# 01_descobrir_host.sh
# Descobre o IP do Metasploitable2 na rede host-only e
# mapeia portas/serviços abertos com Nmap.
#
# Pré-requisito: Kali e Metasploitable2 na MESMA rede
# host-only (ex: VirtualBox Host-Only Adapter, 192.168.56.0/24)
# ==========================================================

set -e

REDE="192.168.56.0/24"   # ajuste para a sua rede host-only

echo "[*] Varrendo a rede $REDE em busca de hosts ativos..."
sudo nmap -sn "$REDE"

echo ""
echo "[*] Depois de identificar o IP do Metasploitable2, rode:"
echo "    sudo nmap -sV -p 21,22,80,139,445,3306 <IP_DO_METASPLOITABLE>"
echo ""
echo "Portas que vamos explorar neste lab:"
echo "  21/tcp  - FTP   (vsftpd)"
echo "  80/tcp  - HTTP  (DVWA)"
echo "  139,445/tcp - SMB (Samba)"
