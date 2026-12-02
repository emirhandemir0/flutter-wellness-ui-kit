# Flutter Wellness & ROM UI Kit

[![CI](https://github.com/emirhandemir0/flutter-wellness-ui-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/emirhandemir0/flutter-wellness-ui-kit/actions/workflows/ci.yml)

**Flutter (Dart 3 + Material 3)** ile geliştirilmiş; günlük hareket özeti, etkileşimli **Eklem Hareket Açıklığı (ROM)** ölçüm kaydı ve cihaz içi gizlilik/sağlıklı yaşam rehberliği arayüzlerini içeren modüler mobil UI kiti.

> **Bilgilendirme:** Bu depo yalnızca kullanıcı arayüzü ve hesaplama mimarisi örneğidir; tıbbi teşhis veya tedavi aracı değildir.

---

## Ekran ve Katman Yapısı

```mermaid
flowchart LR
    APP["WellnessApp\n(Material 3 NavigationBar)"] --> DASH["DashboardScreen\n(Form Puanı · Tamamlama · ROM Gelişimi)"]
    APP --> ROM["RomTrackerScreen\n(Açı Kaydı + Geçmiş Listesi)"]
    APP --> GUIDE["GuideScreen\n(Güvenlik Bildirimi + Gizlilik İlkesi)"]
    DASH --> CALC["RomProgressCalculator\n(Saf Dart Hesaplama)"]
    ROM --> CALC
```

---

## Çalıştırma ve Testler

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

---

## Lisans

MIT — [Emirhan Demir](https://github.com/emirhandemir0)
