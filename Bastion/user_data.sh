#!/bin/bash

hostnamectl set-hostname bastion

dnf install -y htop


cat > /etc/motd << 'EOF'

  ==========================================
     BASTION HOST — Nikita's DevOps Lab
     Terraform Final Project
  ==========================================
     You're inside the VPC. Jump wisely)))).

EOF