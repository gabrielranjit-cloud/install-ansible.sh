#!/bin/bash
set -e

# Logging
LOGFILE="/var/log/ansible-install.log"
exec > >(tee -a ${LOGFILE} ) 2>&1

echo "--------------------------------------------"
echo " Starting Ansible installation on Ubuntu VM "
echo "--------------------------------------------"

echo "[1/5] Updating package lists..."
sudo apt-get update -y

echo "[2/5] Installing required dependencies..."
sudo apt-get install -y software-properties-common

echo "[3/5] Adding Ansible PPA repository..."
sudo add-apt-repository --yes --update ppa:ansible/ansible

echo "[4/5] Installing Ansible..."
sudo apt-get install -y ansible

echo "[5/5] Validating installation..."
if command -v ansible >/dev/null 2>&1; then
    echo "Ansible installed successfully!"
    ansible --version
else
    echo "ERROR: Ansible installation failed"
    exit 1
fi

echo "--------------------------------------------"
echo " Ansible installation completed successfully "
echo " Logs available at: ${LOGFILE}"
echo "--------------------------------------------"
