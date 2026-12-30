anio_de <- function(anio, hay) {
  if (is.null(anio)) return(max(hay)); if (!all(anio %in% hay)) cli::cli_abort("Hay datos de {min(hay)} a {max(hay)}."); as.integer(anio)
}
filtra <- function(d, estado, municipio) {
  if (!is.null(municipio)) {
    if (!"cvegeo" %in% names(d)) cli::cli_abort("Para un municipio usa {.code nivel = \"municipio\"}.")
    m <- territorioMX::as_cvegeo(municipio, estado = estado); if (anyNA(m)) cli::cli_abort(c("No reconozco {.val {municipio[is.na(m)]}}.", i = "Si el nombre se repite, agrega {.arg estado}."))
    return(d[d$cvegeo %in% m, ])
  }
  if (!is.null(estado)) { e <- territorioMX::as_cve_ent(estado); if (anyNA(e)) cli::cli_abort("No reconozco {.val {estado[is.na(e)]}}."); d <- d[(if ("cvegeo" %in% names(d)) substr(d$cvegeo, 1, 2) else d$cve_ent) %in% e, ] }
  d
}
nombra <- function(d) {
  m <- territorioMX::municipios
  if ("cve_ent" %in% names(d)) { p <- tapply(m$poblacion, m$cve_ent, sum, na.rm = TRUE); n <- setdiff(names(d), c("anio", "trimestre", "cve_ent"))
    return(list(d = data.frame(d[intersect(c("anio", "trimestre"), names(d))], cve_ent = d$cve_ent, nombre_estado = territorioMX::as_nombre_estado(d$cve_ent), d[n]), pob = as.numeric(p[d$cve_ent]))) }
  i <- match(d$cvegeo, m$cvegeo)
  list(d = data.frame(anio = d$anio, cvegeo = d$cvegeo, nombre_estado = territorioMX::as_nombre_estado(substr(d$cvegeo, 1, 2)), nombre_municipio = m$nombre_municipio[i], d[-(1:2)]), pob = m$poblacion[i])
}
por <- function(a, b) ifelse(!is.na(b) & b > 0, a / b, NA_real_)

#' Montos observados por la Auditoría Superior de la Federación
#'
#' @param anio Cuenta pública, de 2016 a 2025. Pueden ser varias. Vacío: 2024, la última completa. De 2025 sólo están las dos primeras entregas.
#' @param estado,municipio Nombres o claves. Vacíos: todo el país.
#' @param nivel `"municipio"` o `"estado"`.
#' @param sumar `TRUE` suma los años que pidas en una sola fila por lugar.
#' @return Pesos corrientes, más `por_aclarar` (lo que sigue abierto o pasó a investigación), `pct_sin_aclarar` y, por municipio,
#'   `por_aclarar_hab`, con la población de 2020. Un monto observado no es un desvío probado: ver [cuentapublicaMX-package].
#' @examples
#' obtener_auditorias(2024, estado = "Puebla")
#' obtener_auditorias(2018:2024, nivel = "estado", sumar = TRUE)
#' @export
obtener_auditorias <- function(anio = NULL, estado = NULL, municipio = NULL, nivel = c("municipio", "estado"), sumar = FALSE) {
  nivel <- match.arg(nivel); d <- if (nivel == "municipio") cuentapublicaMX::auditorias_municipio else cuentapublicaMX::auditorias_estado
  a <- if (is.null(anio)) 2024L else anio_de(anio, d$anio); d <- filtra(d[d$anio %in% a, ], estado, municipio)
  if (2025 %in% a) cli::cli_inform(c("!" = "La cuenta p\u00fablica 2025 est\u00e1 incompleta: s\u00f3lo trae las dos primeras entregas. No la compares con otros a\u00f1os."))
  if (!nrow(d)) { cli::cli_inform(c("!" = "La ASF no tiene acciones ah\u00ed en {a}. Puede que no lo haya auditado.")); return(d) }
  k <- if (nivel == "municipio") "cvegeo" else c("cve_ent", "quien"); n <- c("auditorias", "acciones", "pliegos", "observado", "concluido", "en_seguimiento", "en_investigacion")
  if (sumar) { d <- stats::aggregate(d[n], d[k], sum); d <- cbind(anio = if (length(a) > 1) paste0(min(a), "-", max(a)) else a, d) }
  if (nivel == "municipio") { z <- nombra(d); d <- z$d } else d <- data.frame(anio = d$anio, cve_ent = d$cve_ent, nombre_estado = territorioMX::as_nombre_estado(d$cve_ent), d[c("quien", n)])
  d$por_aclarar <- d$en_seguimiento + d$en_investigacion; d$pct_sin_aclarar <- round(100 * por(d$por_aclarar, d$observado), 1)
  if (nivel == "municipio") d$por_aclarar_hab <- round(por(d$por_aclarar, z$pob), 1)
  d <- d[order(-d$por_aclarar), ]; rownames(d) <- NULL; d
}

#' En qué gasta y de dónde saca dinero un municipio o un gobierno estatal
#'
#' @param anio De 2019 a 2023. Pueden ser varios. Vacío: el más reciente.
#' @param formato `"porcentaje"` (del gasto o del ingreso total), `"por_habitante"` (pesos, con población de 2020) o `"pesos"`.
#' @inheritParams obtener_auditorias
#' @return Una fila por lugar y año. `ingresos_propios` suma impuestos, derechos, productos, aprovechamientos y contribuciones de mejoras.
#' @examples
#' obtener_finanzas(2023, estado = "Nuevo León")
#' obtener_finanzas(2019:2023, estado = "Edomex", municipio = "Toluca", formato = "por_habitante")
#' @export
obtener_finanzas <- function(anio = NULL, estado = NULL, municipio = NULL, formato = c("porcentaje", "por_habitante", "pesos"), nivel = c("municipio", "estado")) {
  formato <- match.arg(formato); nivel <- match.arg(nivel); d <- if (nivel == "municipio") cuentapublicaMX::finanzas_municipio else cuentapublicaMX::finanzas_estado; d <- filtra(d[d$anio %in% anio_de(anio, d$anio), ], estado, municipio)
  if (!nrow(d)) { cli::cli_inform(c("!" = "Ese lugar no report\u00f3 en esos a\u00f1os.")); return(d) }
  z <- nombra(d); d <- z$d; pr <- c("impuestos", "derechos", "productos", "aprovechamientos", "mejoras"); d$ingresos_propios <- ifelse(rowSums(!is.na(d[pr])) > 0, rowSums(d[pr], na.rm = TRUE), NA)
  ing <- c(pr, "participaciones", "aportaciones", "financiamiento", "ingresos_propios"); gas <- setdiff(names(d), c(ing, "anio", "cvegeo", "cve_ent", "nombre_estado", "nombre_municipio", "ingreso_total", "gasto_total"))
  if (formato == "porcentaje") { for (v in ing) d[[v]] <- round(100 * por(d[[v]], d$ingreso_total), 1); for (v in gas) d[[v]] <- round(100 * por(d[[v]], d$gasto_total), 1) }
  if (formato == "por_habitante") for (v in c(ing, gas, "ingreso_total", "gasto_total")) d[[v]] <- round(por(d[[v]], z$pob), 1)
  rownames(d) <- NULL; d
}

#' En qué gasta cada gobierno estatal, con datos hasta 2026
#'
#' @param anio De 2023 a 2026. Pueden ser varios. Vacío: 2025, el último año completo.
#' @param trimestre De 1 a 4. Trae lo acumulado desde enero, así que 4 es el año completo. De 2026 sólo hay hasta el 3.
#' @param estado Nombres o claves. Vacío: los 32.
#' @param formato `"porcentaje"` (del gasto total), `"por_habitante"` (pesos, con población de 2020) o `"pesos"`.
#' @return Una fila por estado, año y trimestre. Son cifras preliminares: ver [gasto_estados].
#' @examples
#' obtener_gasto_estados(2025, estado = "Nuevo León")
#' obtener_gasto_estados(2023:2026, trimestre = 3, estado = "Puebla", formato = "pesos")
#' @export
obtener_gasto_estados <- function(anio = NULL, trimestre = 4, estado = NULL, formato = c("porcentaje", "por_habitante", "pesos")) {
  formato <- match.arg(formato); d <- cuentapublicaMX::gasto_estados; a <- if (is.null(anio)) 2025L else anio_de(anio, d$anio)
  d <- filtra(d[d$anio %in% a & d$trimestre %in% trimestre, ], estado, NULL)
  if (!nrow(d)) cli::cli_abort("No hay datos de ese trimestre. De 2026 usa {.code trimestre = 3}.")
  if (any(d$cve_ent == "15")) cli::cli_inform(c("!" = "Del Estado de M\u00e9xico s\u00f3lo viene el Poder Ejecutivo: no lo compares directo con los dem\u00e1s."))
  z <- nombra(d); d <- z$d; v <- setdiff(names(d), c("anio", "trimestre", "cve_ent", "nombre_estado", "ingreso_total", "gasto_total", "impuestos", "financiamiento"))
  if (formato == "porcentaje") { for (k in v) d[[k]] <- round(100 * por(d[[k]], d$gasto_total), 1); for (k in c("impuestos", "financiamiento")) d[[k]] <- round(100 * por(d[[k]], d$ingreso_total), 1) }
  if (formato == "por_habitante") for (k in c(v, "ingreso_total", "gasto_total", "impuestos", "financiamiento")) d[[k]] <- round(por(d[[k]], z$pob), 1)
  rownames(d) <- NULL; d
}

#' Presupuesto federal aprobado por ramo
#'
#' @param anio 2025, 2026 o 2027. Vacío: 2027. Si das dos, los compara.
#' @return Con un año, el monto y su porcentaje del gasto neto total. Con dos, el `cambio` en pesos y en porcentaje, sin descontar inflación.
#' @examples
#' obtener_presupuesto(2027)
#' obtener_presupuesto(c(2026, 2027))
#' @export
obtener_presupuesto <- function(anio = NULL) {
  p <- cuentapublicaMX::presupuesto_federal; a <- anio_de(anio, p$anio); if (length(a) > 2) cli::cli_abort("Da uno o dos a\u00f1os.")
  f <- function(y) { d <- p[p$anio == y, ]; d$pct <- round(100 * d$monto / sum(d$monto), 2); d }
  if (length(a) == 1) { d <- f(a); d <- d[order(-d$monto), ]; rownames(d) <- NULL; return(d) }
  a <- sort(a); x <- f(a[1]); y <- f(a[2]); k <- union(y$ramo, x$ramo); i <- match(k, x$ramo); j <- match(k, y$ramo)
  d <- data.frame(ramo = k, nombre = ifelse(is.na(j), x$nombre[i], y$nombre[j]), de = x$monto[i], a = y$monto[j]); d$cambio <- d$a - d$de; d$cambio_pct <- round(100 * ifelse(!is.na(d$de) & d$de != 0, d$cambio / abs(d$de), NA), 1)
  names(d)[3:4] <- paste0("monto_", a); d <- d[order(-d$cambio), ]; rownames(d) <- NULL; d
}

#' Descargar el detalle completo de la ASF
#'
#' Baja la base pública más reciente, con el texto de cada acción, y saca el monto de cada pliego. Pesa unos 25 MB.
#'
#' @param archivo Ruta de un .zip o .csv ya bajado. Vacío: lo descarga.
#' @param desde Primera cuenta pública que quieres.
#' @return Una tabla con una fila por acción y la columna `monto`, en pesos, para los pliegos de observaciones.
#' @examples
#' \dontrun{
#' d <- descargar_asf(desde = 2023)
#' subset(d, tipo_accion == "Pliego de Observaciones" & grepl("FOFISP", texto))
#' }
#' @export
descargar_asf <- function(archivo = NULL, desde = 2016) {
  if (is.null(archivo)) { archivo <- tempfile(fileext = ".zip"); utils::download.file("https://datos.asf.gob.mx/exportar", archivo, mode = "wb", quiet = TRUE) }
  if (grepl("\\.zip$", archivo)) archivo <- utils::unzip(archivo, exdir = tempfile("asf"))[1]
  d <- utils::read.csv(archivo, colClasses = "character", fileEncoding = "UTF-8-BOM", check.names = FALSE)
  names(d)[1:17] <- c("anio_ejecucion", "anio", "grupo", "sector", "ente", "estado", "tipo_auditoria", "numero", "titulo", "universo_miles", "muestra_miles", "dirigida_a", "tipo_accion", "clave", "superveniente", "texto", "estatus")
  d$anio <- as.integer(d$anio); d <- d[!is.na(d$anio) & d$anio >= desde, ]; d$monto <- NA_real_; i <- d$tipo_accion == "Pliego de Observaciones"; d$monto[i] <- leer_monto(d$texto[i]); rownames(d) <- NULL; d
}
leer_monto <- function(x) {
  saca <- function(p) { m <- regmatches(x, regexpr(p, x, perl = TRUE)); r <- rep(NA_character_, length(x)); r[regexpr(p, x, perl = TRUE) > 0] <- m; r }
  a <- saca("por\\s+(un|el)\\s+(monto|importe|total)[^0-9$]{0,60}\\$?\\s*[0-9,]+(\\.[0-9]+)?(\\s*(de\\s+)?(miles|millones) de pesos)?")
  for (p in c("[$]\\s*[0-9,]+(\\.[0-9]+)?", "[0-9,]{4,}(\\.[0-9]+)?\\s*(de\\s+)?pesos")) a[is.na(a)] <- saca(p)[is.na(a)]
  n <- suppressWarnings(as.numeric(gsub(",", "", sub("^[^0-9]*([0-9,]+(\\.[0-9]+)?).*$", "\\1", a)))); n * ifelse(grepl("miles de pesos$", a), 1e3, ifelse(grepl("millones de pesos$", a), 1e6, 1))
}
