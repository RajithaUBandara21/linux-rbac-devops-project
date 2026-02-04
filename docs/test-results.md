# Test Results - Linux RBAC System

## Environment
- OS: Ubuntu 22.04
- Directory: /srv/app
- Groups: dev, qa, ops
- Users: dev1, qa1, ops1


## Test 1: Group Verification
Command:
```bash
getent group dev
getent group qa
getent group ops

##Test 2: Directory Ownership
ls -ld /srv/app

##Test 3: ACL for QA
getfacl /srv/app

##Test 4: Dev Write Access
su - dev1
touch /srv/app/dev_test.txt

##Test 5: QA Write Restriction
su - qa1
touch /srv/app/qa_test.txt

##Test 6: QA Read Access
su - qa1
ls /srv/app
cat /srv/app/dev_test.txt

##Test 7: Ops Sudo Access
su - ops1
sudo ls /root

##Test 8: Sudo Logging
sudo tail -n 20 /var/log/sudo.log

##
##
