# En qué gasta cada gobierno estatal, trimestre por trimestre, 2023 a 2026

Pesos corrientes, cifras preliminares. Cada trimestre trae lo acumulado
desde enero: el cuarto es el año completo. Del Estado de México sólo
incluye al Poder Ejecutivo, sin organismos auxiliares ni autónomos. Los
estados no clasifican igual: en 2025, San Luis Potosí y Baja California
Sur registran como gasto de capital la mitad o más de su gasto, y Baja
California y Chiapas casi nada en salud. Revísalo antes de hacer un
ranking.

## Usage

``` r
gasto_estados
```

## Format

Una fila por año, trimestre y estado, con los totales, el tipo de gasto
(`gasto_corriente`, `gasto_capital`, `pago_deuda`, `pensiones`,
`participaciones_a_municipios`) y en qué se gasta (`educacion`, `salud`,
`seguridad`, `justicia`, `congreso` y otros).

## Source

INEGI, Estadística de Finanzas Públicas Estatales y Municipales,
información trimestral.
