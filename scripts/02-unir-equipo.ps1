# Ejecutar en PC01, como administrador, POR PARTES: hay dos reinicios.

# --- Parte 1: red y nombre ---
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.100.20 -PrefixLength 24 -DefaultGateway 192.168.100.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 192.168.100.10   # el DNS debe ser el controlador de dominio
nslookup lab.local
Rename-Computer -NewName PC01 -Restart

# --- Parte 2: unir al dominio ---
Add-Computer -DomainName lab.local -Credential LAB\Administrador -Restart

# --- Parte 3: comprobar la confianza con el dominio ---
Test-ComputerSecureChannel
