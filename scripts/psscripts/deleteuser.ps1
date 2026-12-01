#deleteuser.ps1 - How to delete a user using GAM7
# Usage: .\scripts\psscripts\deleteuser.ps1 -UserEmail example@saguaroflows.com
#Get-Content .\scripts\psscripts\deleteuser.ps1


param(
    [Parameter(Mandatory)][string]$UserEmail
)

$confirm = Read-Host "Type YES to permanently delete $UserEmail"

if ($confirm -ne "YES") {
    Write-Host "Cancelled. Nothing was deleted."
    exit
}
gam delete user $UserEmail