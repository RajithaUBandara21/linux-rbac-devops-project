#!/bin/bash

USER=$1
ROLE=$2

useradd -m -s /bin/bash "$USER"
usermod -aG "$ROLE" "$USER"
passwd "$USER"

echo "User $USER onboarded as $ROLE"
