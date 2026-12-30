# Descargar el detalle completo de la ASF

Baja la base pública más reciente, con el texto de cada acción, y saca
el monto de cada pliego. Pesa unos 25 MB.

## Usage

``` r
descargar_asf(archivo = NULL, desde = 2016)
```

## Arguments

- archivo:

  Ruta de un .zip o .csv ya bajado. Vacío: lo descarga.

- desde:

  Primera cuenta pública que quieres.

## Value

Una tabla con una fila por acción y la columna `monto`, en pesos, para
los pliegos de observaciones.

## Examples

``` r
if (FALSE) { # \dontrun{
d <- descargar_asf(desde = 2023)
subset(d, tipo_accion == "Pliego de Observaciones" & grepl("FOFISP", texto))
} # }
```
