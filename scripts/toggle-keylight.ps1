<#
.SYNOPSIS
    Toggles an Elgato Key Light Air on/off via its local plain HTTP API (port 9123).

.DESCRIPTION
    Replace <KEYLIGHT_IP> with your Key Light Air's LAN IP (or pass -IpAddress).
    No cloud account or Elgato Control Center required.

.EXAMPLE
    .\toggle-keylight.ps1
    .\toggle-keylight.ps1 -IpAddress "<KEYLIGHT_IP>" -Brightness 65 -Temperature 213
#>

param(
    [string]$IpAddress = "<KEYLIGHT_IP>",
    [ValidateRange(3, 100)]
    [int]$Brightness = 65,
    [ValidateRange(143, 344)]
    [int]$Temperature = 213
)

if ($IpAddress -eq "<KEYLIGHT_IP>" -or [string]::IsNullOrWhiteSpace($IpAddress)) {
    Write-Error "Please set -IpAddress or replace <KEYLIGHT_IP> with your Key Light Air LAN IP."
    exit 1
}

$uri = "http://${IpAddress}:9123/elgato/lights"

try {
    $state = Invoke-RestMethod -Uri $uri -Method Get -TimeoutSec 5
    $currentOn = [int]$state.lights[0].on
    $newOn = if ($currentOn -eq 1) { 0 } else { 1 }

    $payload = @{
        numberOfLights = 1
        lights = @(
            @{
                on          = $newOn
                brightness  = $Brightness
                temperature = $Temperature
            }
        )
    } | ConvertTo-Json -Depth 4 -Compress

    Invoke-RestMethod -Uri $uri -Method Put -ContentType "application/json" -Body $payload -TimeoutSec 5 | Out-Null

    $statusText = if ($newOn -eq 1) { "ON ($Brightness%, mired $Temperature)" } else { "OFF" }
    Write-Host "Key Light Air ($IpAddress): $statusText"
}
catch {
    Write-Error "Failed to reach Key Light Air at $uri : $_"
    exit 1
}
