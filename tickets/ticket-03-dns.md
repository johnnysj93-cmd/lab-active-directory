# Ticket 3: Internet funciona, pero el dominio no

[← Volver al inicio](../README.md)

| | |
|---|---|
| **Usuario / equipo** | Carlos Rodríguez / PC01 |
| **Fecha** | 26/12/2026 |
| **Aviso** | «Internet me va bien, pero `gpupdate /force` me da error» |

## Síntoma

`gpupdate` no puede conectar con un controlador de dominio.

![Error de gpupdate](../img/t3-gpupdate-error.png)

## Diagnóstico

- `ipconfig /all`: el servidor DNS era **8.8.8.8**.
- `nslookup lab.local`: «Non-existent domain».

![DNS de Google y dominio no encontrado](../img/t3-dns-google.png)

**Causa:** el equipo preguntaba por `lab.local` a Google, que no conoce un dominio privado. Quien lo sabe es el DNS del controlador de dominio.

## Solución

DNS preferido **192.168.100.10**, sin alternativo. Poner uno público como alternativo podría provocar fallos intermitentes.

![DNS corregido](../img/t3-dns-corregido.png)

## Comprobación

`nslookup` encuentra el dominio y `gpupdate` termina sin errores.

![Resolución y directivas correctas](../img/t3-comprobacion.png)
