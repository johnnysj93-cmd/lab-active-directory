# Ticket 2: no deja cambiar la contraseña

[← Volver al inicio](../README.md)

| | |
|---|---|
| **Usuario** | Carlos Rodríguez (Soporte, Tenerife) |
| **Fecha** | 26/12/2026 |
| **Aviso** | «Quiero cambiar la contraseña y no me deja, y la nueva lo cumple todo» |

## Síntoma

Al cambiarla con Ctrl+Alt+Supr: **«El nombre de usuario o la contraseña no son correctos»**. Sin embargo, con esa misma contraseña podía iniciar sesión.

![Error al cambiar la contraseña](../img/t2-error-cambio.png)

## Diagnóstico

La directiva del dominio exige una **vigencia mínima de 1 día**, y a Carlos se la habían restablecido ese mismo día.

![Directiva de contraseñas](../img/t2-directiva-contrasenas.png)

El mensaje no hablaba de ninguna regla, así que lo comprobé comparando con otra usuaria en el mismo equipo:

| Usuario | Antigüedad de la contraseña | Resultado |
|---|---|---|
| Carlos | Menos de 1 día | Error |
| Ana | Más de 28 horas | Cambiada |

**Causa más probable:** el cambio se rechazaba por la vigencia mínima, y el mensaje que veía el usuario no lo decía.

## Solución

Marcar **«El usuario debe cambiar la contraseña en el siguiente inicio de sesión»**. Eso pone a cero la fecha del último cambio (`pwdLastSet`), y la espera de 1 día deja de aplicarse.

![pwdLastSet a cero](../img/t2-pwdlastset.png)

La casilla no surtió efecto hasta reiniciar PC01 e iniciar sesión de nuevo.

## Comprobación

Al entrar, Windows le pide una contraseña nueva y la acepta.

![Contraseña cambiada](../img/t2-contrasena-cambiada.png)
