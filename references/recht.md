# Rechtliches für Websites in Deutschland (Checkliste)

**Keine Rechtsberatung.** Diese Liste soll verhindern, dass typische Abmahnfallen übersehen werden. Impressum und Datenschutzerklärung erstellt der Kunde am besten mit einem Generator (z. B. e-recht24.de, datenschutz-generator.de) oder lässt sie anwaltlich prüfen. Der Kunde ist für die Inhalte verantwortlich; das gehört auch so in den Vertrag (→ `verkauf.md`).

Stand des Wissens: Ende 2026. Bei Unsicherheit beim Kunden nachfragen oder den Punkt als „vom Kunden zu prüfen“ markieren, nie raten.

## Pflicht auf jeder gewerblichen Seite

### Impressum (§ 5 Digitale-Dienste-Gesetz, DDG — hat 2024 das TMG abgelöst)
Von jeder Seite mit max. 2 Klicks erreichbar, Link im Footer heißt „Impressum“.
- Name/Firma mit Rechtsform, bei Einzelunternehmern Vor- und Nachname
- Ladungsfähige Anschrift (kein Postfach)
- E-Mail **und** ein zweiter schneller Kontaktweg (Telefon)
- Handelsregister + Registernummer (wenn eingetragen)
- USt-IdNr. (wenn vorhanden; nie die Steuernummer)
- Vertretungsberechtigte (bei GmbH/UG: Geschäftsführer)
- Reglementierte Berufe (Ärzte, Zahnärzte, Physiotherapeuten, Anwälte, Steuerberater, Architekten, Handwerk mit Meisterpflicht): zuständige Kammer, gesetzliche Berufsbezeichnung + Staat der Verleihung, berufsrechtliche Regelungen mit Link; ggf. Aufsichtsbehörde
- Redaktionell Verantwortlicher (§ 18 Abs. 2 MStV), wenn es Blog/News gibt

### Datenschutzerklärung (DSGVO Art. 13)
Eigene Seite, Link im Footer neben dem Impressum. Muss zu dem passen, was die Seite **wirklich** tut. Deshalb listet die Übergabe an den Kunden genau auf, was eingebaut ist:
- Hoster (Name, Sitz), Server-Logfiles
- Kontaktformular / E-Mail / Telefon / WhatsApp-Link
- Eingebundene Dienste (Karten, Buchungstool, Videos, Analyse)
- Cookies / lokale Speicherung

## Technisch DSGVO-sauber bauen (das ist unser Job)
- **Schriften lokal hosten.** Nie `fonts.googleapis.com` einbinden. Das LG München I (Urteil vom 20.01.2022, Az. 3 O 17493/20) hat für die Weitergabe der IP an Google Schadensersatz zugesprochen; danach gab es Abmahnwellen. → `scripts/fonts.sh`.
- **Keine externen Ressourcen ohne Einwilligung:** keine CDNs für Icons/JS, kein Google Maps-iframe, kein YouTube-/Instagram-Embed, die beim Laden direkt geladen werden. Stattdessen:
  - Karte: Bild/Platzhalter mit Button „Karte laden (Google Maps)“ + Hinweis, oder einfach Link „Route planen“ (kein Embed = kein Problem).
  - Video: Vorschaubild, erst nach Klick laden, `youtube-nocookie.com`.
- **Keine Cookies/Tracker** = kein Cookie-Banner nötig. Erst wenn Analyse/Marketing (Google Analytics, Meta Pixel) eingebaut wird, braucht es eine Einwilligung vor dem Laden (§ 25 TDDDG). Empfehlung für kleine Läden: gar kein Tracking oder ein cookieloses Tool (z. B. Plausible, Umami selbst gehostet).
- **HTTPS** immer.
- **Kontaktformular:** nur nötige Pflichtfelder, Hinweis auf die Datenschutzerklärung beim Absenden, Versand über einen Dienst mit AV-Vertrag (oder `mailto:`/Telefon für den Anfang).
- **Bilder:** nur mit Rechten. Für Demos lizenzfreie Platzhalter (Unsplash/Pexels-Lizenz), lokal speichern statt hotlinken. Für die echte Seite Fotos des Kunden. Personen auf Fotos (Team) brauchen Einwilligung.
- **Bewertungen:** nur echte, mit Quelle („Google-Bewertung“). Nie erfundene Bewertungen auf eine echte Kundenseite (UWG, irreführend). In Demos klar als Beispiel kennzeichnen oder echte öffentliche Google-Bewertungen mit Namen-Kürzel zitieren, nachdem der Kunde zugestimmt hat.

## Barrierefreiheit (BFSG, seit 28.06.2025)
- Gilt v. a. für Online-Shops/Buchungen mit Vertragsschluss gegenüber Verbrauchern.
- Kleinstunternehmen (< 10 Beschäftigte **und** ≤ 2 Mio. € Umsatz/Bilanz) sind bei Dienstleistungen ausgenommen; die meisten kleinen Läden fallen darunter.
- Trotzdem immer bauen nach: Kontrast ≥ 4,5:1, Alt-Texte, Tastaturbedienung, sichtbarer Fokus, echte Überschriften-Reihenfolge, Formular-Labels, `lang="de"`. Kostet nichts extra und ist ein Verkaufsargument.

## Online-Shop / Online-Buchung mit Bezahlung (zusätzlich)
- AGB, Widerrufsbelehrung + Muster-Widerrufsformular, ab 19.06.2026 zusätzlich eine elektronische Widerrufsfunktion („Vertrag widerrufen“-Button) — beim Kunden bzw. Shop-System prüfen
- Bestellbutton „zahlungspflichtig bestellen“ (Button-Lösung, § 312j BGB)
- Preise inkl. MwSt. und Versandkosten-Hinweis (PAngV), Grundpreise bei Ware nach Gewicht/Volumen
- Liefer- und Zahlungsbedingungen, Versandkosten-Seite
- Der Link auf die EU-OS-Plattform ist seit deren Abschaltung im Juli 2025 nicht mehr nötig; alte Links entfernen
- Für echte Shops: bewährtes System (Shopify, WooCommerce mit Rechtstexte-Plugin, Shopware) oder Rechtstexte-Dienst (z. B. IT-Recht Kanzlei, Händlerbund). Nicht selbst zusammenschreiben.

## Branchenbesonderheiten
- **Ärzte/Heilberufe:** Heilmittelwerbegesetz: keine Heilversprechen, keine Vorher/Nachher-Bilder bei operativ-plastischen Eingriffen, keine Werbung mit Angst. Berufsordnung der Kammer.
- **Gastronomie:** Allergene und Zusatzstoffe: Hinweis „Infos zu Allergenen erhalten Sie bei unserem Personal“ reicht online meist; bei Online-Bestellung müssen Allergene vor dem Kauf angezeigt werden.
- **Handwerk:** Meisterbetrieb nur, wenn wahr. Handwerkskammer im Impressum.
- **Preise:** „ab“-Preise sind ok, müssen aber realistisch erreichbar sein.

## Übergabe-Checkliste an den Kunden
- [ ] Impressum ausgefüllt und vom Kunden bestätigt
- [ ] Datenschutzerklärung passt zu: Hoster, Formular, eingebundenen Diensten
- [ ] Keine externen Requests beim Laden (im Browser-Netzwerk-Tab geprüft)
- [ ] Bildrechte geklärt
- [ ] Bewertungen echt und mit Quelle
