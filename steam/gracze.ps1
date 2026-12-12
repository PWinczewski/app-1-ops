
$ErrorActionPreference = "Stop"

$konfiguracja = Get-Content -LiteralPath "steam/gra.json" -Raw
$gra = $konfiguracja | ConvertFrom-Json

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$($gra.appid)"

$response = Invoke-RestMethod `
    -Uri $url `
    -Method Get `
    -UseBasicParsing `
    -TimeoutSec 20

Write-Host "Game: $($gra.nazwa)"
Write-Host "Game ID: $($gra.appid)"
Write-Host "Players online: $($response.response.player_count)"
