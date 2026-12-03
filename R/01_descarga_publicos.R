# 01_descarga_publicos.R: descarga de series del INE para artes gráficas y tintas
# NO usa códigos de serie fijos: localiza las tablas base 2021 por la API del INE
# y filtra las series por nombre. (Script sin ejecutar: probar y ajustar los filtros.)
# Referencia de la API: https://ine.es/dyngs/DAB/es/index.htm?cid=1100
source("R/00_setup.R")
library(tidyr)

api <- "https://servicios.ine.es/wstempus/js/ES/"
get_json <- function(path) {
  request(paste0(api, path)) |> req_perform() |>
    resp_body_string() |> fromJSON(flatten = TRUE)
}

# ---- 1) Operaciones del INE que nos interesan ----
ops <- get_json("OPERACIONES_DISPONIBLES")
ops_obj <- ops |>
  filter(grepl("Precios Industriales|Producci.n Industrial|Cifras de Negocios en la Industria|Exportaci.n .*Importaci.n",
               Nombre, ignore.case = TRUE))
print(ops_obj[, c("Id", "Codigo", "Nombre")])   # revisar qué ha encontrado

# ---- 2) Tablas base 2021 por divisiones, grupos o clases (nacional) ----
tablas <- lapply(ops_obj$Codigo, \(cod) {
  t <- get_json(paste0("TABLAS_OPERACION/", cod)); t$operacion <- cod; t
}) |> bind_rows() |>
  filter(grepl("2021", Nombre), grepl("divisi|grupo|clase", Nombre, ignore.case = TRUE),
         grepl("nacional", Nombre, ignore.case = TRUE))
print(tablas[, c("operacion", "Id", "Nombre")])  # revisar y quedarse con las útiles

# ---- 3) Descargar desde 2021 y quedarse con artes gráficas y tintas ----
patron <- "artes gr.ficas|impresi.n|reproducci.n de soportes|tintas de imprenta|pinturas, barnices"
bajar_tabla <- function(id) {
  d <- get_json(paste0("DATOS_TABLA/", id, "?date=20210101:"))
  d |> filter(grepl(patron, Nombre, ignore.case = TRUE)) |>
    select(COD, Nombre, Data) |> unnest(Data) |>
    transmute(tabla = id, cod_serie = COD, serie = Nombre,
              fecha = as.Date(as.POSIXct(Fecha / 1000, origin = "1970-01-01")),
              valor = Valor)
}
series <- lapply(tablas$Id, \(i) tryCatch(bajar_tabla(i), error = \(e) NULL)) |> bind_rows()
write_csv(series, file.path(dir_public, "ine_artes_graficas_tintas.csv"))
# El fichero resultante lista los códigos de serie reales (cod_serie): copiarlos a docs/fuentes.md

# ---- Tablas ya localizadas a mano (sin verificar su contenido) ----
# IPI base 2021, secciones: tpx 73709. IPI base 2021, grupos: t 60275.
# ICN base 2021, divisiones: tpx 78911.
# IPRIX/IPRIM base 2021: divisiones tpx 78916, grupos tpx 78914.
# IPRI base 2021, ponderaciones por clases: t 61535.
# Descartar la tabla 1800 (IPRI por divisiones): solo llega a 2012.
# Las tablas "tpx" se piden como .../DATOS_TABLA/tpx/<id>.
