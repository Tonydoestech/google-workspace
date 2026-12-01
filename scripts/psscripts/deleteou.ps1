#Script to delete an OU
#usage: .\scripts\psscripts\deleteou.ps1 -ouname "OU Name"

#cd to the directory where the script is located before running it.

param(
    [Parameter(Mandatory)][string]$ouname,
    [string]$parent = ""
)

if ($parent) {
    $path = "$parent/$ouname"
} else {
    $path = $ouname
}

$confirm = Read-Host "Are you sure you want to delete the OU '$path'?"

if ($confirm -ceq "YES") {
    gam delete org $path
    Write-Host "OU '$path' has been deleted."
} else {
    Write-Host "Deletion of OU '$path' has been canceled."
}