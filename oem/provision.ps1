$ErrorActionPreference = 'Stop'

# Chocolatey
[System.Net.ServicePointManager]::SecurityProtocol = `
    [System.Net.SecurityProtocolType]::Tls12

if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString(
        'https://community.chocolatey.org/install.ps1'
    ))
}

# Development toolchain
& "$env:ProgramData\chocolatey\bin\choco.exe" install `
    git `
    gh `
    temurin17 `
    python314 `
    -y

if ($LASTEXITCODE -notin @(0, 1641, 3010)) {
    throw "Chocolatey installation failed: $LASTEXITCODE"
}

# OpenSSH
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0

Start-Service sshd
Set-Service sshd -StartupType Automatic

# PowerShell as default SSH shell
New-ItemProperty `
    -Path "HKLM:\SOFTWARE\OpenSSH" `
    -Name DefaultShell `
    -Value "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" `
    -PropertyType String `
    -Force

# Workspace
New-Item -ItemType Directory -Path C:\dev -Force
