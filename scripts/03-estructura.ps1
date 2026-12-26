# Ejecutar en DC01, como administrador. Crea las OU, los grupos y los usuarios de prueba.

$dominio = "DC=lab,DC=local"

New-ADOrganizationalUnit -Name "Sedes"          -Path $dominio
New-ADOrganizationalUnit -Name "Sede_LasPalmas" -Path "OU=Sedes,$dominio"
New-ADOrganizationalUnit -Name "Sede_Tenerife"  -Path "OU=Sedes,$dominio"
New-ADOrganizationalUnit -Name "Grupos"         -Path $dominio
New-ADOrganizationalUnit -Name "Bajas"          -Path $dominio

foreach ($grupo in "Soporte", "Administracion", "Voluntariado") {
    New-ADGroup -Name $grupo -GroupScope Global -GroupCategory Security -Path "OU=Grupos,$dominio"
}

# La contraseña se pide al ejecutar: nunca se escribe en el script
$clave = Read-Host -AsSecureString "Contraseña inicial"

$usuarios = @(
    @{ Nombre = "Ana";    Apellido = "Pérez";     Cuenta = "aperez";     Sede = "Sede_LasPalmas"; Grupo = "Soporte" }
    @{ Nombre = "Luis";   Apellido = "García";    Cuenta = "lgarcia";    Sede = "Sede_LasPalmas"; Grupo = "Administracion" }
    @{ Nombre = "Marta";  Apellido = "Suárez";    Cuenta = "msuarez";    Sede = "Sede_LasPalmas"; Grupo = "Voluntariado" }
    @{ Nombre = "Carlos"; Apellido = "Rodríguez"; Cuenta = "crodriguez"; Sede = "Sede_Tenerife";  Grupo = "Soporte" }
    @{ Nombre = "Elena";  Apellido = "Díaz";      Cuenta = "ediaz";      Sede = "Sede_Tenerife";  Grupo = "Administracion" }
    @{ Nombre = "Pablo";  Apellido = "Hernández"; Cuenta = "phernandez"; Sede = "Sede_Tenerife";  Grupo = "Voluntariado" }
)

foreach ($u in $usuarios) {
    $datos = @{
        Name                  = "$($u.Nombre) $($u.Apellido)"
        GivenName             = $u.Nombre
        Surname               = $u.Apellido
        SamAccountName        = $u.Cuenta
        UserPrincipalName     = "$($u.Cuenta)@lab.local"
        Path                  = "OU=$($u.Sede),OU=Sedes,$dominio"
        AccountPassword       = $clave
        Enabled               = $true
        ChangePasswordAtLogon = $true
    }
    New-ADUser @datos
    Add-ADGroupMember -Identity $u.Grupo -Members $u.Cuenta
}

# El equipo, a su sede
Get-ADComputer PC01 | Move-ADObject -TargetPath "OU=Sede_LasPalmas,OU=Sedes,$dominio"
