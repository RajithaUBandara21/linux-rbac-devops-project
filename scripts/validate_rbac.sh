#!/bin/bash

echo "===== RBAC VALIDATION CHECK ====="

echo "[1] Checking groups..."
getent group dev
getent group qa
getent group ops

echo "[2] Checking permissions on /srv/app..."
ls -ld /srv/app

echo "[3] Checking ACL on /srv/app..."
getfacl /srv/app | grep -E "group:qa|user::|group::|other::"

echo "[4] Checking sudo logging file..."
ls -l /var/log/sudo.log

echo "[5] Checking onboarding/offboarding scripts..."
ls -l /usr/local/bin/onboard_user.sh
ls -l /usr/local/bin/offboard_user.sh

echo "===== DONE ====="
