# Branchen-Presets

Jedes Preset ist ein Startpunkt, kein Gesetz. Pro Kunde mindestens eine Sache bewusst anders machen (Akzentfarbe aus dem Logo, eigene Fotos, ein besonderes Detail), damit zwei Läden derselben Branche nie gleich aussehen.

Farben: `bg` Seitenhintergrund · `surface` Karten/Abschnitte · `text` Fließtext · `accent` Buttons/Links · `accent2` Details.
Schriften: Fontsource-Slugs für `scripts/fonts.sh` (alle frei, lokal einbindbar). Erst Überschrift, dann Text.
Stil-Varianten: Wenn der Kunde „edel“ will → Variante B, „modern/jung“ → Variante C.

---

## Café / Kaffeerösterei
- **Stil:** warm, handgemacht, ruhig. Viel Weißraum, große Fotos von Getränken und Händen.
- **A Klassisch warm:** bg `#F7F1E8` · surface `#EFE4D3` · text `#2B211A` · accent `#B5562B` · accent2 `#6E7F5E` — `fraunces` + `manrope`
- **B Edel:** bg `#FAFAF7` · surface `#F0EEE8` · text `#1C1C1A` · accent `#2F3B2F` · accent2 `#C2A878` — `cormorant` + `inter-tight`
- **C Jung/Specialty:** bg `#FFF8EE` · surface `#FFE7C7` · text `#1F1A17` · accent `#E4572E` · accent2 `#2E5EAA` — `bricolage-grotesque` + `dm-sans`
- **Abschnitte:** Hero mit Signature-Getränk · Karte (Kaffee, Kuchen, Frühstück mit Preisen) · Über uns/Bohnen-Herkunft · Galerie · Öffnungszeiten mit „Jetzt geöffnet“ · Anfahrt · Instagram-Link
- **CTA:** „Route planen“, „Tisch reservieren“ (wenn es Plätze gibt)
- **Schema.org:** `CafeOrCoffeeShop`

## Restaurant
- **Stil:** stimmungsvoll, appetitlich. Dunkle Variante für Abendlokale, helle für Mittagstisch.
- **A Dunkel elegant:** bg `#14110F` · surface `#1F1A17` · text `#EDE6DA` · accent `#C9A86A` · accent2 `#7A2E2A` — `playfair-display` + `work-sans`
- **B Mediterran hell:** bg `#FBF7F0` · surface `#F2E9DA` · text `#2A2420` · accent `#A23B2A` · accent2 `#5A7A4A` — `dm-serif-display` + `dm-sans`
- **C Modern/Fusion:** bg `#F4F2EE` · surface `#FFFFFF` · text `#111111` · accent `#111111` · accent2 `#E9B44C` — `syne` + `inter-tight`
- **Abschnitte:** Hero mit Gericht · Speisekarte (Kategorien, Preise, Allergene-Hinweis) · Mittagstisch/Wochenkarte · Reservierung · Events/Catering · Galerie · Öffnungszeiten · Bewertungen
- **CTA:** „Tisch reservieren“ (Telefon oder Reservierungstool), „Speisekarte ansehen“
- **Schema.org:** `Restaurant` mit `servesCuisine`, `menu`, `acceptsReservations`

## Pizzeria / Döner / Imbiss / Lieferdienst
- **Stil:** laut, appetitlich, schnell. Große Bilder, große Preise, Bestellen in 1 Tipp.
- **A Klassisch rot:** bg `#FFF9F2` · surface `#FFEBD6` · text `#1D1A18` · accent `#D7261E` · accent2 `#2B8A3E` — `bebas-neue` + `barlow`
- **B Street:** bg `#111111` · surface `#1C1C1C` · text `#F5F5F5` · accent `#FFC300` · accent2 `#FF5733` — `anton` + `archivo`
- **Abschnitte:** Hero mit Angebot · Speisekarte mit Nummern & Preisen · Lieferung/Abholung, Liefergebiet, Mindestbestellwert · Öffnungszeiten · Telefon groß
- **CTA:** „Jetzt anrufen & bestellen“ (sticky auf dem Handy), Lieferando/Wolt-Link falls vorhanden
- **Schema.org:** `FastFoodRestaurant` oder `Restaurant`

## Bäckerei / Konditorei
- **Stil:** handwerklich, ehrlich, Tradition. Mehl-, Brot- und Karamelltöne.
- **A Tradition:** bg `#FBF6EE` · surface `#F1E6D2` · text `#3A2A1C` · accent `#8C5A2B` · accent2 `#C9A15B` — `libre-baskerville` + `source-sans-3`
- **B Patisserie:** bg `#FFF7F5` · surface `#FBE5E1` · text `#3B2A2E` · accent `#B4536A` · accent2 `#D8B26E` — `italiana` + `jost`
- **Abschnitte:** Hero · Sortiment (Brot, Brötchen, Torten) · Tortenbestellung/Anlässe · Filialen mit Zeiten · Handwerk/Geschichte · Stellenangebote (Bäcker suchen immer!)
- **CTA:** „Torte bestellen“, „Filiale finden“
- **Schema.org:** `Bakery`

## Bar / Cocktailbar / Club
- **Stil:** dunkel, Nacht, Licht-Akzente, wenig Text.
- **A Speakeasy:** bg `#0E0D0C` · surface `#1A1714` · text `#EADFCB` · accent `#B8860B` · accent2 `#6B1F2A` — `bodoni-moda` + `jost`
- **B Neon:** bg `#0A0A12` · surface `#151524` · text `#F2F2F7` · accent `#FF3D81` · accent2 `#2DE2E6` — `unbounded` + `space-grotesk`
- **Abschnitte:** Hero (Video/Atmosphäre) · Drinks-Karte · Events/Kalender · Reservierung/Gruppen · Galerie · Öffnungszeiten
- **Schema.org:** `BarOrPub`

## Friseur (Damen/Unisex)
- **Stil:** hell, modern, Vorher/Nachher-Bilder, Team mit Gesichtern.
- **A Soft Luxus:** bg `#FAF7F4` · surface `#F1E9E2` · text `#2A2422` · accent `#9C6B5A` · accent2 `#C8B6A6` — `cormorant-garamond` + `manrope`
- **B Clean modern:** bg `#FFFFFF` · surface `#F4F4F2` · text `#151515` · accent `#151515` · accent2 `#D9B8A3` — `instrument-serif` + `inter-tight`
- **Abschnitte:** Hero · Leistungen mit Preisen (ab-Preise) · Team · Galerie/Looks · Online-Termin · Produkte/Marken · Bewertungen · Öffnungszeiten
- **CTA:** „Termin buchen“ (Treatwell, Planity, Shore o. ä. oder Telefon/WhatsApp)
- **Schema.org:** `HairSalon`

## Barbershop
- **Stil:** maskulin, kontrastreich, Vintage oder Urban.
- **A Vintage:** bg `#121212` · surface `#1E1E1E` · text `#EDEDED` · accent `#C8A15A` · accent2 `#8B1E1E` — `oswald` + `barlow`
- **B Urban hell:** bg `#F3F1ED` · surface `#E6E2DA` · text `#111111` · accent `#111111` · accent2 `#B23A2B` — `archivo-black` + `archivo`
- **Abschnitte:** Hero · Preise (Haarschnitt, Bart, Kombi, Kinder) · Barber-Team · Galerie · Termin/Walk-in-Info · Öffnungszeiten
- **Schema.org:** `BarberShop` (bzw. `HairSalon`)

## Kosmetik / Nagelstudio / Spa / Massage
- **Stil:** ruhig, sanft, hochwertig. Viel Luft, runde Formen, zarte Farben.
- **A Spa:** bg `#F7F5F0` · surface `#ECE7DD` · text `#2E2B27` · accent `#7D8F7A` · accent2 `#C9B79C` — `marcellus` + `figtree`
- **B Nails/Beauty:** bg `#FFF6F7` · surface `#FBE3E7` · text `#2D1F23` · accent `#C25B7A` · accent2 `#E8C1A0` — `playfair-display` + `poppins`
- **Abschnitte:** Hero · Behandlungen (Dauer + Preis) · Gutscheine · Über mich/Team · Galerie · Termin · Hygiene/Produkte
- **CTA:** „Termin vereinbaren“, „Gutschein verschenken“
- **Schema.org:** `BeautySalon`, `NailSalon`, `DaySpa`

## Tattoo- / Piercing-Studio
- **Stil:** Kunst, dunkel, Portfolio im Vordergrund.
- **A Ink:** bg `#0F0F0F` · surface `#1A1A1A` · text `#E8E8E8` · accent `#E8E8E8` · accent2 `#B22222` — `unifrakturmaguntia` (nur Logo/Akzent!) + `space-grotesk`; Alternativ Überschrift `big-shoulders-display`
- **Abschnitte:** Hero · Artists mit Stil-Beschreibung · Portfolio-Galerie (nach Stil filterbar) · Ablauf & Preise · Pflege-Hinweise · FAQ · Anfrageformular (Motiv, Größe, Körperstelle)
- **Schema.org:** `TattooParlor`

## Fitnessstudio / Personal Trainer / Yoga
- **A Gym:** bg `#0D0D0D` · surface `#1A1A1A` · text `#F2F2F2` · accent `#D4FF3A` · accent2 `#FF4D2E` — `anton` + `inter`
- **B Yoga/Pilates:** bg `#F6F3EE` · surface `#EAE3D8` · text `#2F2B26` · accent `#A0715A` · accent2 `#7E8C6A` — `fraunces` + `figtree`
- **Abschnitte:** Hero · Angebote/Kurse · Kursplan · Preise/Mitgliedschaften · Trainer · Probetraining · Bewertungen
- **CTA:** „Kostenloses Probetraining“
- **Schema.org:** `ExerciseGym`, `SportsActivityLocation`

## Arztpraxis / Physiotherapie / Heilpraktiker
- **Stil:** vertrauenswürdig, klar, barrierearm. Keine Spielereien, große Schrift, guter Kontrast.
- **A Medizin:** bg `#FFFFFF` · surface `#F1F6F8` · text `#14262E` · accent `#0F6E8C` · accent2 `#5BB5A2` — `source-serif-4` + `source-sans-3`
- **B Physio warm:** bg `#FBFAF7` · surface `#EEF2EC` · text `#1F2A24` · accent `#2E7D5B` · accent2 `#E0A458` — `lora` + `nunito-sans`
- **Abschnitte:** Hero mit Sprechzeiten · Leistungen · Team (mit Qualifikationen) · Termin (Doctolib o. ä.) · Neupatienten-Info · Anfahrt/Parken/Barrierefreiheit · Notfall-Hinweis (116117)
- **Achtung:** Heilmittelwerbegesetz (keine Heilversprechen), Berufsrecht im Impressum → `recht.md`
- **Schema.org:** `Physician`, `MedicalClinic`, `Physiotherapy`

## Zahnarzt / Kieferorthopäde
- **A:** bg `#FFFFFF` · surface `#F2F7FA` · text `#102A3A` · accent `#1A8FB8` · accent2 `#A8D5BA` — `plus-jakarta-sans` + `plus-jakarta-sans`
- **Abschnitte:** wie Arztpraxis + Angstpatienten-Bereich, Prophylaxe, Kinder
- **Schema.org:** `Dentist`

## Kfz-Werkstatt / Autohaus / Reifen
- **Stil:** robust, technisch, ehrlich. Kräftige Schrift, klare Preise, schnell anrufen.
- **A Werkstatt:** bg `#F4F4F2` · surface `#FFFFFF` · text `#161616` · accent `#E35205` · accent2 `#1F3A5F` — `barlow-condensed` + `barlow`
- **B Dunkel/Premium:** bg `#111315` · surface `#1B1E21` · text `#ECEDEE` · accent `#E10600` · accent2 `#9AA3AB` — `oswald` + `inter`
- **Abschnitte:** Hero · Leistungen (Inspektion, HU/AU, Reifen, Klima, Unfall) · Festpreise · Ablauf · Marken · Ersatzwagen · Bewertungen · Termin/Rückruf
- **CTA:** „Termin anfragen“, „Jetzt anrufen“
- **Schema.org:** `AutoRepair`, `AutoDealer`

## Handwerk (Elektriker, Sanitär/Heizung, Maler, Dachdecker, Schreiner, Garten- und Landschaftsbau)
- **Stil:** zuverlässig, regional, Referenzen zeigen. Vorher/Nachher und Teamfotos.
- **A Blau zuverlässig:** bg `#F7F8FA` · surface `#FFFFFF` · text `#14202B` · accent `#1D5FA8` · accent2 `#F2A900` — `archivo` + `inter`
- **B Holz/Natur (Schreiner, GaLaBau):** bg `#F6F3EC` · surface `#ECE5D6` · text `#26231E` · accent `#4F6B3A` · accent2 `#A7703B` — `epilogue` + `work-sans`
- **Abschnitte:** Hero mit Einzugsgebiet · Leistungen · Referenzen/Projekte · Ablauf (Anfrage → Termin → Angebot → Umsetzung) · Team/Meisterbetrieb · Karriere/Azubis · Kontakt/Rückruf · Notdienst falls vorhanden
- **CTA:** „Kostenloses Angebot anfragen“, „Notdienst anrufen“
- **Schema.org:** `Electrician`, `Plumber`, `HousePainter`, `RoofingContractor`, `HomeAndConstructionBusiness`

## Reinigung / Gebäudeservice / Umzug / Hausmeister
- **A:** bg `#F5FAFB` · surface `#FFFFFF` · text `#102A33` · accent `#00A3A3` · accent2 `#FFB703` — `outfit` + `outfit`
- **Abschnitte:** Leistungen · Für wen (privat/gewerblich) · Preise/Pakete · Einsatzgebiet · Angebot-Formular (m², Art, Häufigkeit)
- **Schema.org:** `HousekeepingService`, `MovingCompany`

## Boutique / Mode / Concept Store
- **Stil:** editorial, wie ein Magazin. Große Bilder, wenig Text.
- **A Editorial:** bg `#F5F2ED` · surface `#FFFFFF` · text `#121212` · accent `#121212` · accent2 `#B08D57` — `bodoni-moda` + `inter-tight`
- **B Jung/Streetwear:** bg `#EDEDED` · surface `#FFFFFF` · text `#0A0A0A` · accent `#FF4F00` · accent2 `#0A0A0A` — `space-grotesk` + `space-grotesk`
- **Abschnitte:** Hero/Lookbook · Neuheiten · Marken · Über den Laden · Events · Öffnungszeiten · Instagram · optional Shop (→ `recht.md`, Abschnitt Online-Shop)
- **Schema.org:** `ClothingStore`

## Blumenladen / Floristik
- **A:** bg `#FBF8F3` · surface `#F0EADF` · text `#2A2A26` · accent `#5E7B4C` · accent2 `#D98A8A` — `cormorant` + `jost`
- **Abschnitte:** Sträuße · Hochzeit/Trauer/Events · Abo · Bestellung/Lieferung · Öffnungszeiten
- **Schema.org:** `Florist`

## Fotograf / Videograf / Kreativstudio
- **A Minimal:** bg `#FFFFFF` · surface `#F3F3F3` · text `#111111` · accent `#111111` · accent2 `#8A8A8A` — `instrument-serif` + `inter`
- **Abschnitte:** Portfolio vollbreit · Leistungen/Pakete · Über mich · Ablauf · Anfrage
- **Schema.org:** `ProfessionalService`

## Immobilienmakler / Hausverwaltung
- **A Seriös:** bg `#FAFAF8` · surface `#F0EEEA` · text `#1A1F24` · accent `#1F3B4D` · accent2 `#B89B5E` — `cormorant-garamond` + `manrope`
- **Abschnitte:** Objekte · Kostenlose Bewertung (Lead-Formular!) · Verkaufen/Vermieten · Team · Referenzen · Region
- **Schema.org:** `RealEstateAgent`

## Anwalt / Steuerberater / Versicherung / Finanzberater
- **A Kanzlei:** bg `#FFFFFF` · surface `#F4F5F7` · text `#111827` · accent `#1E3A5F` · accent2 `#9C7C4A` — `libre-caslon-text` + `inter`
- **Abschnitte:** Rechts-/Tätigkeitsgebiete · Team mit Qualifikationen · Ablauf Erstberatung · Kosten-Transparenz · Kontakt
- **Achtung:** Berufsrechtliche Angaben im Impressum → `recht.md`
- **Schema.org:** `LegalService`, `AccountingService`

## Hotel / Pension / Ferienwohnung
- **A Landhaus:** bg `#F8F5EF` · surface `#EDE6D9` · text `#2B2823` · accent `#3F5B4A` · accent2 `#B98A4E` — `fraunces` + `manrope`
- **B Stadt/Design:** bg `#F4F4F2` · surface `#FFFFFF` · text `#161616` · accent `#161616` · accent2 `#C2603A` — `syne` + `dm-sans`
- **Abschnitte:** Hero · Zimmer mit Preisen ab · Ausstattung · Umgebung · Frühstück · Buchen (Direktbuchung oder Anfrage) · Bewertungen
- **Schema.org:** `Hotel`, `LodgingBusiness`

## Fahrschule
- **A:** bg `#FFFFFF` · surface `#F2F6FF` · text `#0F172A` · accent `#2563EB` · accent2 `#F59E0B` — `poppins` + `poppins`
- **Abschnitte:** Führerscheinklassen · Preise · Ablauf · Theorie-Zeiten · Team · Anmeldung
- **Schema.org:** `DrivingSchool`

## Hundesalon / Tierarzt / Tierbedarf
- **A:** bg `#FFFBF5` · surface `#FCEFD9` · text `#2B2118` · accent `#E07A2F` · accent2 `#4C8C7A` — `nunito` + `nunito`
- **Schema.org:** `PetStore`, `VeterinaryCare`

## Unbekannte Branche
1. Nächstverwandtes Preset nehmen.
2. Mit `ui-ux-pro-max` nach Produktart eine Palette und ein Schriftpaar suchen.
3. Abschnitts-Grundgerüst: Hero · Leistungen · Über uns · Referenzen/Galerie · Bewertungen · Öffnungszeiten/Kontakt.
