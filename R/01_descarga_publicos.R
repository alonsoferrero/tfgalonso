# 01_descarga_publicos.R: descarga de series públicas del INE
# Rellena los códigos de serie en docs/fuentes.md y aquí.
# API de tempus del INE: https://servicios.ine.es/wstempus/js/ES/DATOS_SERIE/<COD>
source("R/00_setup.R")

series_ine <- c(
  # nombre_corto = "CODIGO_SERIE_INE",
  # ipri_artes_graficas = "IPRI....",   # PENDIENTE
  # ipi_artes_graficas  = "IPI....",    # PENDIENTE
)

bajar_serie_ine <- function(cod) {
  url <- paste0("https://servicios.ine.es/wstempus/js/ES/DATOS_SERIE/", cod, "?nult=200")
  resp <- request(url) |> req_perform() |> resp_body_string() |> fromJSON()
  tibble::tibble(fecha = as.Date(as.POSIXct(resp$Data$Fecha / 1000, origin = "1970-01-01")),
                 valor = resp$Data$Valor, serie = cod)
}

for (nm in names(series_ine)) {
  d <- bajar_serie_ine(series_ine[[nm]])
  write_csv(d, file.path(dir_public, paste0(nm, ".csv")))
  message("Descargada: ", nm)
}
# OMIE, Eurostat, DataComex, BdE: descarga manual o añadir aquí su función.
