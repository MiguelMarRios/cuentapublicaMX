# Tablas del paquete, a partir de los .csv que resultan de la ASF, el INEGI (EFIPEM anual y trimestral) y el Anexo 1 del Presupuesto de Egresos
l <- function(f, k) read.csv(f, colClasses = stats::setNames("character", k))
auditorias_municipio <- l("asf_mun.csv", "cvegeo"); auditorias_estado <- l("asf_ent.csv", "cve_ent"); finanzas_municipio <- l("fin.csv", "cvegeo")
finanzas_estado <- l("fin_ent.csv", "cve_ent"); gasto_estados <- l("gasto_estados.csv", "cve_ent"); presupuesto_federal <- l("presupuesto_federal.csv", "ramo")
for (n in c("auditorias_municipio", "auditorias_estado", "finanzas_municipio", "finanzas_estado", "gasto_estados", "presupuesto_federal")) save(list = n, file = file.path("..", "data", paste0(n, ".rda")), compress = "xz")
