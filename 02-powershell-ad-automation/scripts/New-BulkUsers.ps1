<#
.SYNOPSIS
  Creates users from a CSV file. Test with -WhatIf first.
.DESCRIPTION
  CSV columns: GivenName,Surname,SamAccountName,OU,Password
  OU example: "OU=Staff,DC=lab,DC=local"
.EXAMPLE
  .\New-BulkUsers.ps1 -CsvPath .\users.csv -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$CsvPath)
Import-Module ActiveDirectory
foreach ($u in Import-Csv $CsvPath) {
    try {
        if (Get-ADUser -Filter "SamAccountName -eq '$($u.SamAccountName)'") {
            Write-Warning "$($u.SamAccountName) already exists, skipped."
            continue
        }
        if ($PSCmdlet.ShouldProcess($u.SamAccountName, "Create user")) {
            New-ADUser -GivenName $u.GivenName -Surname $u.Surname `
                -Name "$($u.GivenName) $($u.Surname)" -SamAccountName $u.SamAccountName `
                -UserPrincipalName "$($u.SamAccountName)@lab.local" -Path $u.OU `
                -AccountPassword (ConvertTo-SecureString $u.Password -AsPlainText -Force) `
                -ChangePasswordAtLogon $true -Enabled $true
            Write-Host "Created $($u.SamAccountName)"
        }
    } catch { Write-Error "Failed for $($u.SamAccountName): $_" }
}
