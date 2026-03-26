# 1. Start-up Message
Write-Host "--- Starting Enterprise IT Audit ---" -ForegroundColor Cyan

# 2. Check Disk Space (IT Support Skill)
Write-Host "Checking Disk Space..." -ForegroundColor Yellow
Get-Volume | Select-Object DriveLetter, @{Name="FreeGB";Expression={"{0:N2}" -f ($_.SizeRemaining / 1GB)}}

# 3. Test Network Connectivity (Networking/VPN Skill)
$Target = "8.8.8.8" 
if (Test-Connection -ComputerName $Target -Count 1 -Quiet) {
    Write-Host "Network Connectivity: SUCCESS" -ForegroundColor Green
} else {
    Write-Host "Network Connectivity: FAILED" -ForegroundColor Red
}

# 4. Audit Admin Accounts (Cybersecurity Skill)
Write-Host "Security Audit: Local Administrators" -ForegroundColor Yellow
Get-LocalGroupMember -Group "Administrators" | Select-Object Name
