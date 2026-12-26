# Comandos sueltos para el día a día. Copiar solo el que haga falta: NO ejecutar el archivo entero.

# --- Ver la ficha de un usuario (lo primero en cualquier incidencia) ---
Get-ADUser aperez -Properties LockedOut, PasswordExpired, PasswordLastSet, AccountExpirationDate |
    Select-Object Name, Enabled, LockedOut, PasswordExpired, PasswordLastSet, AccountExpirationDate
Get-ADPrincipalGroupMembership aperez | Select-Object Name

# --- Bloqueos ---
Search-ADAccount -LockedOut | Select-Object Name, SamAccountName
Unlock-ADAccount -Identity aperez

# --- Restablecer la contraseña y obligar a cambiarla ---
Set-ADAccountPassword -Identity aperez -Reset -NewPassword (Read-Host -AsSecureString "Contraseña temporal")
Set-ADUser -Identity aperez -ChangePasswordAtLogon $true

# --- Caducidad de la cuenta ---
Clear-ADAccountExpiration -Identity crodriguez

# --- Cambio de sede y de departamento ---
Get-ADUser sramos | Move-ADObject -TargetPath "OU=Sede_LasPalmas,OU=Sedes,DC=lab,DC=local"
Add-ADGroupMember    -Identity Soporte        -Members sramos
Remove-ADGroupMember -Identity Administracion -Members sramos

# --- Baja: deshabilitar y mover, no borrar ---
Disable-ADAccount -Identity msuarez
Get-ADUser msuarez | Move-ADObject -TargetPath "OU=Bajas,DC=lab,DC=local"
