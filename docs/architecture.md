# Architecture - Linux RBAC System

## RBAC Model
This project implements RBAC using Linux native mechanisms:

- Roles are represented as Linux groups:
  - dev
  - qa
  - ops

- Users are assigned to roles using group membership.

## Access Control Layers

### Layer 1: Ownership and Standard Permissions
- `/srv/app` is owned by:
  - user: ops1
  - group: dev

This ensures:
- Developers can modify application files
- Operations controls ownership and administration

### Layer 2: ACL (Access Control Lists)
ACLs provide additional access rules beyond standard chmod permissions.

Example:
- QA group has read-only access to `/srv/app`

### Layer 3: Privileged Access via sudo
- Only members of the `ops` group are allowed to use sudo.
- sudo activity is logged to `/var/log/sudo.log`.

### Layer 4: Authentication Security using PAM
PAM policies enforce:
- Strong password complexity
- Password expiry and rotation
- Account inactivity disabling

---

## Data and Audit Logs

### Sudo Logs
- `/var/log/sudo.log` contains all sudo commands executed by ops team.

### User Management Logs
- `/var/log/user_mgmt.log` contains onboarding and offboarding script logs.

---

## Key Outcome
This system provides:
- Least privilege access
- Auditable administrative actions
- Scalable onboarding/offboarding
- Secure authentication policies