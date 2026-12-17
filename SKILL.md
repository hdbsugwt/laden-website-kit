---
name: laden-website-kit
description: Komplettpaket, um professionelle Websites für lokale Läden und Kleinbetriebe in Deutschland zu bauen und zu verkaufen (Café, Restaurant, Imbiss, Bäckerei, Bar, Friseur, Barbershop, Kosmetik, Nagelstudio, Tattoo, Fitness, Arzt, Physio, Zahnarzt, Kfz-Werkstatt, Handwerk, Reinigung, Boutique, Blumenladen, Fotograf, Makler, Kanzlei, Hotel, Fahrschule, Tierbedarf). Branchen-Presets mit Farben und Schriften, Grundvorlage, DSGVO-konforme lokale Schriften, Impressum/Datenschutz-Checkliste, fertige Prompts und Verkaufs-Kit mit Preisen und Gesprächsleitfaden. Verwenden bei Demo-Seite, Kundenseite, Website für einen Laden/Betrieb, Redesign einer Firmenseite, Akquise, Angebot oder Preise für Webdesign.
---

# Laden-Website-Kit

Ziel: In kurzer Zeit eine Website, die ein Ladeninhaber sieht und sofort haben will. Hochwertig, schnell, handytauglich, rechtlich sauber gebaut. Nicht nach Baukasten oder KI aussehend.

## Dateien
- `references/branchen.md`: Presets je Branche (Farben, Schriften, Abschnitte, CTA, Schema.org-Typ). **Immer zuerst lesen.**
- `references/recht.md`: Impressum, Datenschutz, DSGVO-Technik, BFSG, Shop-Pflichten, Branchenbesonderheiten.
- `references/verkauf.md`: Demo-Methode, Gesprächsleitfaden, Einwände, Pakete und Preise, Betrieb, eigene Absicherung.
- `references/prompts.md`: Prompts für den Nutzer. Zeigen, wenn er fragt, wie er dich am besten nutzt.
- `assets/template.html`: Grundvorlage (One-Pager, alle Platzhalter `{{…}}`). `assets/legal.html`: Vorlage für Impressum/Datenschutz.
- `scripts/fonts.sh <ordner> <slug> <slug>`: lädt Schriften von Fontsource (npm) und erzeugt `fonts/fonts.css`. Niemals Google-Fonts-CDN.
- `scripts/vorlesen.sh "Text" datei.mp3 [stimme] [stimmung]`: Sprechertext als MP3 + Untertitel (.srt) mit edge-tts, z. B. für Werbevideos, Social-Media-Clips oder Story-Videos. `--stimmen` zeigt deutsche Stimmen (Standard de-DE-KatjaNeural, männlich de-DE-ConradNeural/KillianNeural). Stimmungen (`--stimmungen`): normal, erzaehler, verfolgung, wuetend, panik, fluestern, unheimlich, cool, funk. Feintuning mit `RATE=+10%`, `PITCH=-5Hz`, `VOLUME=+20%`.

## Ablauf

### 1. Infos (kurz halten)
- **Demo** (Akquise): Name, Branche, Ort reichen. Alles Fehlende plausibel ergänzen, nichts Falsches als Tatsache behaupten: Preise als „Beispiel“, Bewertungen als Beispiel kennzeichnen, oben das Demo-Band und `noindex` lassen.
- **Echte Kundenseite**: fehlende Pflichtinfos mit dem Skill `grilling` abfragen (Texte, Preise, Zeiten, Impressum-Daten, Fotos, Logo, Domain, Hoster, Buchungs-/Bestellweg). Nichts erfinden.

### 2. Design festlegen
1. Preset aus `branchen.md` wählen (Variante passend zum Laden: Lage, Publikum, Preisniveau, vorhandenes Logo).
2. Mindestens ein eigenes Merkmal je Kunde: Akzentfarbe aus dem Logo, besonderes Layout im Hero, eigene Icon-/Bildsprache.
3. Bei Bedarf Feinschliff mit `ui-ux-pro-max` (Paletten, Schriftpaare) und den Regeln aus `taste-skill` (design-taste-frontend). Die Stil-Skills `web-prototype-taste-editorial|soft|brutalist` liefern fertige Stilrichtungen.

### 3. Bauen
- Ordner pro Kunde: `sites/<kunde-slug>/` mit `index.html`, `impressum.html`, `datenschutz.html`, `fonts/`, `img/`.
- `assets/template.html` kopieren, Preset-Variablen in `:root` setzen, alle `{{…}}` ersetzen, Abschnitte nach Branche umbauen (Speisekarte vs. Leistungs-Karten vs. Portfolio). Nicht benötigte Abschnitte löschen statt leer lassen.
- Schriften: `bash <skill-pfad>/scripts/fonts.sh sites/<kunde-slug> <heading-slug> <body-slug>`, dann `--font-head`/`--font-body` auf die Familiennamen aus `fonts.css` setzen.
- Bilder: echte Kundenfotos bevorzugen. Für Demos lizenzfreie Fotos (Unsplash/Pexels) **lokal in `img/` speichern**, nicht hotlinken; ist kein Download möglich, ruhige Platzhalter in Preset-Farben (CSS-Verlauf/SVG mit Motivbeschreibung), nie kaputte Bilder. `alt`-Texte auf Deutsch.
- Texte: konkret, kurz, persönlich, in der Sprache des Ladens. Keine Floskeln („Herzlich willkommen auf unserer Website“, „Qualität steht bei uns an erster Stelle“). Headline sagt, was es gibt und warum hier.
- Für mehr als einen One-Pager: gleiche Struktur als mehrere HTML-Seiten; für Shops ein Shop-System empfehlen (`recht.md`).

### 4. Pflicht-Qualitätscheck (vor dem Zeigen)
- [ ] Screenshot Handy (390 px) und Desktop (1440 px) mit Playwright (Skill `webapp-testing`) und selbst ansehen
- [ ] Keine Requests an fremde Domains beim Laden (Netzwerk-Log prüfen)
- [ ] Kontrast ≥ 4.5:1, Fokus sichtbar, Überschriften-Reihenfolge, Alt-Texte (`web-design-guidelines`)
- [ ] Anruf-Button und Route funktionieren auf dem Handy, Öffnungszeiten-Badge stimmt
- [ ] Impressum/Datenschutz verlinkt; bei Demos als Entwurf markiert
- [ ] Nichts wirkt generisch: wenn doch, nachschärfen (Typo-Kontrast, Weißraum, ein starkes Bild statt vieler schwacher)

### 5. Übergeben
- Demo: als privates Artifact veröffentlichen und den Link geben (zum Zeigen auf dem Handy), plus 2–3 Sätze, die der Nutzer dem Inhaber sagen kann (`verkauf.md`).
- Kundenseite: Ordner als ZIP, Hosting-Anleitung für den gewählten Hoster, Übergabe-Checkliste aus `recht.md`, `noindex` und Demo-Band entfernen.

## Grenzen
- Keine Rechtstexte als „rechtssicher“ ausgeben. Impressum nur mit echten Daten des Kunden; Datenschutzerklärung über Generator/Anwalt des Kunden.
- Keine erfundenen Bewertungen, Auszeichnungen oder Qualifikationen auf echten Seiten.
- Keine fremden Marken/Logos ohne Erlaubnis; die Demo trägt den Namen des Ladens nur zum Vorzeigen und wird nicht öffentlich indexiert.
