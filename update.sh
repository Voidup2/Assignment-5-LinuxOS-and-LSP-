#!/bin/bash

if [ "$(id -u)" -ne 0 ]; then
  echo "This script must be run as root. Please use sudo."
  exit 1
fi

echo "--- Starting System Update ---"
apt update
apt upgrade -y
echo "--- Starting System Cleanup ---"
apt autoremove -y
apt clean
echo "--- System Maintenance Complete ---"

