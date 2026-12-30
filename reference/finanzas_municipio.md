# Ingresos y gastos anuales de municipios y de gobiernos estatales, 2019 a 2023

Pesos corrientes, una fila por año y lugar. `finanzas_estado` no trae a
la Ciudad de México, que el INEGI publica aparte. No todos los
municipios reportan cada año.

## Usage

``` r
finanzas_municipio

finanzas_estado
```

## Format

Ingresos: `impuestos`, `derechos`, `productos`, `aprovechamientos`,
`mejoras`, `participaciones`, `aportaciones`, `financiamiento`. Gastos:
`nomina`, `materiales`, `servicios_generales`, `ayudas`, `bienes`,
`inversion_publica`, `deuda`. Dentro de servicios generales:
`publicidad` (comunicación social), `viaticos` y `eventos` (servicios
oficiales).

An object of class `data.frame` with 155 rows and 22 columns.

## Source

INEGI, Estadística de Finanzas Públicas Estatales y Municipales.
