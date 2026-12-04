<p align="center">
  <img src="assets/images/others/app_logo.png" alt="Digital Engineer logo" width="120">
</p>

<h1 align="center">Digital Engineer · المهندس الإلكتروني الشامل</h1>

<p align="center">
  A free construction quantity calculator for civil engineers, built with Flutter.<br>
  <a href="https://play.google.com/store/apps/details?id=eng.civil.digital"><b>Get it on Google Play</b></a>
  · 10,000+ downloads · 4.2★
</p>

---

## What it does

Digital Engineer calculates the material quantities a site engineer needs every day, using standard civil engineering methods, and shows the equation behind every result so it can be checked by hand.

| Module | What it calculates |
|---|---|
| **Concrete** | Footings, rectangular and circular columns, beams, solid and flat slabs |
| **Reinforcing steel** | Steel for footings, columns, beams and slabs (by bar diameter and spacing) |
| **Bricks** | Number of bricks and mortar per m² and per m³ |
| **Excavation** | Earthworks and sand fill volumes |
| **Plastering** | Plaster quantities for walls, with openings deducted |
| **Ceramic tiles** | Ceramic tile quantities for floors and walls |
| **Equations** | The formulas used by each calculator, explained |
| **PDF reports** | Export a quantity report as PDF |

The interface is in Arabic, for the Arabic-speaking construction community, where most quantity-surveying tools are English-only or paid.

## Who it's for

Site engineers, technical-office and QS engineers, civil engineering students and contractors who need fast, verifiable estimates on site.

## Tech stack

- Flutter / Dart (Android, with iOS, Windows and Linux targets in the project)
- State management: `flutter_bloc` (Cubit)
- `pdf` for report export, `google_mobile_ads` for ads
- Fonts: IBM Plex Sans Arabic and Noto Naskh Arabic (SIL Open Font License)

## Getting started

```bash
git clone https://github.com/Abduljalil2020/Digital-Engineer.git
cd Digital-Engineer
flutter pub get
flutter run
```

To build your own copy, replace `android/app/google-services.json` with a file from your own Firebase project, and use your own AdMob IDs in `lib/shared/ads/ads.dart`.

## Project structure

```
lib/
  modules/      one folder per calculator (concrete, steel, brick, plastering, ...)
  models/       data models (e.g. openings in walls)
  shared/       cubit state, PDF export, ads, styles, shared widgets
assets/
  images/       diagrams used inside each calculator
  fonts/        Arabic fonts
```

## Contributing

Contributions are welcome, especially:

- new calculators (paint, waterproofing, formwork, cost estimation)
- tests that check each calculation against worked examples
- English translation of the interface

Open an issue to discuss an idea, or send a pull request. If you change a formula, please cite the engineering reference it comes from.

## Author

**Mohamed Abduljalil**, civil engineer (finishing works, technical office, BIM/QS) and developer.
[GitHub](https://github.com/Abduljalil2020) · [LinkedIn](https://www.linkedin.com/in/mohammed-abduljalil-312251202/)

## License

The source code is released under the [MIT License](LICENSE). Bundled fonts keep their own SIL Open Font License.
