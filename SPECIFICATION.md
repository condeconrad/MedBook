# MedBook – Specyfikacja Projektu

## Opis projektu

**MedBook** to mobilna aplikacja iOS wspierająca system rejestracji pacjentów do lekarza. Umożliwia przeglądanie listy dostępnych lekarzy według specjalizacji, rejestrowanie wizyt w wybranych terminach, zarządzanie historią wizyt oraz przechowywanie danych profilu pacjenta. Aplikacja zrealizowana jest w technologii Swift + SwiftUI z architekturą MVVM, zgodnie z wytycznymi Apple Human Interface Guidelines.

---

## Wymagania funkcjonalne

| ID  | Opis                                                                                       |
|-----|--------------------------------------------------------------------------------------------|
| WF1 | Użytkownik może przeglądać listę lekarzy z możliwością filtrowania po specjalizacji.       |
| WF2 | Użytkownik może wyświetlić szczegółowy profil lekarza (bio, ocena, dostępne godziny).     |
| WF3 | Użytkownik może zarejestrować wizytę do lekarza – wybrać datę, godzinę i dodać uwagi.    |
| WF4 | Użytkownik może przeglądać listę nadchodzących i historycznych wizyt.                     |
| WF5 | Użytkownik może anulować zaplanowaną wizytę (z potwierdzeniem przez swipe).               |
| WF6 | Użytkownik może zarządzać swoim profilem pacjenta (dane osobowe i kontaktowe).            |

---

## Wymagania pozafunkcjonalne

| ID   | Opis                                                                                                     |
|------|----------------------------------------------------------------------------------------------------------|
| WNF1 | Interfejs aplikacji zgodny z Apple Human Interface Guidelines – czytelny, spójny, natywny wygląd.       |
| WNF2 | Dane pacjenta i wizyt są trwale przechowywane lokalnie z użyciem UserDefaults (Codable JSON).           |
| WNF3 | Aplikacja działa wyłącznie offline – nie wymaga połączenia z siecią.                                    |

---

## Potencjalni odbiorcy systemu

1. **Pacjenci** – osoby prywatne chcące samodzielnie i wygodnie rejestrować się do lekarzy bez konieczności telefonowania do rejestracji.
2. **Placówki medyczne (przychodnie, gabinety)** – jako narzędzie do demonstracji i prototypowania systemu cyfrowej rejestracji.

---

## Potencjalne korzyści dla użytkowników końcowych

1. **Oszczędność czasu** – rezerwacja wizyty zajmuje kilka sekund, bez oczekiwania w kolejce telefonicznej.
2. **Przegląd dostępności** – pacjent widzi wolne godziny lekarza i może wybrać najdogodniejszy termin.
3. **Historia wizyt** – użytkownik ma w jednym miejscu pełną historię swoich wizyt lekarskich.

---

## Architektura i technologia

- **Język**: Swift 5.9+
- **Framework UI**: SwiftUI
- **Architektura**: MVVM (Model–View–ViewModel)
  - `Models/` – struktury danych: `Doctor`, `Appointment`, `Patient`
  - `ViewModels/` – logika biznesowa oddzielona od warstwy UI: `DoctorViewModel`, `AppointmentViewModel`, `PatientViewModel`
  - `Views/` – wyłącznie warstwa prezentacji; ViewModels wstrzykiwane przez `@EnvironmentObject`
- **Trwałość danych**: `UserDefaults` + `Codable` (JSON)
- **Nawigacja**: `NavigationStack`, `TabView`, `.sheet`

---

## Struktura bazy danych / modele danych

### Doctor
```
id: UUID
firstName: String
lastName: String
specialization: Specialization (enum)
rating: Double
bio: String
availableHours: [String]
```

### Appointment
```
id: UUID
doctorId: UUID
doctorName: String
doctorSpecialization: String
date: Date
hour: String
status: AppointmentStatus (upcoming | completed | cancelled)
notes: String
```

### Patient
```
firstName: String
lastName: String
dateOfBirth: Date
pesel: String
phoneNumber: String
email: String
address: String
```

---

## Struktura projektu

```
MedBook/
├── Models/
│   ├── Doctor.swift          – model lekarza + enum Specialization
│   ├── Appointment.swift     – model wizyty + enum AppointmentStatus
│   └── Patient.swift         – model pacjenta
├── ViewModels/
│   ├── DoctorViewModel.swift      – filtrowanie i wyszukiwanie lekarzy
│   ├── AppointmentViewModel.swift – CRUD wizyt, trwałość danych
│   └── PatientViewModel.swift     – zarządzanie profilem, trwałość danych
├── Views/
│   ├── MainTabView.swift          – główna nawigacja tab bar
│   ├── Doctors/
│   │   ├── DoctorsListView.swift  – lista lekarzy, filtry, wyszukiwarka
│   │   └── DoctorDetailView.swift – szczegóły lekarza, przycisk rejestracji
│   ├── Appointments/
│   │   ├── AppointmentsListView.swift  – lista wizyt (nadchodzące / historia)
│   │   └── BookAppointmentView.swift   – formularz rejestracji wizyty
│   └── Profile/
│       └── ProfileView.swift      – profil pacjenta + edycja
├── MedBookApp.swift               – punkt wejścia aplikacji
└── Assets.xcassets                – zasoby graficzne i kolory
```

---

## Kryteria oceny – pokrycie

| Kryterium                                           | Status    | Uwagi                                                              |
|-----------------------------------------------------|-----------|--------------------------------------------------------------------|
| ≥5 wymagań funkcjonalnych                           | ✅ 6/5    | WF1–WF6                                                            |
| ≥2 wymagania pozafunkcjonalne                       | ✅ 3/2    | WNF1–WNF3                                                          |
| Krótki opis projektu                                | ✅        | Sekcja „Opis projektu"                                             |
| ≥2 potencjalnych odbiorców                          | ✅ 2/2    | Pacjenci, placówki medyczne                                        |
| ≥2 korzyści dla użytkowników                        | ✅ 3/2    | Oszczędność czasu, przegląd dostępności, historia wizyt            |
| Warstwa funkcjonalna zgodna z WF                    | ✅ 6×5pkt | Wszystkie 6 wymagań zaimplementowane                               |
| Warstwa widoku zgodna ze specyfikacją               | ✅ 6×3pkt | Każde WF posiada dedykowany ekran UI                               |
| Separacja logiki od widoku                          | ✅        | Architektura MVVM – ViewModels oddzielone od Views                 |
| Konwencje nazewnicze Swift / formatowanie kodu      | ✅        | camelCase, PascalCase dla typów, SwiftLint-compatible              |
| Dokumentacja / demonstracja projektu                | ✅        | Niniejszy dokument SPECIFICATION.md                                |

---

*Projekt zrealizowany w technologii Swift + SwiftUI jako zaliczenie przedmiotu „Języki programowania Objective-C/Swift", WSB Merito Poznań, 2026.*
