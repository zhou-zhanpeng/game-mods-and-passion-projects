# PowerShell 7. Lecture seule. Les enseignes servent uniquement au rapprochement.
$ErrorActionPreference = 'Stop'
$catalogue = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'commerces.json') -Raw | ConvertFrom-Json
$reference = @{
    '04' = 'Osteria Schiavio'
    '05' = 'La Prep'
    '07' = 'Sushi Shop'
    '09' = 'Valentine'
    '11' = 'Au Pain Doré'
    '12' = 'Thaï Express'
    '13' = 'Subway'
    '14' = 'Cultures'
    '17' = 'Starbucks'
    '18' = 'La fabrique de Bagel'
    '19' = 'Tabagie Presse Getaway'
    '23' = 'Nettoyeur Marie-Claire'
    '28' = 'Jugo Juice'
    '29' = 'Fleuriste Botanica'
}
$html = (Invoke-WebRequest -Uri $catalogue.sources[0] -TimeoutSec 30).Content
$texte = [Net.WebUtility]::HtmlDecode(($html -replace '<[^>]+>', '|'))
$observes = @{}
foreach ($m in [regex]::Matches($texte,'\|(\d{2})[\s|]*[–—-][\s|]*([^|]+)')) {
    $id = $m.Groups[1].Value
    if ($observes.ContainsKey($id)) { throw "Repère répété : $id. Vérifier le plan." }
    $observes[$id] = $m.Groups[2].Value.Trim()
}
if ($observes.Count -lt 5) { throw 'Lecture incomplète. Vérifier le format du plan.' }
foreach ($id in (($reference.Keys + $observes.Keys) | Sort-Object -Unique)) {
    $local = $catalogue.locaux | Where-Object repere_plan -eq $id
    $etat = if (!$reference[$id]) {'Nouveau'} elseif (!$observes[$id]) {'Absent du plan'} elseif ($reference[$id] -ne $observes[$id]) {'Changement à vérifier'} else {'Identique'}
    [pscustomobject]@{Repere=$id; Activite=$local.type_initial; Etat=$etat; Plan=$observes[$id]}
}
