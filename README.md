# Laboratorio de Active Directory

Dominio de Windows montado desde cero en VirtualBox para practicar las tareas de un técnico de soporte: cuentas, contraseñas, grupos, directivas de grupo y resolución de incidencias.

En el laboratorio hago los dos papeles: en el PC cliente soy el **usuario** que tiene el problema, y en el servidor soy el **técnico** que lo resuelve.

## Arquitectura

```mermaid
flowchart TB
    NET["Internet"] --- GW["Red NAT de VirtualBox<br/>192.168.100.0/24 · puerta de enlace .1"]
    GW --- DC["<b>DC01</b> · 192.168.100.10<br/>Windows Server 2022<br/>AD DS + DNS"]
    GW --- PC["<b>PC01</b> · 192.168.100.20<br/>Windows 11 Pro<br/>miembro de lab.local"]
    PC -. "DNS e inicio de sesión" .-> DC
```

| | DC01 | PC01 |
|---|---|---|
| **Sistema** | Windows Server 2022 (evaluación) | Windows 11 Pro |
| **Función** | Controlador de dominio y DNS | Equipo de usuario |
| **DNS** | Él mismo | 192.168.100.10 |
| **Recursos** | 2 CPU, 3 GB RAM, 50 GB | 2 CPU, 4 GB RAM, 50 GB |

## Incidencias resueltas

Cada una está documentada como un ticket: síntoma, diagnóstico, causa, solución y comprobación.

| # | El usuario dice… | Causa |
|---|---|---|
| [1](tickets/ticket-01-cuenta-expirada.md) | «No me deja entrar» | Cuenta expirada |
| [2](tickets/ticket-02-cambio-de-contrasena.md) | «No me deja cambiar la contraseña» | Vigencia mínima de 1 día |
| [3](tickets/ticket-03-dns.md) | «Internet va, pero `gpupdate` da error» | DNS mal configurado |
| [4](tickets/ticket-04-cambio-de-departamento.md) | «Sara cambia de departamento» | Cambio de sede y de permisos |
| [5](tickets/ticket-05-relacion-de-confianza.md) | «La contraseña es la buena y no entra» | Relación de confianza rota |

## Cómo está montado

1. [Montaje del dominio](docs/01-montaje.md): servidor, dominio y unión del equipo cliente
2. [Estructura](docs/02-estructura.md): unidades organizativas, grupos y usuarios
3. [Gestión de cuentas](docs/03-gestion-de-cuentas.md): bloqueos, contraseñas, altas y bajas
4. [Directivas de grupo](docs/04-directivas-de-grupo.md): unidad de red, restricciones y fondo de pantalla

La mayor parte está hecha con las **consolas gráficas**. En [`scripts/`](scripts/) está el equivalente en **PowerShell**.

## Lo que me llevo

- **Si falla algo del dominio, miro primero el DNS.** Con el DNS equivocado, Internet funciona y el dominio no.
- **Los mensajes de error pueden engañar.** «Usuario o contraseña incorrectos» también apareció cuando la contraseña era correcta.
- **Los grupos se cargan al iniciar sesión.** Tras cambiar un permiso, hay que cerrar sesión y volver a entrar.
- **La OU decide qué directivas llegan; el grupo, a qué se tiene acceso.**
- **Un ticket no está cerrado hasta comprobarlo desde el equipo del usuario.**

---

*Entorno de pruebas. Los usuarios, el dominio y los datos son ficticios.*
