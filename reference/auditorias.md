# Lo que la ASF observó en municipios y en estados

Sólo gasto federalizado, cuentas públicas 2016 a 2025 (2025, con las dos
primeras entregas). Montos en pesos corrientes. El corte es del 30 de
noviembre de 2026.

## Usage

``` r
auditorias_municipio

auditorias_estado
```

## Format

`auditorias_municipio` tiene una fila por año y municipio;
`auditorias_estado`, una por año, estado y `quien` ("gobierno estatal",
"municipios" u "otros"). Columnas: `auditorias`, `acciones`, `pliegos`,
`observado`, `concluido`, `en_seguimiento` y `en_investigacion`.

An object of class `data.frame` with 3668 rows and 9 columns.

An object of class `data.frame` with 883 rows and 10 columns.

## Source

Auditoría Superior de la Federación, Sistema Público de Consulta de
Auditorías, <https://datos.asf.gob.mx/>. El monto se lee del texto de
cada pliego. No se cuentan los pliegos sustituidos por otra acción.
