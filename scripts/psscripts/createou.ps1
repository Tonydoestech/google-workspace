#Script that allows you to create an OU with Description
#usage: .\psscripts\createou.ps1 -ouname "OU Name" -description "Description of the OU"

#param(
#    [Parameter(Mandatory)][string]$ouname,

param(
    [Parameter(Mandatory)][string]$ouname,
    [string]$parent = "",
    [string]$description = ""
)

if ($parent) {
    $path = "$parent/$ouname"
} else {
    $path = $ouname
}

gam create org $path description $description
gam info org $path