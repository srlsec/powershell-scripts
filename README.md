# Powershell Scripts for Sys Admins
### Powershell policy execution bypass
```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser 
```
### Check System Info
```
Min
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/sysinfo-min.ps1").Content
Max
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/systeminfo.ps1").Content
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/systeminfo.ps1" -UseBasicParsing).Content
```
### Clear Caches, Optimize Memory and Free DiskSpace
```
irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Clear-Caches.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Clear-Caches.ps1))) -Preview -All

irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Optimize-Memory.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Optimize-Memory.ps1))) -ClearClipboard

irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Free-DiskSpace.ps1 | iex
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Clear-Caches.ps1))) -All
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/srlsec/powershell-scripts/main/scripts/Free-DiskSpace.ps1))) -DiskCleanup -ComponentCleanup
```
### Activate Windows / Office
```
irm https://get.activated.win | iex
```
### Allow insecure guest logons 
```
Powershell run as administrator

Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force
Set-SmbServerConfiguration -RequireSecuritySignature $false -Force
```
### Install MS365
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-MS365.ps1").Content
```

### Install AnyDesk
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-AnyDesk.ps1").Content
```

### Install UltraViewer
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-UltraViewer.ps1").Content
```

### Install Rustdesk
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-RustDesk.ps1").Content
```

### Install TeamViewer
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-TeamViewer.ps1").Content
```

### Install Quick Heal Internet Security Essentials
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-QuickHeal.ps1").Content
```

### Install Google Chrome
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Chrome.ps1").Content
```

### Install Brave
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Brave.ps1").Content
```

### Install Firefox Browser
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Firefox.ps1").Content
```

### Install Avast Free Antivirus
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Avast.ps1").Content
```

### Install Termius
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/Install-Termius.ps1").Content
```

### Download Adobe Acrobat Reader DC 2019 
```
https://mega.nz/file/0XxkwZza#wPUfE4lAoAsw9tn_0yvqgOwU2jVC8z0os91LP5-B3ks
```

### Download Anydesk 5.0.2 
```
https://mega.nz/file/cSgFDbQA#Tj_Z-kuCVlJ3gTnAgQzd6QAdBiPBAGi41r4y1bkhrvM
```
### Download Termius Horizontal Tabs
```
https://mega.nz/file/xL40mYzR#SqnzyOMaepm8yPozbZ0GFfBcJyDToxuoY7WxT0WJ9G4
```
### Download MS Office 2019
```
https://mega.nz/file/AawWAJLa#3ta2qQT3T9do6JW9tEps3xEsadB25rMy_WA0LWLymJg
```
### Check Windows License
```
iex (iwr -Uri "https://raw.githubusercontent.com/srlsec/powershell-scripts/refs/heads/main/scripts/activation-check.ps1").Content
```
