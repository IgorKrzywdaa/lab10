#!/bin/bash

terraform apply -auto-approve

IP=$(terraform output -raw vm_public_ip)

ansible-playbook -i "$IP," \
-u azureuser \
--private-key ~/.ssh/id_rsa \
playbook.yml

echo "Aplikacja wdrozona na: http://$IP"
