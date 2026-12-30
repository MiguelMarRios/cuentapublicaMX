# En qué gasta cada gobierno estatal, con datos hasta 2026

En qué gasta cada gobierno estatal, con datos hasta 2026

## Usage

``` r
obtener_gasto_estados(
  anio = NULL,
  trimestre = 4,
  estado = NULL,
  formato = c("porcentaje", "por_habitante", "pesos")
)
```

## Arguments

- anio:

  De 2023 a 2026. Pueden ser varios. Vacío: 2025, el último año
  completo.

- trimestre:

  De 1 a 4. Trae lo acumulado desde enero, así que 4 es el año completo.
  De 2026 sólo hay hasta el 3.

- estado:

  Nombres o claves. Vacío: los 32.

- formato:

  `"porcentaje"` (del gasto total), `"por_habitante"` (pesos, con
  población de 2020) o `"pesos"`.

## Value

Una fila por estado, año y trimestre. Son cifras preliminares: ver
[gasto_estados](https://miguelmarrios.github.io/cuentapublicaMX/reference/gasto_estados.md).

## Examples

``` r
obtener_gasto_estados(2025, estado = "Nuevo León")
#>   anio trimestre cve_ent nombre_estado ingreso_total impuestos financiamiento
#> 1 2025         4      19    Nuevo León   1.90879e+11      11.5           13.4
#>    gasto_total gasto_corriente gasto_capital pago_deuda pensiones
#> 1 194763119534            66.3          15.7        9.2       1.4
#>   participaciones_a_municipios educacion salud seguridad justicia congreso
#> 1                          7.5      27.7   4.5       5.5        6      0.6
#>   oficina_de_gobierno proteccion_social vivienda_y_servicios ambiente cultura
#> 1                 0.8               4.5                  0.9      0.1       1
#>   transporte campo turismo ciencia
#> 1       12.7   0.1     0.7       0
obtener_gasto_estados(2023:2026, trimestre = 3, estado = "Puebla", formato = "pesos")
#>   anio trimestre cve_ent nombre_estado ingreso_total  impuestos financiamiento
#> 1 2023         3      21        Puebla  101752372185 5453558816              0
#> 2 2024         3      21        Puebla  104240496734 6157281051              0
#> 3 2025         3      21        Puebla  106683429092 6727870849     2000000000
#> 4 2026         3      21        Puebla   75731308363 5647798047      389286227
#>   gasto_total gasto_corriente gasto_capital pago_deuda pensiones
#> 1 79585292998     65921590587    4467874987  182091794  88904381
#> 2 90223650286     70233448428   10048761099  209306990 157752056
#> 3 90725118203     73075668739    7109781053  407303977 149266774
#> 4 95631806879     76560076520    6869234978 1110045452 163450298
#>   participaciones_a_municipios   educacion      salud  seguridad   justicia
#> 1                   8924831249 33244304759 8417215266 3198783716 2142112292
#> 2                   9574381713 38626143257 6122179235 3406034990 1948587267
#> 3                   9983097660 40225939241 5798160847 3321959540 2012361477
#> 4                  10928999631 41973185369 5307256802 4117383703 2223581517
#>    congreso oficina_de_gobierno proteccion_social vivienda_y_servicios
#> 1 460722815          4064033128         976068719            612589164
#> 2 613564602          2677036468        1314535016           2180041172
#> 3 336300323          1708922332        1237752208           1384736012
#> 4 358400893          1802718637        1569418774           2056450883
#>    ambiente   cultura transporte      campo   turismo   ciencia
#> 1 293799707 351688057  957310653  237900008 134400498         0
#> 2 375151654 829340098 3338901775 1531147049 113114248         0
#> 3 335375879 402285899 2072522557  572461618 195877788 157638646
#> 4 443061627 719952456 2421881485  870687288 372145760 525966060
```
