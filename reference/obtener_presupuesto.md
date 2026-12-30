# Presupuesto federal aprobado por ramo

Presupuesto federal aprobado por ramo

## Usage

``` r
obtener_presupuesto(anio = NULL)
```

## Arguments

- anio:

  2025, 2026 o 2027. Vacío: 2027. Si das dos, los compara.

## Value

Con un año, el monto y su porcentaje del gasto neto total. Con dos, el
`cambio` en pesos y en porcentaje, sin descontar inflación.

## Examples

``` r
obtener_presupuesto(2027)
#>    anio ramo
#> 1  2027  GYR
#> 2  2027   19
#> 3  2027   28
#> 4  2027   24
#> 5  2027   33
#> 6  2027   20
#> 7  2027   11
#> 8  2027  GYN
#> 9  2027  TYY
#> 10 2027  TVV
#> 11 2027   56
#> 12 2027   07
#> 13 2027   09
#> 14 2027   23
#> 15 2027 TYYF
#> 16 2027   25
#> 17 2027   08
#> 18 2027   18
#> 19 2027   30
#> 20 2027   13
#> 21 2027   12
#> 22 2027   03
#> 23 2027   34
#> 24 2027   36
#> 25 2027 TVVF
#> 26 2027   16
#> 27 2027   38
#> 28 2027   15
#> 29 2027   22
#> 30 2027   14
#> 31 2027   06
#> 32 2027   49
#> 33 2027   01
#> 34 2027   48
#> 35 2027   40
#> 36 2027   04
#> 37 2027   05
#> 38 2027   47
#> 39 2027   55
#> 40 2027   10
#> 41 2027   32
#> 42 2027   54
#> 43 2027   21
#> 44 2027   27
#> 45 2027   35
#> 46 2027   31
#> 47 2027   02
#> 48 2027   37
#> 49 2027   29
#> 50 2027 NETO
#>                                                                                                nombre
#> 1                                                                                                IMSS
#> 2                                                                     Aportaciones a Seguridad Social
#> 3                                                Participaciones a Entidades Federativas y Municipios
#> 4                                                                                       Deuda Pública
#> 5                                      Aportaciones Federales para Entidades Federativas y Municipios
#> 6                                                                                           Bienestar
#> 7                                                                                   Educación Pública
#> 8                                                                                              ISSSTE
#> 9                                                                                 Petróleos Mexicanos
#> 10                                                                   Comisión Federal de Electricidad
#> 11                                                                                     IMSS Bienestar
#> 12                                                                                   Defensa Nacional
#> 13                                                      Infraestructura, Comunicaciones y Transportes
#> 14                                                                Provisiones Salariales y Económicas
#> 15                                                            Petróleos Mexicanos (costo de su deuda)
#> 16 Previsiones y Aportaciones para los Sistemas de Educación Básica, Normal, Tecnológica y de Adultos
#> 17                                                                     Agricultura y Desarrollo Rural
#> 18                                                                                            Energía
#> 19                                                          Adeudos de Ejercicios Fiscales Anteriores
#> 20                                                                                             Marina
#> 21                                                                                              Salud
#> 22                                                                                     Poder Judicial
#> 23                                            Programas de Apoyo a Ahorradores y Deudores de la Banca
#> 24                                                                   Seguridad y Protección Ciudadana
#> 25                                               Comisión Federal de Electricidad (costo de su deuda)
#> 26                                                                Medio Ambiente y Recursos Naturales
#> 27                                                      Ciencia, Humanidades, Tecnología e Innovación
#> 28                                                           Desarrollo Agrario, Territorial y Urbano
#> 29                                                                       Instituto Nacional Electoral
#> 30                                                                         Trabajo y Previsión Social
#> 31                                                                         Hacienda y Crédito Público
#> 32                                                                   Fiscalía General de la República
#> 33                                                                                  Poder Legislativo
#> 34                                                                                            Cultura
#> 35                                                                                              INEGI
#> 36                                                                                        Gobernación
#> 37                                                                              Relaciones Exteriores
#> 38                                                                          Entidades no Sectorizadas
#> 39                                             Agencia de Transformación Digital y Telecomunicaciones
#> 40                                                                                           Economía
#> 41                                                        Tribunal Federal de Justicia Administrativa
#> 42                                                                                            Mujeres
#> 43                                                                                            Turismo
#> 44                                                                     Anticorrupción y Buen Gobierno
#> 45                                                          Comisión Nacional de los Derechos Humanos
#> 46                                                                                Tribunales Agrarios
#> 47                                                          Oficina de la Presidencia de la República
#> 48                                                          Consejería Jurídica del Ejecutivo Federal
#> 49                             Erogaciones para las Operaciones y Programas de Saneamiento Financiero
#> 50                                     Neteo (aportaciones y transferencias que se cuentan dos veces)
#>                grupo         monto    pct
#> 1    control directo  1.803009e+12  16.95
#> 2          generales  1.661008e+12  15.62
#> 3          generales  1.547608e+12  14.55
#> 4          generales  1.306036e+12  12.28
#> 5          generales  1.136352e+12  10.68
#> 6    administrativos  6.971063e+11   6.55
#> 7    administrativos  5.802499e+11   5.46
#> 8    control directo  5.715923e+11   5.37
#> 9  empresas públicas  5.271219e+11   4.96
#> 10 empresas públicas  5.237479e+11   4.92
#> 11   administrativos  1.939872e+11   1.82
#> 12   administrativos  1.857061e+11   1.75
#> 13   administrativos  1.677748e+11   1.58
#> 14         generales  1.621532e+11   1.52
#> 15 empresas públicas  1.515408e+11   1.42
#> 16         generales  9.554302e+10   0.90
#> 17   administrativos  8.875883e+10   0.83
#> 18   administrativos  8.563417e+10   0.81
#> 19         generales  8.140040e+10   0.77
#> 20   administrativos  8.122336e+10   0.76
#> 21   administrativos  7.230547e+10   0.68
#> 22         autónomos  7.226470e+10   0.68
#> 23         generales  6.590613e+10   0.62
#> 24   administrativos  6.448691e+10   0.61
#> 25 empresas públicas  5.146768e+10   0.48
#> 26   administrativos  5.050831e+10   0.47
#> 27   administrativos  4.221772e+10   0.40
#> 28   administrativos  3.787364e+10   0.36
#> 29         autónomos  3.627454e+10   0.34
#> 30   administrativos  3.085272e+10   0.29
#> 31   administrativos  2.709658e+10   0.25
#> 32         autónomos  2.089360e+10   0.20
#> 33         autónomos  1.793102e+10   0.17
#> 34   administrativos  1.585869e+10   0.15
#> 35         autónomos  1.181600e+10   0.11
#> 36   administrativos  1.106643e+10   0.10
#> 37   administrativos  1.017656e+10   0.10
#> 38   administrativos  8.740099e+09   0.08
#> 39   administrativos  4.328827e+09   0.04
#> 40   administrativos  3.649549e+09   0.03
#> 41         autónomos  3.509718e+09   0.03
#> 42   administrativos  2.631390e+09   0.02
#> 43   administrativos  1.871348e+09   0.02
#> 44   administrativos  1.799300e+09   0.02
#> 45         autónomos  1.650866e+09   0.02
#> 46   administrativos  9.242317e+08   0.01
#> 47   administrativos  8.004556e+08   0.01
#> 48   administrativos  1.608027e+08   0.00
#> 49         generales  0.000000e+00   0.00
#> 50             neteo -1.680127e+12 -15.80
obtener_presupuesto(c(2026, 2027))
#>    ramo
#> 1   GYR
#> 2    19
#> 3    33
#> 4    28
#> 5    11
#> 6   GYN
#> 7    34
#> 8    20
#> 9    56
#> 10   13
#> 11   07
#> 12   22
#> 13   09
#> 14   08
#> 15   30
#> 16   25
#> 17  TYY
#> 18   24
#> 19   12
#> 20   16
#> 21   38
#> 22   36
#> 23 TVVF
#> 24   03
#> 25   14
#> 26   15
#> 27   04
#> 28   05
#> 29   48
#> 30   49
#> 31   54
#> 32   55
#> 33   01
#> 34   47
#> 35   06
#> 36   10
#> 37   32
#> 38   21
#> 39   27
#> 40   31
#> 41   40
#> 42   37
#> 43   02
#> 44   29
#> 45   35
#> 46   23
#> 47  TVV
#> 48 TYYF
#> 49 NETO
#> 50   18
#>                                                                                                nombre
#> 1                                                                                                IMSS
#> 2                                                                     Aportaciones a Seguridad Social
#> 3                                      Aportaciones Federales para Entidades Federativas y Municipios
#> 4                                                Participaciones a Entidades Federativas y Municipios
#> 5                                                                                   Educación Pública
#> 6                                                                                              ISSSTE
#> 7                                             Programas de Apoyo a Ahorradores y Deudores de la Banca
#> 8                                                                                           Bienestar
#> 9                                                                                      IMSS Bienestar
#> 10                                                                                             Marina
#> 11                                                                                   Defensa Nacional
#> 12                                                                       Instituto Nacional Electoral
#> 13                                                      Infraestructura, Comunicaciones y Transportes
#> 14                                                                     Agricultura y Desarrollo Rural
#> 15                                                          Adeudos de Ejercicios Fiscales Anteriores
#> 16 Previsiones y Aportaciones para los Sistemas de Educación Básica, Normal, Tecnológica y de Adultos
#> 17                                                                                Petróleos Mexicanos
#> 18                                                                                      Deuda Pública
#> 19                                                                                              Salud
#> 20                                                                Medio Ambiente y Recursos Naturales
#> 21                                                      Ciencia, Humanidades, Tecnología e Innovación
#> 22                                                                   Seguridad y Protección Ciudadana
#> 23                                               Comisión Federal de Electricidad (costo de su deuda)
#> 24                                                                                     Poder Judicial
#> 25                                                                         Trabajo y Previsión Social
#> 26                                                           Desarrollo Agrario, Territorial y Urbano
#> 27                                                                                        Gobernación
#> 28                                                                              Relaciones Exteriores
#> 29                                                                                            Cultura
#> 30                                                                   Fiscalía General de la República
#> 31                                                                                            Mujeres
#> 32                                             Agencia de Transformación Digital y Telecomunicaciones
#> 33                                                                                  Poder Legislativo
#> 34                                                                          Entidades no Sectorizadas
#> 35                                                                         Hacienda y Crédito Público
#> 36                                                                                           Economía
#> 37                                                        Tribunal Federal de Justicia Administrativa
#> 38                                                                                            Turismo
#> 39                                                                     Anticorrupción y Buen Gobierno
#> 40                                                                                Tribunales Agrarios
#> 41                                                                                              INEGI
#> 42                                                          Consejería Jurídica del Ejecutivo Federal
#> 43                                                          Oficina de la Presidencia de la República
#> 44                             Erogaciones para las Operaciones y Programas de Saneamiento Financiero
#> 45                                                          Comisión Nacional de los Derechos Humanos
#> 46                                                                Provisiones Salariales y Económicas
#> 47                                                                   Comisión Federal de Electricidad
#> 48                                                            Petróleos Mexicanos (costo de su deuda)
#> 49                                     Neteo (aportaciones y transferencias que se cuentan dos veces)
#> 50                                                                                            Energía
#>       monto_2026    monto_2027        cambio cambio_pct
#> 1   1.590309e+12  1.803009e+12  212700400621       13.4
#> 2   1.541519e+12  1.661008e+12  119489165644        7.8
#> 3   1.041893e+12  1.136352e+12   94458663574        9.1
#> 4   1.456046e+12  1.547608e+12   91561983644        6.3
#> 5   5.238582e+11  5.802499e+11   56391691697       10.8
#> 6   5.390208e+11  5.715923e+11   32571527614        6.0
#> 7   3.555340e+10  6.590613e+10   30352724858       85.4
#> 8   6.745100e+11  6.971063e+11   22596282640        3.4
#> 9   1.724924e+11  1.939872e+11   21494799410       12.5
#> 10  6.592680e+10  8.122336e+10   15296558182       23.2
#> 11  1.707531e+11  1.857061e+11   14952991941        8.8
#> 12  2.183722e+10  3.627454e+10   14437320091       66.1
#> 13  1.535393e+11  1.677748e+11   14235574365        9.3
#> 14  7.583650e+10  8.875883e+10   12922327677       17.0
#> 15  7.085570e+10  8.140040e+10   10544700000       14.9
#> 16  8.518241e+10  9.554302e+10   10360610876       12.2
#> 17  5.173621e+11  5.271219e+11    9759850475        1.9
#> 18  1.297681e+12  1.306036e+12    8354490437        0.6
#> 19  6.682576e+10  7.230547e+10    5479712109        8.2
#> 20  4.556407e+10  5.050831e+10    4944232092       10.9
#> 21  3.736083e+10  4.221772e+10    4856887441       13.0
#> 22  6.011088e+10  6.448691e+10    4376029978        7.3
#> 23  4.800000e+10  5.146768e+10    3467682694        7.2
#> 24  7.000563e+10  7.226470e+10    2259073353        3.2
#> 25  2.876090e+10  3.085272e+10    2091816168        7.3
#> 26  3.629011e+10  3.787364e+10    1583527697        4.4
#> 27  9.959699e+09  1.106643e+10    1106735647       11.1
#> 28  9.294171e+09  1.017656e+10     882385783        9.5
#> 29  1.508289e+10  1.585869e+10     775803854        5.1
#> 30  2.024044e+10  2.089360e+10     653156671        3.2
#> 31  2.140988e+09  2.631390e+09     490402147       22.9
#> 32  3.852670e+09  4.328827e+09     476157387       12.4
#> 33  1.752908e+10  1.793102e+10     401939614        2.3
#> 34  8.365534e+09  8.740099e+09     374565056        4.5
#> 35  2.679212e+10  2.709658e+10     304463020        1.1
#> 36  3.535460e+09  3.649549e+09     114088883        3.2
#> 37  3.400000e+09  3.509718e+09     109717598        3.2
#> 38  1.793473e+09  1.871348e+09      77875169        4.3
#> 39  1.743052e+09  1.799300e+09      56248076        3.2
#> 40  8.953392e+08  9.242317e+08      28892489        3.2
#> 41  1.180750e+10  1.181600e+10       8500000        0.1
#> 42  1.531454e+08  1.608027e+08       7657270        5.0
#> 43  8.004556e+08  8.004556e+08             0        0.0
#> 44  0.000000e+00  0.000000e+00             0         NA
#> 45  1.819770e+09  1.650866e+09    -168903408       -9.3
#> 46  1.676522e+11  1.621532e+11   -5499067969       -3.3
#> 47  5.545675e+11  5.237479e+11  -30819628538       -5.6
#> 48  1.908388e+11  1.515408e+11  -39298028182      -20.6
#> 49 -1.553113e+12 -1.680127e+12 -127014241086       -8.2
#> 50  2.674391e+11  8.563417e+10 -181804944759      -68.0
```
