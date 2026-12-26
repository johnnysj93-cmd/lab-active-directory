# 4. Directivas de grupo (GPO)

[← Volver al inicio](../README.md)

Hay tres directivas propias, todas de usuario y vinculadas a la OU **Sedes**:

| GPO | Qué hace | ¿A quién? |
|---|---|---|
| **Unidad S Soporte** | Conecta la unidad de red `S:` | Solo al grupo Soporte |
| **Restricciones usuarios** | Bloquea Configuración y Panel de control | A todos los usuarios de Sedes |
| **Fondo Corporativo** | Fija el fondo de pantalla | A todos los usuarios de Sedes |

![Las dos primeras GPO vinculadas a Sedes](../img/gpo-vinculadas.png)

## Unidad S:

1. Carpeta compartida en el servidor: `\\DC01\Soporte`.

   ![Carpeta compartida](../img/carpeta-compartida.png)

2. En la GPO: *Configuración de usuario > Preferencias > Configuración de Windows > Asignaciones de unidades*.

   ![Asignación de la unidad S:](../img/gpo-unidad-s.png)

3. Filtro por grupo con **Destinatarios de nivel de elemento**. Así, para dar la unidad a alguien basta con añadirlo al grupo, sin tocar la GPO.

   ![Editor de destinatarios](../img/gpo-destinatarios.png)

## Restricciones

*Configuración de usuario > Directivas > Plantillas administrativas > Panel de control > Prohibir el acceso a Configuración de PC y a Panel de control*.

## Fondo de pantalla

*Tapiz del escritorio*, dentro de las plantillas administrativas de usuario:

![Directiva habilitada](../img/gpo-fondo-directiva.png)

Resultado en PC01:

![Escritorio con el fondo aplicado](../img/gpo-fondo-resultado.png)

Las cuentas que están fuera de Sedes, como la de administrador del dominio, no reciben estas directivas.

## ¿Usuario o equipo?

| | Configuración del equipo | Configuración de usuario |
|---|---|---|
| **Sigue a** | La máquina | La persona |
| **Se aplica** | Al arrancar | Al iniciar sesión |
| **En la OU debe estar** | La cuenta del equipo | La cuenta del usuario |

Además, las directivas se refrescan solas cada cierto tiempo. Para no esperar, se ejecuta `gpupdate /force` **en el equipo del usuario**.
