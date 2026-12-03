# Fuentes de datos públicas

Completar la fecha de consulta y el código de serie al descargar cada una.

| Fuente | Qué aporta | Uso | Código de serie / enlace | Consultado |
|---|---|---|---|---|
| INE, Índice de Producción Industrial (IPI) | Actividad mensual de las artes gráficas | Separar caída del sector de caída de la empresa colaboradora | (pendiente) | |
| INE, Índice de Precios Industriales (IPRI) | Precios de artes gráficas y de tintas, pinturas y barnices | Comparar subidas de fabricantes con mercado | (pendiente) | |
| INE, Índices de Cifra de Negocios | Facturación mensual del sector | Demanda de los clientes | (pendiente) | |
| INE, DIRCE | Empresas por actividad, tamaño y provincia, altas y bajas | Cierres de imprentas por provincia | (pendiente) | |
| INE, Estadística Estructural de Empresas | Facturación, empleo y márgenes por actividad | Comparar clientes con la media del sector | (pendiente) | |
| INE, Procedimiento Concursal | Concursos por actividad | Contexto de cierres (comprobar nivel de detalle) | (pendiente) | |
| BORME | Disoluciones, concursos y extinciones con nombre y fecha | Identificar clientes que cerraron (cruce por CIF, solo en local) | https://www.boe.es/diario_borme/ | |
| Banco de España, Central de Balances | Ratios por actividad | Salud financiera del sector | (pendiente) | |
| DataComex | Importación y exportación de tintas y consumibles | Referencia de precios de coste | (pendiente) | |
| Eurostat, PRODCOM y precios industriales | Producción y precios en la UE | Comparativa con Europa | (pendiente) | |
| OMIE | Precio de la electricidad | Explicar recargos energéticos | (pendiente) | |
| Neobis, estudio económico del sector | Empresas, ingresos y márgenes por tamaño | Contexto | (pendiente) | |
| Comunicados de precios de Flint Group (2022, 2023) | Fechas y magnitud de las subidas | Fechar los eventos de subida | (pendiente) | |

Nota: el INE está pasando a CNAE-2025. Comprobar que las series 2021-2026 son comparables.

## Series del INE localizadas (3/12/2026, API Tempus3, base 2021, mensuales)

| Fuente | Código | Serie | Tabla | Cobertura vista |
|---|---|---|---|---|
| IPRI | IPR37399 | Artes gráficas y servicios relacionados (índice, mercado interior) | 61524 | 2021/01 a 2026/10 |
| IPRI | IPR37398 | Reproducción de soportes grabados (índice) | 61524 | idem |
| IPRI | IPR37394 | Pinturas, barnices, tintas de imprenta y masillas (índice) | 61524 | idem |
| IPI | IPI14070 | Artes gráficas y servicios relacionados (índice) | 60275 | 2021/01 a 2026/09 |
| IPI | IPI14069 | Reproducción de soportes grabados (índice) | 60275 | |
| IPI | IPI14064 | Pinturas, barnices, tintas de imprenta y masillas (índice) | 60275 | |
| ICN | ICN2294 | Artes gráficas y reproducción de soportes grabados (índice) | 61703 | |

Clasificación CNAE-2009: artes gráficas = división 18; tintas de imprenta = grupo 20.3.
Las tablas antiguas del IPRI (ids 1800 y 3393) terminan en 2012-2013 y no sirven.
Pendiente: comprobar la cobertura de las series IPI14069, IPI14064 e ICN2294 al ejecutar el script.
