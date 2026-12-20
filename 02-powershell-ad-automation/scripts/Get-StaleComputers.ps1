<#
.SYNOPSIS
  Lists computer accounts that have not logged on for N days.
.EXAMPLE
  .\Get-StaleComputers.ps1 -Days 90 -OutFile .\stale.csv
#>
[CmdletBinding()]
param(
    [int]$Days = 90,
    [string]$OutFile = ".\stale-computers.csv"
)
Import-Module ActiveDirectory
$cutoff = (Get-Date).AddDays(-$Days)
$result = Get-ADComputer -Filter * -Properties LastLogonDate, OperatingSystem, Enabled |
    Where-Object { $_.LastLogonDate -and $_.LastLogonDate -lt $cutoff } |
    Select-Object Name, Enabled, OperatingSystem, LastLogonDate, DistinguishedName |
    Sort-Object LastLogonDate
$result | Export-Csv -Path $OutFile -NoTypeInformation -Encoding UTF8
Write-Host "Found $($result.Count) computers older than $Days days. Saved to $OutFile"
