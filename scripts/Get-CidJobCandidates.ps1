# Offline job inventory for a BMW EDIABAS module description file (.prg).
# Reads a local file only. It never opens a COM port or talks to a vehicle.
# Windows PowerShell 5.1 or later.
#
# PRG files store their job descriptions XOR-encoded with 0xF7 (the scheme
# EdiabasLib decodes). This script decodes them in memory, lists each job's
# name, arguments and first comment, and labels each job with a conservative,
# heuristic risk class. The labels are a starting point for manual review,
# not permission to run anything.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$PrgPath,
    # Show every argument and result for these jobs.
    [string[]]$Job
)
$ErrorActionPreference = 'Stop'
# powershell.exe -File passes "A,B" as one string.
$Job = @($Job | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$p =(Resolve-Path -LiteralPath $PrgPath).Path
if ([IO.Path]::GetExtension($p) -ine '.prg') { throw 'Select a .prg file.' }

Write-Host "File: $([IO.Path]::GetFileName($p))"
Write-Host "SHA256: $((Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash)"

$b = [IO.File]::ReadAllBytes($p)
for ($i = 0; $i -lt $b.Length; $i++) { $b[$i] = $b[$i] -bxor 0xF7 }
$text = [Text.Encoding]::GetEncoding(1252).GetString($b)

# Each job's metadata is a run of KEY:value lines starting with JOBNAME:.
$fields = '^(JOBCOMMENT|ARG|ARGTYPE|ARGCOMMENT|RESULT|RESULTTYPE|RESULTCOMMENT):(.*)$'
$jobs = foreach ($block in ($text -split 'JOBNAME:') | Select-Object -Skip 1) {
    $lines = @($block -split '[\r\n\x00]+' | Where-Object { $_ })
    $entry = [ordered]@{ Name = $lines[0].Trim(); Comments = @(); Args = @(); Results = @() }
    foreach ($line in $lines | Select-Object -Skip 1) {
        if ($line -notmatch $fields) { break }
        $key = $Matches[1]; $val = $Matches[2].Trim()
        switch ($key) {
            'JOBCOMMENT' { $entry.Comments += $val }
            'ARG' { $entry.Args += [ordered]@{ Name = $val; Type = ''; Comment = @() } }
            'ARGTYPE' { if ($entry.Args) { $entry.Args[-1].Type = $val } }
            'ARGCOMMENT' { if ($entry.Args) { $entry.Args[-1].Comment += $val } }
            'RESULT' { $entry.Results += [ordered]@{ Name = $val; Type = ''; Comment = @() } }
            'RESULTTYPE' { if ($entry.Results) { $entry.Results[-1].Type = $val } }
            'RESULTCOMMENT' { if ($entry.Results) { $entry.Results[-1].Comment += $val } }
        }
    }
    $entry
}

if (-not $jobs) {
    Write-Host 'No job metadata found. The file may use a different encoding; inspect it with an offline PRG-aware viewer.'
    exit 1
}

function Get-JobClass($j) {
    $comments = $j.Comments -join ' '
    # Checked first so that anything that writes, clears, flashes, resets or changes modes is never labelled read-only.
    # Names catch write jobs (including coding writes C_*_SCHREIBEN / C_*_AUFTRAG); comments catch write services.
    if ($j.Name -match 'SCHREIBEN|LOESCHEN|FLASH|AUTHENTISIERUNG|_SETZEN|RESET|ENERGIESPARMODE|SLEEP_MODE|NORMALER_DATENVERKEHR|DIAGNOSE_MODE|_AUFTRAG$|^SET_|GENERATE|REMOTE|SWL|BOOT' -or
        $comments -match '(?i)WriteMemory|WriteData|ECUReset|ClearDiagnostic|RequestDownload|TransferData') {
        return 'DO NOT RUN: write/clear/reset/mode'
    }
    if ($j.Name -like 'STEUERN*') { return 'ACTUATOR: needs reviewed test plan' }
    if ($j.Name -match '^(STATUS_|IDENT$|FS_LESEN|IS_LESEN|INFO$)' -or $j.Name -match '_LESEN$') { return 'read' }
    if ($j.Name -match '^(INITIALISIERUNG|DIAGNOSE_AUFRECHT|DIAGNOSE_ENDE)$') { return 'session' }
    return 'UNCLASSIFIED: treat as write'
}

Write-Host "Jobs found: $(@($jobs).Count). Risk classes are name/comment heuristics; review before use."
Write-Host ''

if ($Job) {
    foreach ($j in $jobs | Where-Object { $Job -contains $_.Name }) {
        Write-Output "=== $($j.Name)  [$(Get-JobClass $j)]"
        $j.Comments | ForEach-Object { Write-Output "  $_" }
        foreach ($a in $j.Args) { Write-Output "  ARG    $($a.Name) ($($a.Type)): $($a.Comment -join ' ')" }
        foreach ($r in $j.Results) { Write-Output "  RESULT $($r.Name) ($($r.Type)): $($r.Comment -join ' ')" }
        Write-Output ''
    }
} else {
    $jobs | ForEach-Object {
        [pscustomobject]@{
            Job       = $_.Name
            Class     = Get-JobClass $_
            Arguments = (@($_.Args | ForEach-Object { $_.Name }) -join ',')
            Summary   = ($_.Comments | Where-Object { $_ -notmatch '^(KWP2000|-->|\$)' } | Select-Object -First 1)
        }
    } | Format-Table -AutoSize -Wrap | Out-String -Width 220 | Write-Output
}

Write-Host 'No vehicle communication performed. A job name is not a verified procedure: do not run jobs from this list without a reviewed plan.'
