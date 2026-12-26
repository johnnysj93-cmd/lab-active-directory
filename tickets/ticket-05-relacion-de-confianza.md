# Ticket 5: relación de confianza rota

[← Volver al inicio](../README.md)

| | |
|---|---|
| **Equipo** | PC01 |
| **Fecha** | 26/12/2026 |
| **Aviso** | «No me deja entrar, y la contraseña es la buena» |

El equipo también tiene una cuenta y una contraseña en el dominio. Si la que guarda el equipo y la del dominio dejan de coincidir, el dominio deja de confiar en él. Provoqué la avería restableciendo la cuenta de PC01 desde el servidor.

![Restablecer la cuenta del equipo](../img/t5-restablecer-equipo.png)

## Síntoma

**«Error en la relación de confianza entre la estación de trabajo y el dominio principal»**.

![Error de relación de confianza](../img/t5-error-confianza.png)

No le pasaba a todo el mundo:

| Usuaria | ¿Había usado antes PC01? | Resultado |
|---|---|---|
| Ana | Sí | Entra, probablemente con credenciales guardadas |
| Elena | No | Error |

Que a una persona le funcione no descarta el problema.

## Diagnóstico

Con la **cuenta local** de administrador, que se comprueba en el propio equipo y no depende del dominio:

![Test-ComputerSecureChannel devuelve False](../img/t5-canal-false.png)

## Solución

```powershell
Test-ComputerSecureChannel -Repair -Credential LAB\Administrador
```

![Canal reparado](../img/t5-canal-reparado.png)

También se puede sacar el equipo del dominio y volver a unirlo, pero es más lento y requiere reiniciar.

## Comprobación

`Test-ComputerSecureChannel` devuelve `True` y Elena inicia sesión.
