#!/bin/bash

USER=$1

passwd -l "$USER"
chage -E 0 "$USER"

echo "User $USER offboarded"
