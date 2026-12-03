# 01_descarga_publicos.R: series del INE (IPRI, IPI, ICN) de artes gráficas y tintas
# Códigos localizados el 3/12/2026 con la API de INE (Tempus3), base 2021, desde 2021.
# API: https://ine.es/dyngs/DAB/es/index.htm?cid=1100
# Nota: la tabla es un Excel/CSV; ejecutar en local (el INE sí responde desde tu equipo).
source("R/00_setup.R")
library(tidyr)

series_ine <- tibble::tribble(
  ~cod,        ~nombre,                          ~fuente, ~detalle,
  # IPRI (precios industriales, mercado interior), mensual, tabla 61524
  "IPR37399", "ipri_artes_graficas",             "IPRI",  "Artes gráficas y servicios relacionados (índice)",
  "IPR37398", "ipri_reproduccion_soportes",      "IPRI",  "Reproducción de soportes grabados (índice)",
  "IPR37394", "ipri_pinturas_tintas_imprenta",   "IPRI",  "Pinturas, barnices, tintas de imprenta y masillas (índice)",
  # IPI (producción industrial), mensual, tabla 60275 (grupos, nacional)
  "IPI14070", "ipi_artes_graficas",              "IPI",   "Artes gráficas y servicios relacionados (índice)",
  "IPI14069", "ipi_reproduccion_soportes",       "IPI",   "Reproducción de soportes grabados (índice)",
  "IPI14064", "ipi_pinturas_tintas_imprenta",    "IPI",   "Pinturas, barnices, tintas de imprenta y masillas (índice)",
  # ICN (cifra de negocios), mensual, tabla 61703 (divisiones, nacional)
  "ICN2294",  "icn_artes_graficas",              "ICN",   "Artes gráficas y reproducción de soportes grabados (índice)"
)

bajar_serie <- function(cod) {
  url <- paste0("https://servicios.ine.es/wstempus/js/ES/DATOS_SERIE/", cod, "?date=20210101:")
  r <- request(url) |> req_perform() |> resp_body_string() |> fromJSON(flatten = TRUE)
  tibble::tibble(cod_serie = cod,
                 fecha = as.Date(as.POSIXct(r$Data$Fecha / 1000, origin = "1970-01-01")),
                 valor = r$Data$Valor)
}

datos <- series_ine |>
  mutate(d = lapply(cod, bajar_serie)) |>
  tidyr::unnest(d, names_repair = "minimal") |>
  select(fuente, nombre, cod_serie, detalle, fecha, valor)

write_csv(datos, file.path(dir_public, "ine_artes_graficas_tintas.csv"))
message("Filas descargadas: ", nrow(datos))

# Otras tablas útiles (mismas operaciones, base 2021):
# IPRI divisiones nacional+CCAA mensual: 61523 | IPRI grupos nacional: 61524
# IPI divisiones nacional: 60274 | IPI grupos nacional: 60275
# ICN divisiones nacional: 61703 (ajustada de calendario: 61708; desestacionalizada: 61711)
# Descartar las tablas antiguas del IPRI (ids 1800, 3393): terminan en 2012-2013.
