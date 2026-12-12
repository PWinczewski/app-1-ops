
$ErrorActionPreference = "Stop"
$appid = 570

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid"

$response = Invoke-RestMethod `
    -Uri $url `
    -Method Get `
    -UseBasicParsing `
    -TimeoutSec 20

Write-Host "Game ID: $appid"
Write-Host "Players online: $($response.response.player_count)"
