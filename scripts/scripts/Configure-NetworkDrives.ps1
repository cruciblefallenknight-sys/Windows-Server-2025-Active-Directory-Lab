# Active Directory Network Drive Automation
# Run on the Domain Controller

Import-Module ActiveDirectory

$path = "C:\Windows\SYSVOL\sysvol\corp.test\scripts"

'net use I: \\192.168.131.130\IT /persistent:no' | Set-Content "$path\IT.cmd" -Encoding ASCII

'net use H: \\192.168.131.130\HR /persistent:no' | Set-Content "$path\HR.cmd" -Encoding ASCII

'net use F: \\192.168.131.130\Finance /persistent:no' | Set-Content "$path\Finance.cmd" -Encoding ASCII

Set-ADUser it.user -ScriptPath "IT.cmd"
Set-ADUser hr.user -ScriptPath "HR.cmd"
Set-ADUser finance.user -ScriptPath "Finance.cmd"

Get-ADUser -Filter * -Properties ScriptPath |
    Select-Object SamAccountName,ScriptPath
