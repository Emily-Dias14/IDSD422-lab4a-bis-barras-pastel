# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 10/12/2026
**Integrante:** Emily Dias · **Repositorio:** github.com/Emily-Dias14/IDSD422-lab4a-bis-barras-pastel

## Resumen ejecutivo

Comparamos las dos regiones con dos bases distintas: **días** registrados (frecuencia) y **dólares** vendidos (volumen), con 280 registros (5 sucursales × 56 días, del 28/09 al 22/11/2026). En días gana Sierra (60 %), pero solo porque tiene 3 sucursales y Costa tiene 2. En dólares las dos regiones quedan casi parejas (51.8 % contra 48.2 %), y **por día Costa vende 2,212 USD frente a 1,588 USD de Sierra**, alrededor de 39 % más. Antes de leer cualquier gráfico hay que preguntarse: ¿qué estamos contando, días o dólares?

## 1. Tablas de frecuencia (base: días)

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0.60 |
| Costa | 112 | 0.40 |
| **Total** | **280** | **1.00** |

| Sucursal | Región | Frecuencia absoluta | Frecuencia relativa |
|---|---|---:|---:|
| Quito Norte | Sierra | 56 | 0.20 |
| Quito Sur | Sierra | 56 | 0.20 |
| Cuenca | Sierra | 56 | 0.20 |
| Guayaquil Centro | Costa | 56 | 0.20 |
| Guayaquil Norte | Costa | 56 | 0.20 |
| **Total** | | **280** | **1.00** |

Las dos tablas cierran en 280 y en 1.0. La frecuencia de días mide **cuántos registros** hay de cada categoría, es decir, la cobertura. **No mide cuánto se vendió**: cada sucursal aporta 56 días, así que Sierra tiene más días solo porque tiene más sucursales.

## 2. Barras de días

<img src="figuras/barras_dias_region.png" width="49%"> <img src="figuras/barras_dias_sucursal.png" width="49%">

**Figura 1 (días por región):** Sierra registra 168 días y Costa 112, una relación de 60/40. El eje parte de cero y dice "Días registrados", así que la altura de cada barra es la cantidad real de días.
**Figura 2 (días por sucursal):** las cinco sucursales tienen 56 días cada una; la cobertura está completa y es pareja. Las barras van en horizontal para que los nombres largos se lean bien.

## 3. Días vs. volumen

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60.0 % | 266,792 | 51.8 % | 1,588.05 |
| Costa | 112 | 40.0 % | 247,784 | 48.2 % | 2,212.36 |
| **Total** | **280** | **100 %** | **514,576** | **100 %** | 1,837.77 |

En **días**, la región con más registros es Sierra (168). En **dólares por día**, la que más vende es Costa (2,212 USD contra 1,588 USD). Las respuestas no coinciden porque los días dependen del número de sucursales (Sierra tiene 3 y Costa 2), mientras que la venta media por día mide lo que rinde cada día de operación.

## 4. Barras de volumen (base: dólares)

<img src="figuras/barras_volumen_region.png" width="49%"> <img src="figuras/barras_volumen_sucursal.png" width="49%">

**Figura 3 (volumen por región):** Sierra suma 266,792 USD y Costa 247,784 USD. La ventaja de Sierra, que en días era de 60/40, en dólares baja a 51.8/48.2. El eje está en USD con separador de miles y parte de cero.
**Figura 4 (volumen por sucursal):** Guayaquil Centro es la que más vende (130,917 USD) y Cuenca la que menos (72,471 USD). Las dos sucursales de Costa ocupan los dos primeros puestos. Las barras están ordenadas de mayor a menor porque el mensaje es "quién vende más", y van en horizontal para que los nombres se lean completos.

## 5. Pasteles

<img src="figuras/pastel_dias_region.png" width="40%"> <img src="figuras/pastel_volumen_sucursal.png" width="40%">

**Figura 5 (pastel de región, días):** con dos categorías se lee bien (60 % contra 40 %), pero **no aporta nada nuevo frente a la Figura 1**: es el mismo dato en otro formato.
**Figura 6 (pastel de sucursal, dólares):** las cinco porciones están entre 14 % y 25 % y el ojo no logra ordenarlas. Por ejemplo, cuesta distinguir Guayaquil Norte (22.7 %) de Quito Norte (21.1 %). Para comparar se deben usar las **barras horizontales ordenadas** de la Figura 4.

## 6. Interpretación para gerencia

**Por día, la región que más vende es Costa:** 2,212 USD frente a 1,588 USD de Sierra, alrededor de 39 % más. Sierra tiene más días (60 %) solo porque opera 3 sucursales contra 2, y por eso también suma algo más en dólares totales (51.8 %). Si se mira solo el conteo de días, se llega a una conclusión equivocada. Para evaluar el rendimiento hay que usar los dólares por día; Guayaquil Centro es la sucursal de referencia y Cuenca la que más margen tiene para mejorar.

*Código:* `scripts/practica_barras_pastel.py` (Python) y `scripts/practica_barras_pastel.R` (R, versión bonus). Ambos se ejecutan desde la raíz (`python scripts/practica_barras_pastel.py` o `Rscript scripts/practica_barras_pastel.R`), dan las mismas cifras y guardan las 6 figuras en `figuras/`.
