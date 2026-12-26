# 3. Gestión de cuentas

[← Volver al inicio](../README.md)

## Bloqueo por intentos fallidos

Por defecto el dominio no bloquea cuentas. Configuré la *Default Domain Policy* con **5 intentos, 15 minutos de bloqueo y 15 minutos para reiniciar el contador**.

![Política de bloqueo en los atributos del dominio](../img/politica-bloqueo.png)

Después provoqué un bloqueo desde PC01 y lo resolví desde DC01:

| El usuario ve | El técnico desbloquea |
|---|---|
| ![Cuenta bloqueada](../img/cuenta-bloqueada.png) | ![Ficha de la cuenta](../img/desbloquear-cuenta.png) |

## Alta

Copiando a un usuario del mismo puesto, la cuenta nueva hereda sus grupos y su ubicación.

## Cambio de grupo

Añadí a Sara al grupo Voluntariado con su sesión abierta. El grupo nuevo **no apareció hasta que cerró sesión y volvió a entrar**.

Antes:

![Solo aparece el grupo Administracion](../img/grupos-antes.png)

Después:

![Aparecen Administracion y Voluntariado](../img/grupos-despues.png)

## Baja

La cuenta **se deshabilita y se mueve a la OU Bajas, no se borra**: puede haber archivos o auditorías pendientes, y así se puede recuperar.

![Mensaje de cuenta deshabilitada](../img/cuenta-deshabilitada.png)

Script equivalente: [`04-gestion-de-cuentas.ps1`](../scripts/04-gestion-de-cuentas.ps1)
