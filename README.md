# Windows Server 2025 — Active Directory Lab

## Project Overview

A hands-on system administration lab simulating a corporate IT infrastructure using Windows Server 2025 and VMware Workstation.

## Technologies

- Windows Server 2025 Core
- Active Directory Domain Services
- DNS Server
- Group Policy (GPO)
- PowerShell Remoting
- SMB File Server
- NTFS Permissions
- VMware Workstation

## Network Architecture

| Component | Configuration |
|---|---|
| Domain | corp.test |
| Domain Controller | DF01 |
| DC IP Address | 192.168.131.10 |
| File Server IP | 192.168.131.130 |
| Network | 192.168.131.0/24 |

## Infrastructure Diagram

```mermaid
graph TD
    A[Management Workstation] --> B[Domain Controller]
    A --> C[File Server]
    B --> C
    B --> D[Active Directory and DNS]
    C --> E[IT Share]
    C --> F[HR Share]
    C --> G[Finance Share]
```

## Organizational Structure

| Department | User | Security Group | Network Drive |
|---|---|---|---|
| IT | it.user | IT_Users | I: |
| HR | hr.user | HR_Users | H: |
| Finance | finance.user | Finance_Users | F: |

## Implemented Features

- Active Directory domain deployment
- DNS configuration
- Domain membership
- Organizational units and security groups
- User account management
- Group Policy configuration
- Remote server administration
- Department-based SMB and NTFS permissions
- Network drive mapping through AD logon scripts

## Testing Results

- [x] Domain connectivity
- [x] Secure channel verification
- [x] PowerShell remote administration
- [x] Default Domain Policy application
- [x] SMB connectivity on TCP port 445
- [x] SMB permission configuration
- [ ] End-to-end user access testing
- [ ] Automatic drive mapping verification
- [ ] HR policy verification

## Known Issues

Secure Boot is disabled in the virtual machine, resulting in SystemLog diagnostic warnings and errors.

## Project Status

Core infrastructure configured. Final user-level validation pending.

## Skills Demonstrated

Windows Server Administration, Active Directory, Networking, Access Control, PowerShell Automation and Troubleshooting.
