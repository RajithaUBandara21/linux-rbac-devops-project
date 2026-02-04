# linux-rbac-devops-project

# Linux RBAC System (DevOps Project)

## Overview
This project implements a Role-Based Access Control (RBAC) system using native Linux tools.  
It mimics a real-world DevOps task where multiple engineering teams require different access levels on Linux servers.

The system provides:
- Group-based RBAC roles (dev, qa, ops)
- Secure permission management using chmod/chown and ACLs
- Strong password policies using PAM
- Automated onboarding and offboarding scripts
- Sudo activity logging for auditing and compliance

---

## Real-World Scenario
A growing engineering organization requires:
- Secure access control for dev, qa, and ops teams
- Strong password policies and account lifecycle control
- Auditable sudo operations
- Automated onboarding and offboarding

---

## Tech Used
- Linux (Ubuntu 22.04 recommended)
- Groups, chmod, chown
- ACL (setfacl/getfacl)
- PAM password policies
- sudo logging
- Bash automation scripts

---

## Roles
| Role | Linux Group | Access |
|------|------------|--------|
| Developers | dev | Read/Write access to application directory |
| QA | qa | Read-only access to application directory |
| Operations | ops | Full sudo access |

---

## Project Requirements Covered
- Create Linux groups: dev, qa, ops
- Assign permissions using: chmod, chown, groups
- Use ACLs (setfacl) for extra permissions
- Enforce password policies using PAM
- Disable inactive users automatically
- Log all sudo activity
- Create onboarding & offboarding scripts

## ############################################### 
<!-- ######################################### -->
## Follow Setup Guide for test this Project
<!-- ######################################### -->
## ###############################################