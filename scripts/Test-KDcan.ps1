# Read-only USB diagnostic inventory. Windows PowerShell 5.1 or later.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
try {
    $devices = @(Get-PnpDevice -PresentOnly)
    $ports = @($devices | Where-Object { $_.Class -eq 'Ports' })
    $ftdi = @($devices | Where-Object { $_.InstanceId -match 'VID_0403|FTDIBUS' })
    Write-Host '=== Present serial ports ==='
    if ($ports.Count) {
        $ports | Select-Object Status,FriendlyName | Format-Table -AutoSize
    } else { Write-Host 'No present serial ports found.' }
    Write-Host '=== FTDI-related devices ==='
    if ($ftdi.Count) {
        $ftdi | Select-Object Status,FriendlyName,@{Name='HardwareID';Expression={($_.InstanceId -split '\\')[1] -replace '\+.*$',''}} | Format-Table -AutoSize
    } else { Write-Host 'No FTDI-related devices found.' }
    Write-Host '=== USB devices with reported problems ==='
    $devices | Where-Object { $_.InstanceId -like 'USB\*' -and $_.Status -ne 'OK' } | Select-Object Status,FriendlyName | Format-Table -AutoSize
    Write-Host 'USB enumeration does not verify K-line, pin bridging or vehicle communication.'
} catch {
    Write-Error $_
    exit 1
}
