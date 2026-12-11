# Active Directory Infrastructure Diagnostics
# Run on the Domain Controller

Import-Module ActiveDirectory

dcdiag /q

Get-ADDomain
Get-ADForest

Get-ADOrganizationalUnit -Filter *

Get-ADUser -Filter * |
    Select-Object SamAccountName,Enabled

Get-ADGroup -Filter * |
    Where-Object Name -like "*_Users"

Resolve-DnsName corp.test

Test-NetConnection 192.168.131.130 -Port 445

Get-GPO -All
