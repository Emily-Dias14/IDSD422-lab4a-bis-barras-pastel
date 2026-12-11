# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: cargar los datos
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv")
print(dim(ventas))  # 280 5

# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (base: DÍAS), absoluta y relativa
# ---------------------------------------------------------------------------
dias_region <- ventas |> count(region) |> mutate(prop = n / sum(n))
dias_suc    <- ventas |> count(sucursal) |> mutate(prop = n / sum(n))
print(dias_region)
print(dias_suc)
cat("Suma absolutas:", sum(dias_region$n), sum(dias_suc$n), "\n")        # 280
cat("Suma relativas:", sum(dias_region$prop), sum(dias_suc$prop), "\n")  # 1

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región (escala desde cero)
# ---------------------------------------------------------------------------
p <- ggplot(dias_region, aes(x = reorder(region, -n), y = n)) +
  geom_col(fill = AZUL, width = 0.6) +
  scale_y_continuous(limits = c(0, 200), expand = c(0, 0)) +
  labs(title = "Días de venta registrados por región (28/09–22/11/2026)",
       x = "Región", y = "Días registrados") +
  theme_minimal()
guardar(p, "barras_dias_region", width = 6)

# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal (horizontales y ordenadas)
# ---------------------------------------------------------------------------
p <- ggplot(dias_suc, aes(x = n, y = reorder(sucursal, n))) +
  geom_col(fill = AZUL, width = 0.6) +
  scale_x_continuous(limits = c(0, 60), expand = c(0, 0)) +
  labs(title = "Días de venta registrados por sucursal",
       x = "Días registrados", y = NULL) +
  theme_minimal()
guardar(p, "barras_dias_sucursal")

# ---------------------------------------------------------------------------
# TODO 5: volumen (base: DÓLARES) y venta media por día
# ---------------------------------------------------------------------------
vol_region <- ventas |> group_by(region) |>
  summarise(dias = n(), ventas = sum(ventas)) |>
  mutate(venta_media_dia = ventas / dias)
vol_suc <- ventas |> group_by(sucursal) |>
  summarise(ventas = sum(ventas)) |>
  mutate(prop = ventas / sum(ventas))

# ---------------------------------------------------------------------------
# TODO 6: barras de volumen (separador de miles, escala desde cero)
# ---------------------------------------------------------------------------
p <- ggplot(vol_region, aes(x = reorder(region, -ventas), y = ventas)) +
  geom_col(fill = ORO, width = 0.6) +
  scale_y_continuous(limits = c(0, NA), labels = label_comma(),
                     expand = expansion(mult = c(0, 0.05))) +
  labs(title = "Ventas totales por región (USD, 8 semanas)",
       x = "Región", y = "Ventas (USD)") +
  theme_minimal()
guardar(p, "barras_volumen_region", width = 6)

p <- ggplot(vol_suc, aes(x = ventas, y = reorder(sucursal, ventas))) +
  geom_col(fill = ORO, width = 0.6) +
  scale_x_continuous(limits = c(0, NA), labels = label_comma(),
                     expand = expansion(mult = c(0, 0.05))) +
  labs(title = "Ventas totales por sucursal (USD, 8 semanas)",
       x = "Ventas (USD)", y = NULL) +
  theme_minimal()
guardar(p, "barras_volumen_sucursal")

# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías, proporción de días)
# ---------------------------------------------------------------------------
p <- ggplot(dias_region, aes(x = "", y = n, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5), color = "white", size = 5) +
  scale_fill_manual(values = c(Sierra = AZUL, Costa = ORO)) +
  labs(title = "Proporción de días por región", fill = "Región") +
  theme_void()
guardar(p, "pastel_dias_region", width = 5, height = 5)

# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías, participación por volumen)
# ---------------------------------------------------------------------------
p <- ggplot(vol_suc, aes(x = "", y = ventas, fill = reorder(sucursal, -ventas))) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5), size = 3.5) +
  labs(title = "Participación en ventas (USD) por sucursal", fill = "Sucursal") +
  theme_void()
guardar(p, "pastel_volumen_sucursal", width = 6, height = 5)

# ---------------------------------------------------------------------------
# TODO 9: tabla comparativa días vs. volumen
# ---------------------------------------------------------------------------
comparacion <- vol_region |>
  mutate(pct_dias = round(dias / sum(dias) * 100, 1),
         pct_volumen = round(ventas / sum(ventas) * 100, 1),
         venta_media_dia = round(venta_media_dia, 2)) |>
  select(region, dias, pct_dias, ventas, pct_volumen, venta_media_dia)
print(comparacion)
cat("Se generaron 6 gráficos.\n")

cat("Listo: revisa los gráficos en figuras/\n")
