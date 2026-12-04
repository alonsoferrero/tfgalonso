# TFG: traslado de subidas de precio y retención de clientes en un distribuidor de consumibles gráficos

Trabajo Fin de Grado, Business Analytics (UFV), curso 26/27. Autor: Alonso Ferrero.

**Pregunta:** cómo trasladó la empresa colaboradora a sus clientes las subidas de precio de los fabricantes, qué efecto tuvo en el volumen y en la pérdida de clientes, y qué parte de la pérdida corresponde a cierres de imprentas y qué parte a cambios de proveedor. Datos de la empresa colaboradora disponibles: 2021 a 2026.

## Qué hay y qué NO hay en este repositorio

| Carpeta | Contenido | ¿Se sube? |
|---|---|---|
| `R/` | Código | Sí |
| `docs/` | Notas y fuentes | Sí |
| `data/public/` | Datos oficiales (INE, Eurostat, OMIE), ver [`data/public/README.md`](data/public/README.md) | Sí |
| `data/asg_raw/` | Exportaciones originales de la empresa colaboradora | **NO** (ignorada por git) |
| `data/asg_interim/` | Datos de la empresa colaboradora ya unidos o limpios | **NO** |
| `data/sample/` | Muestra anonimizada | **NO** hasta tener la conformidad escrita de la empresa colaboradora |

Los datos de la empresa colaboradora son información confidencial. Las carpetas correspondientes están en `.gitignore`. Antes de cada `git push`, revisa con `git status` y `git diff --cached --stat` que no hay ficheros de datos de la empresa colaboradora.

## Orden de ejecución

1. `R/00_setup.R`: paquetes y rutas.
2. `R/01_descarga_publicos.R`: descarga de datos públicos (completar códigos de serie).
3. `R/02_anonimizar_asg.R`: anonimiza y reescala (solo en local).

## Datos públicos

Indice con enlaces y descripción de cada fichero en [`data/public/README.md`](data/public/README.md). Fuentes previstas y series: [`docs/fuentes.md`](docs/fuentes.md).

## Datos de la empresa colaboradora

No se publican. La muestra anonimizada se entrega a la universidad por Canvas.
