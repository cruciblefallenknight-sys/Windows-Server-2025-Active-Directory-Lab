# Windows Server 2025 File Server Configuration
# Run as Administrator on the domain member server

Install-WindowsFeature FS-FileServer -IncludeManagementTools

$departments = @("IT", "HR", "Finance")

foreach ($dept in $departments) {
    $path = "C:\Shares\$dept"

    New-Item -ItemType Directory -Path $path -Force

    icacls $path /grant "CORP\${dept}_Users:(OI)(CI)M" "BUILTIN\Administrators:(OI)(CI)F" "SYSTEM:(OI)(CI)F"

    if ($LASTEXITCODE -ne 0) {
        throw "Permission configuration failed: $dept"
    }

    icacls $path /inheritance:r

    if ($LASTEXITCODE -ne 0) {
        throw "Inheritance configuration failed: $dept"
    }

    New-SmbShare -Name $dept -Path $path `
        -ChangeAccess "CORP\${dept}_Users" `
        -FullAccess "BUILTIN\Administrators"
}

Get-SmbShare
Get-SmbShareAccess -Name IT,HR,Finance
