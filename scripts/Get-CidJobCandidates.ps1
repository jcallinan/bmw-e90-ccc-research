[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$PrgPath)
$ErrorActionPreference = 'Stop'
$p = (Resolve-Path -LiteralPath $PrgPath).Path
if ([IO.Path]::GetExtension($p) -ine '.prg') { throw 'Select a PRG file.' }
$b = [IO.File]::ReadAllBytes($p)
Write-Host "File: $([IO.Path]::GetFileName($p))"
Get-FileHash -LiteralPath $p -Algorithm SHA256 | Select-Object Algorithm,Hash | Format-List
Write-Host 'Candidate strings only; not a verified EDIABAS job list.'
$s = [Text.Encoding]::ASCII.GetString($b)
$hits = @([regex]::Matches($s,'[A-Za-z_][A-Za-z0-9_]{4,100}') | ForEach-Object {$_.Value} | Where-Object {$_ -match 'STATUS|STEUERN|RESET|HELLIGKEIT|DISPLAY|TESTBILD|BACKLIGHT|LVDS|CID'} | Sort-Object -Unique)
if ($hits.Count -eq 0) { Write-Host 'No plaintext candidates found. Use an offline PRG-aware job viewer.' }
else { $hits | ForEach-Object { Write-Output $_ } }
Write-Host 'No vehicle communication performed. Do not execute candidate strings as jobs.'
