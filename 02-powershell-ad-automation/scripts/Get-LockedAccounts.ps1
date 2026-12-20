<#
.SYNOPSIS
  Shows currently locked-out user accounts and when they were locked.
#>
Import-Module ActiveDirectory
Search-ADAccount -LockedOut -UsersOnly |
    Get-ADUser -Properties LockedOut, LastBadPasswordAttempt, BadLogonCount |
    Select-Object SamAccountName, Name, LastBadPasswordAttempt, BadLogonCount |
    Sort-Object LastBadPasswordAttempt -Descending |
    Format-Table -AutoSize
