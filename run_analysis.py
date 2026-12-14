from pathlib import Path
import sqlite3

SCHEMA_SQL = Path("sql/schema_and_seed.sql")
ANALYSIS_SQL = Path("sql/analysis.sql")
REPORT_PATH = Path("report.md")


def run_analysis() -> list[sqlite3.Row]:
    """Bellekte SQLite veritabani olusturur ve menu karlilik sorgusunu calistirir."""
    conn = sqlite3.connect(":memory:")
    conn.row_factory = sqlite3.Row

    try:
        conn.executescript(SCHEMA_SQL.read_text(encoding="utf-8"))
        cursor = conn.execute(ANALYSIS_SQL.read_text(encoding="utf-8"))
        return cursor.fetchall()
    finally:
        conn.close()


def export_markdown_report(rows: list[sqlite3.Row], output_path: Path) -> None:
    """SQL sonucunu Markdown tablosu olarak disari aktarir."""
    total_revenue = sum(r["total_revenue"] for r in rows)
    total_profit = sum(r["total_profit"] for r in rows)
    total_units = sum(r["total_sold"] for r in rows)
    avg_margin = (total_profit / total_revenue * 100) if total_revenue > 0 else 0.0

    lines = [
        "# Menu Karlilik ve Performans Raporu",
        "",
        "## Genel Ozet",
        f"- **Toplam Satis Adedi:** {total_units:,}",
        f"- **Toplam Ciro:** {total_revenue:,.2f} TL",
        f"- **Toplam Brut Kar:** {total_profit:,.2f} TL (%{avg_margin:.1f} kar marji)",
        "",
        "## Menu Engineering Siniflandirmasi",
        "| Urun | Kategori | Adet | Birim Kar (TL) | Toplam Kar (TL) | Sinif | Onerilen Aksiyon |",
        "| :--- | :--- | :---: | :---: | :---: | :--- | :--- |",
    ]

    for r in rows:
        lines.append(
            f"| {r['name']} | {r['category']} | {r['total_sold']} | "
            f"{r['unit_margin']:.2f} | {r['total_profit']:,.2f} | "
            f"**{r['menu_class']}** | {r['recommended_action']} |"
        )

    output_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    rows = run_analysis()
    export_markdown_report(rows, REPORT_PATH)

    print("=== MENU KARLILIK ANALIZI ===")
    for r in rows:
        print(
            f"- {r['name']:<26} | Adet: {r['total_sold']:>3} | "
            f"Birim Kar: {r['unit_margin']:>6.2f} TL | "
            f"Toplam Kar: {r['total_profit']:>9,.2f} TL | [{r['menu_class']}]"
        )
    print(f"\nRapor olusturuldu: {REPORT_PATH}")


if __name__ == "__main__":
    main()
