
$ErrorActionPreference = "Stop"

$konfiguracja = Get-Content -LiteralPath "steam/gra.json" -Raw
$gra = $konfiguracja | ConvertFrom-Json

$url = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$($gra.appid)&count=1&maxlength=300&feeds=steam_community_announcements"

$response = Invoke-RestMethod `
    -Uri $url `
    -Method Get `
    -UseBasicParsing `
    -TimeoutSec 20

$news = $response.appnews.newsitems[0]

Write-Host "Game: $($gra.nazwa)"
Write-Host "Game ID: $($gra.appid)"
Write-Host "News title: $($news.title)"
Write-Host "News URL: $($news.url)"
