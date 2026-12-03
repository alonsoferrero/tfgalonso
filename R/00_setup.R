# 00_setup.R: paquetes y rutas
paquetes <- c("dplyr", "readr", "readxl", "stringr", "stringi",
              "httr2", "jsonlite", "fixest", "survival")
nuevos <- setdiff(paquetes, rownames(installed.packages()))
if (length(nuevos)) install.packages(nuevos)
invisible(lapply(paquetes, library, character.only = TRUE))

dir_public  <- "data/public"
dir_raw     <- "data/asg_raw"      # NO se sube a git
dir_interim <- "data/asg_interim"  # NO se sube a git
dir_sample  <- "data/sample"       # NO se sube sin conformidad de la empresa colaboradora
