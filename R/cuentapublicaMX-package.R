#' @section Cómo leer un monto observado:
#' La Auditoría Superior de la Federación (ASF) emite un pliego de observaciones cuando *presume* un daño
#' a la hacienda pública. Mientras no se aclare, no es un desvío probado ni señala a una persona.
#' * `concluido`: la ASF cerró el seguimiento.
#' * `en_seguimiento`: sigue abierto; el gobierno todavía puede aclararlo.
#' * `en_investigacion`: no se aclaró y pasó a investigación (o, en años anteriores, a un procedimiento resarcitorio).
#'
#' La cuenta pública 2025 está incompleta: sólo trae las dos primeras entregas de la ASF. No la compares con otros años.
#'
#' No se audita a todos los municipios cada año. Un municipio que no aparece puede no haber sido auditado
#' o no haber tenido ninguna acción: no quiere decir que esté limpio. Por eso los totales sirven mejor por habitante
#' y comparando la misma cuenta pública.
#' @keywords internal
"_PACKAGE"

#' Lo que la ASF observó en municipios y en estados
#'
#' Sólo gasto federalizado, cuentas públicas 2016 a 2025 (2025, con las dos primeras entregas). Montos en pesos corrientes. El corte es del 30 de noviembre de 2026.
#'
#' @format `auditorias_municipio` tiene una fila por año y municipio; `auditorias_estado`, una por año, estado y `quien`
#'   ("gobierno estatal", "municipios" u "otros"). Columnas: `auditorias`, `acciones`, `pliegos`, `observado`,
#'   `concluido`, `en_seguimiento` y `en_investigacion`.
#' @source Auditoría Superior de la Federación, Sistema Público de Consulta de Auditorías, <https://datos.asf.gob.mx/>.
#'   El monto se lee del texto de cada pliego. No se cuentan los pliegos sustituidos por otra acción.
#' @name auditorias
NULL
#' @rdname auditorias
"auditorias_municipio"
#' @rdname auditorias
"auditorias_estado"

#' Ingresos y gastos anuales de municipios y de gobiernos estatales, 2019 a 2023
#'
#' Pesos corrientes, una fila por año y lugar. `finanzas_estado` no trae a la Ciudad de México, que el INEGI publica aparte. No todos los municipios reportan cada año.
#' @format Ingresos: `impuestos`, `derechos`, `productos`, `aprovechamientos`, `mejoras`, `participaciones`, `aportaciones`, `financiamiento`.
#'   Gastos: `nomina`, `materiales`, `servicios_generales`, `ayudas`, `bienes`, `inversion_publica`, `deuda`.
#'   Dentro de servicios generales: `publicidad` (comunicación social), `viaticos` y `eventos` (servicios oficiales).
#' @source INEGI, Estadística de Finanzas Públicas Estatales y Municipales.
"finanzas_municipio"
#' @rdname finanzas_municipio
"finanzas_estado"

#' En qué gasta cada gobierno estatal, trimestre por trimestre, 2023 a 2026
#'
#' Pesos corrientes, cifras preliminares. Cada trimestre trae lo acumulado desde enero: el cuarto es el año completo.
#' Del Estado de México sólo incluye al Poder Ejecutivo, sin organismos auxiliares ni autónomos. Los estados no clasifican igual: en 2025, San Luis Potosí y Baja California Sur
#' registran como gasto de capital la mitad o más de su gasto, y Baja California y Chiapas casi nada en salud. Revísalo antes de hacer un ranking.
#' @format Una fila por año, trimestre y estado, con los totales, el tipo de gasto (`gasto_corriente`, `gasto_capital`, `pago_deuda`,
#'   `pensiones`, `participaciones_a_municipios`) y en qué se gasta (`educacion`, `salud`, `seguridad`, `justicia`, `congreso` y otros).
#' @source INEGI, Estadística de Finanzas Públicas Estatales y Municipales, información trimestral.
"gasto_estados"

#' Presupuesto de Egresos de la Federación aprobado, 2025 a 2027
#'
#' Pesos corrientes. Las filas suman el gasto neto total que marca el decreto; por eso hay una fila de neteo, en negativo.
#' @format `anio`, `ramo`, `nombre`, `grupo` y `monto`.
#' @source Cámara de Diputados, Presupuesto de Egresos de la Federación, Anexo 1.
"presupuesto_federal"
