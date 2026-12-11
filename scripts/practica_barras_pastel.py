# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico aplicadas:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # Formato con separador de miles para los ejes en USD
    miles = FuncFormatter(lambda x, _: f"{x:,.0f}")

    # TODO 1: cargar datos
    ventas = pd.read_csv("data/ventas_diarias.csv")
    print(ventas.shape)  # (280, 5)

    # TODO 2: tablas de frecuencia (base: DÍAS)
    dias_region = ventas["region"].value_counts()
    rel_region = ventas["region"].value_counts(normalize=True)
    dias_suc = ventas["sucursal"].value_counts()
    rel_suc = ventas["sucursal"].value_counts(normalize=True)
    print(pd.DataFrame({"absoluta": dias_region, "relativa": rel_region}))
    print(pd.DataFrame({"absoluta": dias_suc, "relativa": rel_suc}))
    print("Suma absolutas:", dias_region.sum(), dias_suc.sum())  # 280
    print("Suma relativas:", rel_region.sum(), rel_suc.sum())    # 1.0

    # TODO 3: barras de días por región (escala desde cero)
    fig, ax = plt.subplots(figsize=(6, 4))
    dias_region.plot(kind="bar", ax=ax, color=AZUL)
    ax.set_title("Días de venta registrados por región (28/09–22/11/2026)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_dias_region")

    # TODO 4: barras de días por sucursal (horizontales y ordenadas)
    fig, ax = plt.subplots(figsize=(7, 4))
    dias_suc.sort_values().plot(kind="barh", ax=ax, color=AZUL)
    ax.set_title("Días de venta registrados por sucursal")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, 60)
    guardar(fig, "barras_dias_sucursal")

    # TODO 5: volumen (base: DÓLARES) y venta media por día
    vol_region = ventas.groupby("region")["ventas"].sum()
    vol_suc = ventas.groupby("sucursal")["ventas"].sum()
    media_region = vol_region / dias_region

    # TODO 6: barras de volumen
    # Por región: verticales, ordenadas, desde cero y con separador de miles
    fig, ax = plt.subplots(figsize=(6, 4))
    vol_region.sort_values(ascending=False).plot(kind="bar", ax=ax, color=ORO)
    ax.set_title("Ventas totales por región (USD, 8 semanas)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, None)
    ax.yaxis.set_major_formatter(miles)
    ax.tick_params(axis="x", rotation=0)
    guardar(fig, "barras_volumen_region")

    # Por sucursal: horizontales y ordenadas por magnitud
    fig, ax = plt.subplots(figsize=(7, 4))
    vol_suc.sort_values().plot(kind="barh", ax=ax, color=ORO)
    ax.set_title("Ventas totales por sucursal (USD, 8 semanas)")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, None)
    ax.xaxis.set_major_formatter(miles)
    guardar(fig, "barras_volumen_sucursal")

    # TODO 7: pastel de región (2 categorías, proporción de días)
    fig, ax = plt.subplots(figsize=(5, 5))
    dias_region.plot(kind="pie", ax=ax, autopct="%.1f%%", startangle=90,
                     colors=[AZUL, ORO], textprops={"color": "white"})
    ax.set_ylabel("")
    ax.set_title("Proporción de días por región")
    guardar(fig, "pastel_dias_region")

    # TODO 8: pastel de sucursal (5 categorías, participación por volumen)
    fig, ax = plt.subplots(figsize=(5, 5))
    vol_suc.sort_values(ascending=False).plot(kind="pie", ax=ax, autopct="%.1f%%", startangle=90)
    ax.set_ylabel("")
    ax.set_title("Participación en ventas (USD) por sucursal")
    guardar(fig, "pastel_volumen_sucursal")

    # TODO 9: tabla comparativa días vs. volumen
    comparacion = pd.DataFrame({
        "dias": dias_region,
        "pct_dias": (rel_region * 100).round(1),
        "ventas_usd": vol_region,
        "pct_volumen": (vol_region / vol_region.sum() * 100).round(1),
        "venta_media_dia": media_region.round(2),
    })
    print(comparacion)
    print("Se generaron 6 gráficos.")

    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
