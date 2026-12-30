# cuentapublicaMX <a href="https://github.com/MiguelMarRios/cuentapublicaMX"><img src="man/figures/logo.png" align="right" height="139" alt="cuentapublicaMX" /></a>

English \| [Español](README.es.md)

What Mexico’s federal auditor flagged in states and municipalities, and how each municipality earns and spends its money. Function names, columns and messages are in Spanish.

<img src="man/figures/ejemplo.png" width="620" alt="Dinero sin aclarar por habitante de cada gobierno estatal">

## Installation

``` r
pak::pak("MiguelMarRios/cuentapublicaMX")
```

## How it works

``` r
library(cuentapublicaMX)

obtener_auditorias(2022:2024, estado = "Puebla", sumar = TRUE)
obtener_auditorias(2024, nivel = "estado")
obtener_finanzas(2023, estado = "Nuevo León")
obtener_gasto_estados(2026, trimestre = 3)
obtener_presupuesto(c(2026, 2027))
obtener_finanzas(2019:2023, estado = "Edomex", municipio = "Toluca", formato = "por_habitante")
d <- descargar_asf(desde = 2023)   # the auditor’s full public file, with the text of every action
```

## How to read the figures

- An observed amount is damage the auditor presumes. It is not proven embezzlement, and it does not point to a person.
- `en_seguimiento` is still open. `en_investigacion` was not cleared and moved to an investigation.
- Not every municipality is audited every year. A municipality that is missing may simply not have been audited.
- Audits cover federal transfers, fiscal years 2016 to 2025. 2025 is incomplete: only the first two of the auditor’s releases.
- Annual finances of municipalities and states cover 2019 to 2023. Quarterly state spending runs to the third quarter of 2026 and is preliminary.
- The federal budget is the approved one, 2025 to 2027.
- Independent package: not an official tool of the auditor (ASF) or INEGI. Cite both as sources.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the [AGPL-3](LICENSE.md): keep the author's credit, and if you distribute a tool built on this code, or offer it online, publish its source code under the same licence.
- **Closed products:** if you do not want to publish your code, write to p42538@correo.uia.mx for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them too.

If you use it in an article, report, map, class or news story, cite it as:

> Martínez Ríos, M. Á. (2026). *cuentapublicaMX: Auditorías, finanzas de estados y municipios y presupuesto federal de México* (version 0.1.2). https://github.com/MiguelMarRios/cuentapublicaMX

Cite the institution that produced the data too.
