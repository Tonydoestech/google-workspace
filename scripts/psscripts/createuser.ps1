#script to create a new user in a specified OU
#usage: .\scripts\psscripts\createuser.ps1 -firstname "First Name" -lastname "Last Name" 
#-email "user@example.com" -ou "OU Name"

param(
    [Parameter(Mandatory)][string]$firstname,
    [Parameter(Mandatory)][string]$lastname,
    [Parameter(Mandatory)][string]$email,
    [Parameter(Mandatory)][string]$ou
)