
$OS = Get-CimInstance Win32_OperatingSystem
$Service = Get-CimInstance SoftwareLicensingService

$Licenses = Get-CimInstance SoftwareLicensingProduct |
    Where-Object {
        $_.ApplicationID -eq "55c92734-d682-4d71-983e-d6ec3f16059f" -and
        $_.PartialProductKey
    }

$CurrentKey = (Get-ItemProperty -Path `
    "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform" `
    -ErrorAction SilentlyContinue).BackupProductKeyDefault

$Status = @{
    0 = "Unlicensed"
    1 = "Licensed"
    2 = "Initial Grace Period"
    3 = "Additional Grace Period"
    4 = "Non-Genuine Grace Period"
    5 = "Notification"
    6 = "Extended Grace Period"
}

Write-Host "`n===== SYSTEM DETAILS =====" -ForegroundColor Cyan

Write-Host "Computer Name : $env:COMPUTERNAME"
Write-Host "Windows       : $($OS.Caption)"
Write-Host "Version       : $($OS.Version)"
Write-Host "Build Number  : $($OS.BuildNumber)"

Write-Host "`n===== CURRENT ACTIVATION KEY =====" -ForegroundColor Cyan

if ($CurrentKey) {
    Write-Host "Stored Product Key : $CurrentKey"

    $KeyMatch = $Licenses | Where-Object {
        $_.PartialProductKey -eq ($CurrentKey -split '-')[-1]
    }

    if ($KeyMatch) {
        Write-Host "Key Verification   : Partial key matches" -ForegroundColor Green
    } else {
        Write-Host "Key Verification   : Does not match installed partial key" -ForegroundColor Yellow
    }
} else {
    Write-Host "Stored Product Key : Not Found"
}

Write-Host "`n===== LICENSE DETAILS =====" -ForegroundColor Cyan

foreach ($License in $Licenses) {
    [PSCustomObject]@{
        Edition           = $License.Name
        Description       = $License.Description
        LicenseChannel    = $License.ProductKeyChannel
        ActivationStatus  = $Status[[int]$License.LicenseStatus]
        PartialProductKey = $License.PartialProductKey
        ActivationID      = $License.ID
        ProductID         = $License.ProductKeyID
        RemainingDays     = [math]::Round($License.GracePeriodRemaining / 1440, 2)
        KMSServer         = $License.KeyManagementServiceMachine
        KMSPort           = $License.KeyManagementServicePort
        DiscoveredKMS     = $License.DiscoveredKeyManagementServiceMachineName
    } | Format-List
}

Write-Host "`n===== OEM LICENSE =====" -ForegroundColor Cyan

if ($Service.OA3xOriginalProductKey) {
    Write-Host "Embedded OEM Key : Available"
    Write-Host "OEM Key          : $($Service.OA3xOriginalProductKey)"
    Write-Host "OEM Description  : $($Service.OA3xOriginalProductKeyDescription)"
} else {
    Write-Host "Embedded OEM Key : Not Found"
}

Write-Host "`n===== ACTIVATION EXPIRY =====" -ForegroundColor Cyan

cscript.exe //Nologo "$env:windir\System32\slmgr.vbs" /xpr

Write-Host "`n===== COMPLETE LICENSE INFORMATION =====" -ForegroundColor Cyan

cscript.exe //Nologo "$env:windir\System32\slmgr.vbs" /dlv
