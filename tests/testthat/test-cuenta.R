test_that("los municipios cuadran con la matriz oficial de la Cuenta Pública 2024", {
  d <- obtener_auditorias(); expect_equal(unique(d$anio), 2024); s <- tapply(d$observado, substr(d$cvegeo, 1, 2), sum) / 1e3
  expect_equal(as.numeric(s[c("01", "07", "08")]), c(209643.0, 2667136.5, 913681.3), tolerance = 1e-5)
  e <- obtener_auditorias(2024, nivel = "estado"); expect_equal(sum(e$observado[e$quien == "municipios"]), sum(d$observado), tolerance = 1e-6)
  expect_equal(d$concluido + d$en_seguimiento + d$en_investigacion, d$observado, tolerance = 1e-6)
})
test_that("suma años y busca por nombre", {
  a <- obtener_auditorias(2022:2024, estado = "Edomex", municipio = "Toluca", sumar = TRUE); expect_equal(nrow(a), 1); expect_equal(a$anio, "2022-2024")
  expect_error(obtener_auditorias(2030), "2025"); expect_error(obtener_auditorias(estado = "Narnia"), "Narnia")
})
test_that("las finanzas cuadran con el INEGI", {
  t <- obtener_finanzas(2023, municipio = "15106", formato = "pesos"); expect_equal(t$gasto_total, 5336019685); expect_equal(t$nomina, 2076755614)
  p <- obtener_finanzas(2023, municipio = "15106"); expect_equal(p$nomina, round(100 * 2076755614 / 5336019685, 1)); expect_gt(p$ingresos_propios, p$impuestos)
})
test_that("lee los montos del texto", {
  x <- c("Pública por un monto de $10,939,210.56 (DIEZ MILLONES NOVECIENTOS)", "Federal por un monto de 2,694,437.12 pesos (dos millones)", "por un monto de 434.3 miles de pesos", "daño de $5,000.00 en nómina")
  expect_equal(cuentapublicaMX:::leer_monto(x), c(10939210.56, 2694437.12, 434300, 5000))
})
test_that("2025 está y avisa que falta una entrega", {
  expect_message(d <- obtener_auditorias(2025), "incompleta"); expect_equal(sum(d$observado) / 1e6, 5243.3, tolerance = 1e-4)
})
test_that("el presupuesto suma lo que dice el decreto", {
  s <- tapply(presupuesto_federal$monto, presupuesto_federal$anio, sum); expect_equal(as.numeric(s), c(9302015800000, 10193683700000, 10636488100000))
  k <- obtener_presupuesto(c(2026, 2027)); expect_equal(k$cambio[k$ramo == "22"], 36274541672 - 21837221581); expect_equal(sum(obtener_presupuesto(2027)$pct), 100, tolerance = .001)
})
test_that("gasto de los estados", {
  d <- suppressMessages(obtener_gasto_estados()); expect_equal(nrow(d), 32); n <- obtener_gasto_estados(2026, 3, "Nuevo León", "pesos"); expect_equal(n$gasto_total, 130749660019); expect_equal(n$salud, 5739053405)
  expect_error(obtener_gasto_estados(2026), "trimestre"); expect_equal(nrow(obtener_finanzas(2023, nivel = "estado")), 31)
})
