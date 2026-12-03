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

## Cómo localizar las series de artes gráficas y tintas (INE)

- Clasificación CNAE-2009: artes gráficas = división 18 (181 impresión y servicios relacionados, 182 reproducción de soportes grabados). Tintas de imprenta = grupo 20.3 (pinturas, barnices y revestimientos similares; tintas de imprenta y masillas).
- Tablas encontradas (base 2021, sin verificar su contenido): IPI secciones (tpx 73709) y grupos (t 60275); ICN divisiones (tpx 78911); IPRIX/IPRIM divisiones (tpx 78916) y grupos (tpx 78914); IPRI ponderaciones por clases (t 61535).
- La tabla 1800 del IPRI por divisiones solo llega a 2012: no sirve.
- Los códigos de serie definitivos los genera `R/01_descarga_publicos.R` (columna `cod_serie` del CSV resultante). Copiarlos aquí al ejecutarlo.
