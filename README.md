# Mini Katalog Uygulaması (Flutter)

**Hazırlayan:** Alpay Reyhan  
**Eğitim Kapsamı:** Flutter Mobil Uygulama Geliştirme – Haftalık Proje Çıktısı

## Proje Açıklaması

**Mini Katalog Uygulaması**, Flutter ve Dart kullanılarak hiçbir harici paket eklenmeden (yalnızca `material.dart` ile) geliştirilmiş temel seviye bir mobil e-ticaret katalog uygulamasıdır.

Proje kapsamında aşağıdaki temel Flutter yapıları uygulanmıştır:
- **Widget Mimarisi:** `StatelessWidget` ve `StatefulWidget` kullanımı, özel kart bileşeni (`ProductCard`)
- **Sayfa Geçişleri ve Navigasyon:** `Navigator.pushNamed`, `Navigator.pop` ve `Route Arguments` ile sayfalar arası veri taşıma
- **Veri Modelleme ve JSON:** `Product` model sınıfı (`fromJson` / `toJson`) ve `assets/data/products.json` üzerinden dinamik veri okuma
- **Listeleme ve Filtreleme:** `GridView.builder` ile 2 sütunlu ürün kartları, `ListView.builder` ile kategori filtreleri ve anlık metin arama
- **Sepet State Simülasyonu:** Ürün ekleme, adet artırma/azaltma, sepet temizleme ve toplam tutar hesaplama

## Klasör Yapısı

```text
mini_katalog/
├── assets/
│   └── data/
│       └── products.json        # Simülasyon ürün verileri (JSON)
├── lib/
│   ├── main.dart                # Uygulama giriş noktası ve Named Routes
│   ├── models/
│   │   └── product.dart         # Product (fromJson/toJson) ve CartItem modelleri
│   ├── screens/
│   │   ├── home_screen.dart     # Ana sayfa, banner, arama, filtre ve GridView
│   │   ├── product_detail_screen.dart  # Route Arguments ile ürün detay ekranı
│   │   └── cart_screen.dart     # Sepet listesi ve state güncelleme simülasyonu
│   └── widgets/
│       └── product_card.dart    # Yeniden kullanılabilir ürün kartı widget'ı
├── screenshots/                 # Uygulama ekran görüntüleri
└── pubspec.yaml                 # Proje yapılandırması ve asset tanımları
```

## Kullanılan Flutter Sürümü

- **Flutter SDK:** 3.24+ (Material 3)
- **Dart SDK:** 3.5+ (Null Safety)
- **Bağımlılıklar:** Yalnızca varsayılan `flutter` (`material.dart`)

## Çalıştırma Adımları

1. Depoyu bilgisayarınıza klonlayın:
   ```bash
   git clone https://github.com/<KULLANICI_ADIN>/mini-katalog-uygulamasi.git
   cd mini-katalog-uygulamasi
   ```
2. Gerekli bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Uygulamayı bağlı cihazda, emülatörde veya tarayıcıda çalıştırın:
   ```bash
   flutter run
   ```

## Uygulama Ekran Görüntüleri

| Ana Sayfa (Ürün Listesi) | Ürün Detay Ekranı | Sepet Ekranı |
| :---: | :---: | :---: |
| ![Ana Sayfa](screenshots/home.png) | ![Ürün Detay](screenshots/detail.png) | ![Sepet](screenshots/cart.png) |
