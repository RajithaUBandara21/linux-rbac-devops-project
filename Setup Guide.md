
## Setup Guide (High Level)

## Project Requirements Covered
- Create Linux groups: dev, qa, ops
- Assign permissions using: chmod, chown, groups
- Use ACLs (setfacl) for extra permissions
- Enforce password policies using PAM
- Disable inactive users automatically
- Log all sudo activity
- Create onboarding & offboarding scripts


## How to Install These Scripts on Your Server(Coppy this files your server using this command or manual)

sudo cp scripts/onboard_user.sh /usr/local/bin/onboard_user.sh
sudo cp scripts/offboard_user.sh /usr/local/bin/offboard_user.sh
sudo chmod +x /usr/local/bin/onboard_user.sh
sudo chmod +x /usr/local/bin/offboard_user.sh





## Directory Layout Used
Application directory:
- `/srv/app`
- `/srv/app/logs`



### 1. Create Groups
```bash
sudo groupadd dev
sudo groupadd qa
sudo groupadd ops

### 2.Create Users

sudo useradd -m -s /bin/bash dev1
sudo useradd -m -s /bin/bash qa1
sudo useradd -m -s /bin/bash ops1

### 3.Assign groups
sudo usermod -aG dev dev1
sudo usermod -aG qa qa1
sudo usermod -aG ops ops1

### 4.Create and Secure Application Directory
sudo mkdir -p /srv/app/logs
sudo chown -R ops1:dev /srv/app
sudo chmod 770 /srv/app

### 5.Give QA Read-only using ACL
sudo setfacl -m g:qa:rx /srv/app
sudo getfacl /srv/app


### 6.Enable Sudo Logging
sudo visudo

##add this text in text editor
Defaults logfile="/var/log/sudo.log"
%ops ALL=(ALL) ALL



### 7.Create log file

sudo touch /var/log/sudo.log
sudo chmod 600 /var/log/sudo.log
sudo chown root:root /var/log/sudo.log


###############################################
##Automation Scripts 
###############################################

##Onboard a User
sudo /usr/local/bin/onboard_user.sh dev2 dev

##Offboard a User
sudo /usr/local/bin/offboard_user.sh dev2

##Validate RBAC Setup
bash scripts/validate_rbac.sh


