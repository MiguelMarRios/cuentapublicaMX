# cuentapublicaMX <a href="https://github.com/MiguelMarRios/cuentapublicaMX"><img src="man/figures/logo.png" align="right" height="139" alt="cuentapublicaMX" /></a>

[English](README.md) \| Español

Lo que la Auditoría Superior de la Federación observó en estados y municipios, y de dónde saca y en qué gasta su dinero cada municipio.

<img src="man/figures/ejemplo.png" width="620" alt="Dinero sin aclarar por habitante de cada gobierno estatal">

## Instalación

``` r
pak::pak("MiguelMarRios/cuentapublicaMX")
```

## Cómo funciona

``` r
library(cuentapublicaMX)

obtener_auditorias(2022:2024, estado = "Puebla", sumar = TRUE)
obtener_auditorias(2024, nivel = "estado")
obtener_finanzas(2023, estado = "Nuevo León")
obtener_gasto_estados(2026, trimestre = 3)
obtener_presupuesto(c(2026, 2027))
obtener_finanzas(2019:2023, estado = "Edomex", municipio = "Toluca", formato = "por_habitante")
d <- descargar_asf(desde = 2023)   # el detalle público completo, con el texto de cada acción
```

## Cómo leer las cifras

- Un monto observado es un daño que la Auditoría presume. No es un desvío probado ni señala a una persona.
- `en_seguimiento` sigue abierto. `en_investigacion` no se aclaró y pasó a investigación.
- No se audita a todos los municipios cada año. Si uno no aparece, puede que no lo hayan auditado.
- Las auditorías son del gasto federalizado, cuentas públicas 2016 a 2025. La de 2025 está incompleta: sólo trae las dos primeras entregas de la ASF.
- Las finanzas anuales de municipios y estados van de 2019 a 2023. El gasto trimestral de los estados llega al tercer trimestre de 2026 y es preliminar.
- El presupuesto federal es el aprobado, de 2025 a 2027.
- Es un paquete independiente: no es una herramienta oficial de la ASF ni del INEGI. Cita a los dos como fuente.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado, con la licencia [AGPL-3](LICENSE.md): conserva el crédito del autor y, si distribuyes una herramienta hecha con este código o la ofreces por internet, publica su código con la misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a p42538@correo.uia.mx para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *cuentapublicaMX: Auditorías, finanzas de estados y municipios y presupuesto federal de México* (versión 0.1.2). https://github.com/MiguelMarRios/cuentapublicaMX

Cita también a la institución que produjo los datos.
