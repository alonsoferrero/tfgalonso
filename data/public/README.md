# Datos públicos (sin modificar)

Ficheros oficiales tal cual se descargaron el 3-4/12/2026. No contienen datos de la empresa colaboradora.

| Fichero | Fuente | Contenido | Enlace |
|---|---|---|---|
| `ine/ipri_grupos_61524.csv` | INE, Índices de Precios Industriales (base 2021) | Índice y tasas por grupo CNAE, mensual. Incluye artes gráficas (181) y tintas (203) | https://www.ine.es/jaxiT3/Tabla.htm?t=61524 |
| `ine/ipi_grupos_60275.csv` | INE, Índice de Producción Industrial (base 2021) | Índice y tasas por grupo CNAE, mensual | https://www.ine.es/jaxiT3/Tabla.htm?t=60275 |
| `ine/icn_divisiones_61703.csv` | INE, Índices de Cifra de Negocios en la Industria (base 2021) | Índice y tasas por división CNAE, mensual | https://www.ine.es/jaxiT3/Tabla.htm?t=61703 |
| `ine/dirce_actividad_estrato_73019.csv` | INE, Directorio Central de Empresas | Empresas por condición jurídica, actividad (grupos CNAE 2009) y estrato de asalariados, 2020-2025 | https://www.ine.es/jaxiT3/Tabla.htm?t=73019 |
| `ine/dirce_ccaa_actividad_estrato_73020.csv` | INE, Directorio Central de Empresas | Empresas por comunidad autónoma, actividad y estrato de asalariados, 2020-2025 | https://www.ine.es/jaxiT3/Tabla.htm?t=73020 |
| `ine/eee_industria_76824.csv` | INE, Estadística Estructural de Empresas: Industria | Principales magnitudes por actividad, 2018-2024 | https://www.ine.es/jaxiT3/Tabla.htm?t=76824 |
| `ine/eee_comercio_76818.csv` | INE, Estadística Estructural de Empresas: Comercio | Principales magnitudes por actividad, 2018-2024 | https://www.ine.es/jaxiT3/Tabla.htm?t=76818 |
| `eurostat/estat_sts_inpp_m.tsv.gz` | Eurostat, `sts_inpp_m` | Precios industriales mensuales, UE | https://ec.europa.eu/eurostat/databrowser/view/sts_inpp_m |
| `omie/marginalpdbc_2021.zip`, `omie/marginalpdbc_2022.zip` | OMIE | Precio horario del mercado diario en España, 2021 y 2022 (de 2023 en adelante solo hay ficheros diarios) | https://www.omie.es/es/file-access-list |

Formato INE: CSV separado por `;`, decimales con coma y miles con punto. `.` significa dato no disponible.

Pendiente de descargar: DataComex, Banco de España (Central de Balances), INE Procedimiento Concursal, Eurostat PRODCOM, OMIE 2023-2026. Ver `docs/fuentes.md`.
