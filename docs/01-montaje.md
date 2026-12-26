# 1. Montaje del dominio

[← Volver al inicio](../README.md)

## Red

Las dos máquinas están en una red NAT de VirtualBox (`192.168.100.0/24`) **sin DHCP**, con IP fija. Un controlador de dominio necesita una IP que no cambie, porque todos los equipos lo buscan ahí.

## DC01: el servidor

1. Instalación de Windows Server 2022 con experiencia de escritorio.
2. IP fija `192.168.100.10` y nombre `DC01`.
3. Rol **Servicios de dominio de Active Directory**, con DNS.
4. Promoción a controlador de dominio de un bosque nuevo: `lab.local` (NetBIOS `LAB`).

Script equivalente: [`01-crear-dominio.ps1`](../scripts/01-crear-dominio.ps1)

## PC01: el equipo del usuario

1. Instalación de Windows 11 Pro con una cuenta local de administrador.
2. IP fija `192.168.100.20` y, lo más importante, **DNS `192.168.100.10`**.
3. Unión al dominio `lab.local`.

Script equivalente: [`02-unir-equipo.ps1`](../scripts/02-unir-equipo.ps1)

> La cuenta local no es un simple trámite: es la que permite entrar en el equipo si se rompe su relación con el dominio. Se ve en el [ticket 5](../tickets/ticket-05-relacion-de-confianza.md).
