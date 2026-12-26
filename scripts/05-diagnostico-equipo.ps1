# Ejecutar en el equipo del usuario, como administrador. Solo consulta, no cambia nada.

"--- DNS configurado (debe ser el controlador de dominio) ---"
Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object ServerAddresses |
    Format-Table InterfaceAlias, ServerAddresses -AutoSize

"--- ¿Se encuentra el dominio? ---"
Resolve-DnsName lab.local -ErrorAction SilentlyContinue | Format-Table Name, IPAddress -AutoSize

"--- ¿Responde el controlador de dominio? (LDAP, puerto 389) ---"
(Test-NetConnection 192.168.100.10 -Port 389).TcpTestSucceeded

"--- ¿Confianza con el dominio? ---"
Test-ComputerSecureChannel

"--- Directivas aplicadas ---"
gpresult /r
