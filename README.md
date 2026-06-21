# Mini Katalog Uygulaması

5 günlük Flutter eğitiminin proje çıktısıdır. Giyim temalı, kart tabanlı bir
mini katalog uygulamasıdır. Eğitim müfredatında geçen tüm temel konular
(widget yapısı, navigasyon, JSON modeli, GridView, ListTile, Drawer ve basit
sepet state yönetimi) tek bir projede toplanmıştır.

## Kısa Açıklama

Mini Katalog, kullanıcıya 10 farklı giyim ürünü sunan, arama / kategori
filtreleme, ürün detay ekranı ve sepet simülasyonu içeren bir mobil
uygulamadır. Veriler `assets/data/products.json` dosyasından
`rootBundle` üzerinden okunur; herhangi bir harici paket veya gerçek bir
API kullanılmaz — yalnızca Flutter SDK'nın `material.dart` çatısı
kullanılır.

## Kullanılan Flutter Sürümü

| Bileşen | Sürüm |
|---|---|
| Flutter | **3.44.2 (stable channel)** |
| Dart | 3.12.2 |
| Tema | Material 3 |
| Ek paket | Yok (sadece `material.dart`) |

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Beden / Renk Seçimi | Sepet | Hakkında |
|:---:|:---:|:---:|:---:|:---:|
| ![Ana Sayfa](screenshots/01_home.png) | ![Ürün Detayı](screenshots/02_detail.png) | ![Beden / Renk](screenshots/03_order.png) | ![Sepet](screenshots/04_cart.png) | ![Hakkında](screenshots/05_about.png) |

## Özellikler

- Material 3 tabanlı modern UI teması
- Ürünleri lokal `products.json` dosyasından okuma (rootBundle simülasyonu)
- `PromoBanner` widget ile tanıtım alanı (Container + margin + gradient örneği)
- Arama `TextField`'i ve kategori `ChoiceChip`'leri ile dinamik filtreleme
- 2 sütunlu `GridView.builder` ile kart tabanlı ürün listesi
- Sepete eklemeden önce beden ve renk seçimi (bottom sheet + detay ekranı)
- `Drawer` + `ListTile` ile yan menü (Ana Sayfa / Sepet / Hakkında)
- Detay sayfası (Route Arguments ile gelen `Product` nesnesi)
- AppBar'da badge'li sepet ikonu
- `ChangeNotifier` + `InheritedNotifier` ile basit sepet state yönetimi
  (harici paket yok)
- "Hakkında" ekranı (ListTile + Card + Container margin örnekleri)
- Hibrit görsel stratejisi: `ProductImage` ile `imageUrl` (web CORS uyumlu) +
  yerel placeholder desteği

## Çalıştırma Adımları

### 1. Ön Koşullar

- [Flutter SDK 3.19+](https://docs.flutter.dev/get-started/install) yüklü olmalı
- `flutter --version` komutu çalışmalı (PATH'e ekli olmalı)
- Bir tarayıcı (Chrome / Edge) veya bir Android emülatör / fiziksel cihaz

### 2. Bağımlılıkları Yükle

```bash
cd mini_katalog
flutter pub get
```

### 3. Platform Klasörlerini Oluştur (İlk Kurulum)

Bu repo Dart kaynak kodlarını, asset'leri ve `pubspec.yaml`'ı içerir; platforma
özel klasörler (`android/`, `ios/`, `web/`, `windows/`) versiyon kontrolüne
dahil edilmemiştir. İlk çalıştırmadan önce bunları üretin:

```bash
flutter create . --project-name mini_katalog --platforms=web,android
```

### 4. Çalıştır

```bash
# Web (en hızlı, herhangi bir cihaz/emülatör gerektirmez)
flutter run -d chrome

# Android emülatöründe
flutter run -d emulator-5554

# Mevcut tüm cihazları listele
flutter devices
```

### 5. Test ve Statik Analiz

```bash
flutter analyze        # statik kontroller
flutter test           # 11 birim test (Product + CartState)
```

## GitHub'a Yükleme

1. [GitHub](https://github.com/new) üzerinde **mini-katalog** adında boş bir
   public repo oluşturun (README, .gitignore veya lisans eklemeyin).
2. Proje klasöründe:

```bash
cd mini_katalog
git add .
git commit -m "Mini Katalog: Flutter eğitim projesi teslim sürümü"
git branch -M main
git remote add origin https://github.com/KULLANICI_ADINIZ/mini-katalog.git
git push -u origin main
```

`KULLANICI_ADINIZ` yerine kendi GitHub kullanıcı adınızı yazın. İlk push'ta
GitHub hesabınızla giriş yapmanız istenebilir.