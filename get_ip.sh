#!/bin/bash

echo "Get IP addresses from Terraform"

VM_IP=$(terraform output -raw vm_ip)

#cd ../Partie5
#MONITOR_IP=$(terraform output -raw monitor_ip)

#if [ -z "$VM_IP" ] || [ -z "$MONITOR_IP" ]; then
#    echo "Error: Failed to retrieve both IP addresses"
#    exit 1
#fi

if [ -z "$VM_IP" ]; then
    echo "Error: Failed to retrieve both IP addresses"
    exit 1
fi

echo "IP K3s found : $VM_IP"
#echo "IP Monitoring found : $MONITOR_IP"

echo "Generating inventory.ini file"

#cd ..

#[monitoring]
#debian-monitor ansible_host=$MONITOR_IP

cat <<EOF > inventory.ini
[k3s_master]
debian-k3s ansible_host=$VM_IP

[all:vars]
ansible_user=vagrant
ansible_password=vagrant
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

echo "File inventory.ini updated successfully"
