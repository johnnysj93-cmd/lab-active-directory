# 2. Estructura del dominio

[← Volver al inicio](../README.md)

Las cuentas se ordenan en unidades organizativas (OU) por sede, como en una organización con varias oficinas.

```text
lab.local
├── Sedes
│   ├── Sede_LasPalmas
│   └── Sede_Tenerife
├── Grupos      Soporte · Administracion · Voluntariado
└── Bajas       cuentas deshabilitadas
```

![Unidades organizativas y contenido de Sede_LasPalmas](../img/estructura-ou.png)

## Dos ideas distintas

| | OU | Grupo |
|---|---|---|
| **Responde a** | ¿Dónde está el usuario? | ¿A qué pertenece? |
| **Sirve para** | Ordenar y aplicar directivas | Dar permisos |
| **Un usuario puede estar en** | Una sola | Varios |

PC01 también está dentro de una sede. Los equipos nuevos caen en el contenedor `Computers`, al que no se le pueden vincular directivas.

Script equivalente: [`03-estructura.ps1`](../scripts/03-estructura.ps1)
