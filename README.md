# Menu Profitability SQL

Bir kafe menüsündeki ürünlerin birim maliyet, satış fiyatı ve aylık satış adetlerini SQLite üzerinde analiz ederek **Menu Engineering Matrisi** ile sınıflandıran küçük bir SQL ve Python projesi.

Yiyecek-içecek işletmelerinde hangi ürünlerin gerçekten kâr getirdiğini, hangilerinin sadece yüksek hacimle dönüp marjı erittiğini ve hangilerinin menüde öne çıkarılması gerektiğini veriyle görebilmek için hazırlandı. Harici paket gerektirmez; yalnızca Python'ın yerleşik `sqlite3` modülünü kullanır.

## Sınıflandırma Mantığı

`sql/analysis.sql` sorgusu, CTE (`WITH`) kullanarak her ürünün birim kârını (`sale_price - unit_cost`) ve toplam satış adedini tüm menünün ortalamasıyla kıyaslar:

- **Star:** Ortalamanın üzerinde satış ve ortalamanın üzerinde birim kâr. Kaliteyi koruyup menüde öne çıkarılması gereken ürünler.
- **Plowhorse:** Çok satan ama birim kârı ortalamanın altında kalan ürünler. Fiyat düzenlemesi veya reçete maliyeti optimizasyonu gerektirir.
- **Puzzle:** Birim kârı yüksek olmasına rağmen az satan ürünler. Görünürlüğü artırılarak veya çapraz satışla desteklenebilir.
- **Dog:** Hem satış adedi hem birim kârı ortalamanın altında kalan ürünler. Menüden çıkarılması veya yenilenmesi değerlendirilebilir.

## Dosya Yapısı

```text
menu-profitability-sql/
├── sql/
│   ├── schema_and_seed.sql   # Tablo şemaları (products, sales) ve örnek veriler
│   └── analysis.sql          # CTE, JOIN ve CASE WHEN tabanlı analiz sorgusu
├── run_analysis.py           # Sorguyu çalıştırıp report.md üreten script
└── README.md
```

## Kullanım

Python 3.10 ve üzeri yeterlidir.

```bash
python run_analysis.py
```

Çalıştırıldığında özet sonuç terminale yazdırılır ve detaylı tablo `report.md` dosyasına kaydedilir.

## Örnek Çıktı

Örnek `2026-11` verisiyle (ortalama birim kâr: 98.40 TL, ortalama satış: 222.5 adet):

```text
=== MENU KARLILIK ANALIZI ===
- Cafe Latte                 | Adet: 420 | Birim Kar:  96.00 TL | Toplam Kar: 40,320.00 TL | [Plowhorse]
- Iced Americano             | Adet: 380 | Birim Kar:  96.00 TL | Toplam Kar: 36,480.00 TL | [Plowhorse]
- San Sebastian Cheesecake   | Adet: 260 | Birim Kar: 115.00 TL | Toplam Kar: 29,900.00 TL | [Star]
- Filtre Kahve               | Adet: 290 | Birim Kar:  80.00 TL | Toplam Kar: 23,200.00 TL | [Plowhorse]
- Tereyagli Kruvasan         | Adet: 310 | Birim Kar:  67.00 TL | Toplam Kar: 20,770.00 TL | [Plowhorse]
- Espresso                   | Adet: 210 | Birim Kar:  67.00 TL | Toplam Kar: 14,070.00 TL | [Dog]
- Cold Brew                  | Adet: 110 | Birim Kar: 115.00 TL | Toplam Kar: 12,650.00 TL | [Puzzle]
- V60 Pour Over              | Adet:  95 | Birim Kar: 133.00 TL | Toplam Kar: 12,635.00 TL | [Puzzle]
- Signature Citrus Mocktail  | Adet:  85 | Birim Kar: 127.00 TL | Toplam Kar: 10,795.00 TL | [Puzzle]
- Matcha Latte               | Adet:  65 | Birim Kar:  88.00 TL | Toplam Kar:  5,720.00 TL | [Dog]

Rapor olusturuldu: report.md
```

## Kendi Verini Test Etme

`sql/schema_and_seed.sql` dosyasındaki `INSERT` satırlarını kendi ürün ve satış verilerinle güncelleyip `python run_analysis.py` komutunu tekrar çalıştırman yeterli.
