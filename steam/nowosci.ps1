
$ErrorActionPreference = "Stop"
$appid = 570

$url = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements"

$response = Invoke-RestMethod `
    -Uri $url `
    -Method Get `
    -UseBasicParsing `
    -TimeoutSec 20

$news = $response.appnews.newsitems[0]

Write-Host "News title: $($news.title)"
Write-Host "News URL: $($news.url)"
