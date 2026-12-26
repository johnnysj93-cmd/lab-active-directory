# Ejecutar en DC01, como administrador, POR PARTES: hay dos reinicios.

# --- Parte 1: red y nombre ---
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.100.10 -PrefixLength 24 -DefaultGateway 192.168.100.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 8.8.8.8   # provisional, hasta crear el dominio
Rename-Computer -NewName DC01 -Restart

# --- Parte 2: rol y dominio (pide la contraseña de recuperación, DSRM) ---
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName "lab.local" -DomainNetbiosName "LAB" -InstallDns

# --- Parte 3: comprobaciones ---
Set-DnsServerForwarder -IPAddress 8.8.8.8   # lo que no sepa este DNS, lo pregunta fuera
Get-ADDomain | Select-Object DNSRoot, NetBIOSName
nslookup lab.local
dcdiag /q
