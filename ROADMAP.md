# 🗺️ My_Journey – Roadmap

Ideen und geplante Features für die Weiterentwicklung der App, grob sortiert nach Aufwand und Nutzen.

---

## 🧹 Phase 0 – Aufräumen

Grundlage für alle weiteren Features:

- [x] **Löschregel für die Packliste:** `packlist` in `Journeys.swift` mit `@Relationship(deleteRule: .cascade)` versehen, damit beim Löschen einer Reise keine verwaisten `PackItem`s in der Datenbank bleiben.
- [ ] **Verkehrsmittel zentral verwalten:** Die doppelte Zuordnung `vehicleSymbolName` in `DetailView.swift` entfernen und stattdessen `VehicleType.iconName` nutzen. `vehicle` direkt als `VehicleType` speichern (Enum `Codable` machen) statt als String.
- [ ] **`stops` nutzen:** Das Feld existiert im Model, wird aber in der UI noch nicht verwendet (siehe Phase 1).
- [ ] **Moderne APIs:** `NavigationView` → `NavigationStack`; `CLGeocoder` (ab iOS 26 deprecated) → `MKGeocodingRequest` / `MKLocalSearch`.
- [ ] **Einheitliche Sprache:** UI-Texte vereinheitlichen und über einen String Catalog (`Localizable.xcstrings`) auf Deutsch und Englisch lokalisieren.
- [ ] **Koordinaten speichern:** Geocoding-Ergebnisse im Model ablegen, statt bei jedem Öffnen der Detailansicht neu zu geocoden (schneller, offline-fähig).

## 🚀 Phase 1 – Schnelle Erfolge

- [ ] **Enddatum und Reisedauer:** inklusive Countdown („Noch 12 Tage 🎉“) in der Liste.
- [ ] **Bevorstehende und vergangene Reisen getrennt:** Abschnitte in der Liste, vergangene Reisen ausgegraut oder als Archiv.
- [ ] **Fortschritt der Packliste:** „8/12 gepackt“ als Fortschrittsbalken bzw. Ring in Detail- und Listenansicht.
- [ ] **Reisen bearbeiten:** Bestehende Reisen nachträglich ändern können.
- [ ] **Ortsvorschläge:** Autovervollständigung für Start und Ziel über `MKLocalSearchCompleter`.
- [ ] **Zwischenstopps:** Mehrere Stationen pro Reise, mit Pins und Polyline über alle Stationen.

## ✨ Phase 2 – Features mit Wow-Effekt

- [ ] **Echte Routen:** `MKDirections` für Auto, zu Fuß und ÖPNV inklusive Distanz und Fahrzeit; geschwungener Großkreis-Bogen für Flüge.
- [ ] **Vorlagen für die Packliste:** „Strand“, „Städtetrip“, „Wandern“, „Business“ – oder die Liste einer früheren Reise übernehmen.
- [ ] **Kategorien in der Packliste:** Kleidung, Hygiene, Technik, Dokumente, mit Icons.
- [ ] **Wetter am Zielort:** Vorhersage über WeatherKit („☀️ 24° am Reisetag“).
- [ ] **Erinnerungen:** Lokale Benachrichtigungen („Morgen geht’s los, Packliste erst 60 % fertig!“).
- [ ] **Widget und Live Activity:** Countdown-Widget für den Homescreen, Live Activity am Reisetag.
- [ ] **Reisetagebuch mit Fotos:** Infos zu einem Tagebuch ausbauen, mit Fotos (`PhotosPicker`), Datum und Ort.

## 🌍 Phase 3 – Größere Ausbaustufen

- [ ] **iCloud-Sync:** SwiftData mit CloudKit (alle Properties optional oder mit Default-Wert).
- [ ] **Reisen teilen:** Packliste oder ganze Reise mit Mitreisenden teilen (CloudKit Sharing oder Export).
- [ ] **Budget und Ausgaben:** Kosten pro Reise mit Kategorien und Währungen, ausgewertet mit Swift Charts.
- [ ] **Statistiken und Weltkarte:** Besuchte Orte auf einer Karte, gereiste Kilometer, CO₂-Schätzung pro Verkehrsmittel.
- [ ] **Buchungen und Dokumente:** Tickets, Boarding-Pässe und Hotelbuchungen als PDF oder Bild an eine Reise hängen.
- [ ] **On-Device-KI:** Packlisten-Vorschläge mit Apples Foundation Models (iOS 26), basierend auf Ziel, Dauer, Wetter und Verkehrsmittel.
- [ ] **Siri und Kurzbefehle:** App Intents wie „Wann ist meine nächste Reise?“ oder „Füge Sonnencreme zur Packliste hinzu“.

## 🧪 Qualität

- [ ] Unit-Tests für die Model-Logik mit dem Swift Testing Framework
- [ ] Leerzustand für die Reiseliste mit `ContentUnavailableView`
- [ ] Screenshots im README

---

## 📌 Empfohlene Reihenfolge

1. Phase 0: Löschregel und `VehicleType` aufräumen
2. Enddatum mit Countdown, Reisen bearbeiten, Ortsvorschläge
3. Echte Routen und Packlisten-Vorlagen
