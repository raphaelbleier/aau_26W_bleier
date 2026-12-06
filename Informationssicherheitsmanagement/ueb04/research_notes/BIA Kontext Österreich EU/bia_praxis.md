# BIA-Praxis Krankenhaus: Neurochirurgie/OP, Patientenadministration/Abrechnung, EU/US-Kontext (Stand 2026-12-06)

Legende: **[V]** = Primärquelle selbst gelesen (curl/RIS, 2026-12-06). **[S]** = nur über Suchergebnis/Sekundärquelle (Blog, Kanzlei, Presse), nicht im Volltext geprüft. Alles ohne URL steht unter Gaps.

## 1. Rechtsrahmen Österreich/EU: NISG 2026 (neu, in Kraft)

### Takeaway
NISG 2026 (NIS2-Umsetzung) ist seit 01.10.2026 in Kraft und ersetzt NISG 2018. Das Gesundheitswesen ist ein NIS2-Sektor. Backup-Management, Wiederherstellung, Krisenmanagement und Lieferkettensicherheit sind gesetzlich genannte Mindestmaßnahmen. Genau das ist der "internationale/regulatorische Kontext" für eine österreichische Klinik. Ob die fiktive Klinik (KMU) erfasst ist, hängt an Größe und Einstufung (§§ 24–26), siehe Gaps.

### Cited Findings
- NISG 2026 = BGBl. I Nr. 94/2025, kundgemacht 23.12.2025. Inkrafttreten §§ 2–45, 47–50 und Anlagen 1/2 "nach Ablauf von neun Monaten ... mit dem nächstfolgenden Monatsersten" = 01.10.2026. NISG 2018, NISV und QuaSteV treten gleichzeitig außer Kraft. [V] — [RIS BGBl. I 94/2025, § 51](https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_94/BGBLA_2025_I_94.html)
- Sektorliste des Gesetzes nennt als Ziffer 5 "Gesundheitswesen" (neben Energie, Verkehr, Bank, usw.). [V] — dieselbe Quelle
- § 32 Abs. 4 lit. c: Mindestinhalt der Risikomanagementmaßnahmen u. a. "Aufrechterhaltung des Betriebs, wie Backup-Management und Wiederherstellung nach einem Notfall, und Krisenmanagement"; lit. d "Sicherheit der Lieferkette" inkl. unmittelbarer Anbieter/Diensteanbieter. [V] — dieselbe Quelle
- § 34 Abs. 2: Frühwarnung unverzüglich, spätestens 24 h nach Kenntnis eines erheblichen Vorfalls; Vorfallsmeldung spätestens 72 h. (Abschlussbericht-Frist wurde nicht ausgelesen, EU-Richtlinie sieht 1 Monat vor.) [V] — dieselbe Quelle
- Strafen: wesentliche Einrichtung bis 10 000 000 EUR oder 2 % weltweiter Jahresumsatz (höherer Betrag); wichtige Einrichtung bis 7 000 000 EUR oder 1,4 %. [V] — dieselbe Quelle
- Das Gesetz ändert auch das GTelG (neuer § 8a "Cybersicherheit und -resilienz im Gesundheitswesen", Bundesminister als Verantwortlicher). [V] — dieselbe Quelle
- Registrierungsfrist: drei Monate ab Inkrafttreten (= bis 01.01.2027 laut WKO; andere Blogs sagen 31.12.2026). [S] — [WKO Gesundheitsbetriebe NISG 2026](https://www.wko.at/tourismus-freizeitwirtschaft/gesundheitsbetriebe/nisg-2026); [WKO NIS2-Übersicht](https://www.wko.at/it-sicherheit/nis2-uebersicht)
- WKO: Krankenanstalten, Sonderkrankenanstalten, Kuranstalten und selbständige Ambulatorien iSd KaKuG fallen in den Sektor; "wesentlich" = große Unternehmen in Sektoren hoher Kritikalität; Selbsteinschätzung der Betroffenheit ist Pflicht der Einrichtung. [S] — [WKO Gesundheitsbetriebe NISG 2026](https://www.wko.at/tourismus-freizeitwirtschaft/gesundheitsbetriebe/nisg-2026)

### Inferences
- Privatklinik als GmbH/KMU (vermutlich < 250 MA, < 50 Mio. EUR Umsatz) wäre nach Größenregel eher "wichtige" Einrichtung oder gar nicht erfasst, außer größenunabhängige Einstufung (§ 26) greift. Für die BIA reicht: "NIS2-Maßstab als Good Practice und ggf. Pflicht; Meldekette 24 h/72 h in die Szenarien Ausfall/Integritätsangriff einbauen".
- RTO-Stufen 4 h/24 h/72 h/1 Woche passen zu den 24h/72h-Meldefristen: nach 24 h ist Frühwarnung fällig, unabhängig von RTO.

### Gaps
- Genauer Wortlaut Anlage 1 Gesundheitswesen und Schwellen § 24/25/26 nicht ausgelesen (Text liegt im selben RIS-Dokument; Parsing abgebrochen). Widerspruch bei Quellen: WKO-FAQ "keine Einstufung durch Behörde", gesetzefinden.at verweist auf § 26 Abs. 1. Vor Zitat im Text prüfen.
- Behördenzuständigkeit (BMI/Cybersicherheitsbehörde) nur aus Sekundärquellen.

## 2. Abhängige IT-Systeme eines neurochirurgischen OP; Ausfalltoleranz, RTO/RPO-Literatur

### Takeaway
Es gibt keinen amtlichen, allgemeingültigen RTO/RPO-Wert für KIS/PACS/Neuronavigation. Branchenstandards (SAFER, B3S) verlangen Notfall-/Kontinuitätsplanung und Papierfallback, aber legen Zahlen nicht fest. RTO/RPO muss die Klinik selbst aus der BIA ableiten (das ist die Aufgabe).

### Cited Findings
- SAFER Guides (ONC/HHS, "Contingency Planning" Guide) adressieren geplante und ungeplante Zeiträume ohne EHR-Zugriff; aktuelles Set 2025 = 8 Guides in 3 Gruppen. [S] — [Healthit.gov SAFER](https://www.healthit.gov/safer/); [Contingency Planning PDF](https://healthit.gov/sites/default/files/safer/guides/safer_contingency_planning.pdf) (PDF per curl nicht abrufbar, lieferte 404-HTML; Inhalt nicht selbst gelesen)
- ASPR TRACIE (HHS) sammelt Ressourcen zu EHR-Downtime-Verfahren; empfiehlt Downtime-Plan, Übungen, Schulung, Kommunikations-Triage; verweist auf AMA-Leitfaden. [S] — [ASPR TRACIE Collection](https://asprtracie.hhs.gov/technical-resources/66/electronic-health-records-and-downtime-procedures/); [ASPR TRACIE Survey of Recommended Practices](https://asprtracie.hhs.gov/technical-resources/resource/12100/contingency-planning-for-electronic-health-record-based-care-continuity-a-survey-of-recommended-practices)
- DKG B3S (Branchenspezifischer Sicherheitsstandard Krankenhäuser, Deutschland): aktuelle Fassung V1.3.1 (Stand 2026-01-14), BSI-Eignungsfeststellung nach § 8a Abs. 2 BSIG für 3 Jahre am 03.11.2025; empfiehlt Business-Continuity-Management; keine konkreten RTO/RPO-Zahlen gefunden. [S] — [DKG B3S V1.3.1](https://www.dkgev.de/fileadmin/Mediapool/2_Themen/2.1_Digitalisierung_Daten/2.1.4._IT-Sicherheit_und_technischer_Datenschutz/2.1.4.1._IT-Sicherheit_im_Krankenhaus/B3S_V1.3.1_Reinfassung._2026-01-14.pdf) (PDF nicht selbst gelesen)
- Ransomware-Downtime Gesundheitswesen (USA, 2018–2024): Ø ~17 Tage, kürzester Jahresschnitt 4 Tage (2018), längster 27 Tage (2022); Ø ~1,9 Mio. USD/Tag Downtime-Kosten; Schätzungen aus Presse/Berichten, nicht peer-reviewed. [S] — [Comparitech](https://www.comparitech.com/studies/ransomware-studies/ransomware-attacks-hospitals-data/)
- Kärnten-Bezug (reale Referenz, Land Kärnten, nicht Spital): BlackCat-Angriff 2022; Einstieg lt. Forensik 21.04.2022, Erkennung 24.05.2022; Lösegeld 5 Mio. USD gefordert und nicht bezahlt; 5,75 Mio. EUR für Sofort-/Wiederherstellungsmaßnahmen bereitgestellt; RH-Bericht 2024: Ende 2023 noch keine 2FA auf allen Arbeitsplätzen. [S] — [Rechnungshof Presseinformation](https://www.rechnungshof.gv.at/rh/home/home_1/fragen-medien/Presseinformation_IT-Sicherheit_Kaernten.pdf); [Der Standard Forensikbericht](https://www.derstandard.at/story/2000137283403/hackerangriff-in-kaernten-forensikbericht-liegt-vor); [Futurezone](https://futurezone.at/digital-life/cyberangriff-kaernten-blackcat-ransomware-hacker/402022743)

### Inferences
- Systemliste für Abteilung 1 (aus Domänenwissen, nicht aus Quellen belegt): KIS/HIS, PACS/RIS, OP-Planung, Anästhesie-Doku, Neuronavigation, intraoperative Bildgebung (MRT/CT), Neuromonitoring (IONM), LIS/Blutdepot, Medizintechnik-Netz. Kritischer Unterschied zu Büro-IT: laufende OP kann nicht abgebrochen werden; Geräte mit Eigenständigkeit (Navigation, IONM) laufen meist lokal weiter, abhängig sind Bilddaten (PACS), Patientendaten (KIS), Blutprodukte (LIS). Plausible BIA-Staffelung: RTO OP-kritische Systeme ≤ 4 h (Notbetrieb Papier + lokale Bilddatenträger sofort); KIS ≤ 24 h; Abrechnung 72 h–1 Woche tolerierbar. RPO für Behandlungsdaten nahe 0 bis wenige Stunden (Medikation/OP-Protokoll), Abrechnungsdaten bis 24 h. Als Annahme kennzeichnen.
- Zahlen aus US-Ransomware-Studien als Größenordnung für "1 Woche+" Szenario nutzbar, mit Quellen-Vorbehalt.

### Gaps
- Keine zitierfähige Quelle mit RTO/RPO-Werten für neurochirurgische Systeme gefunden. Kein belastbarer Beleg für Backup-Regel 3-2-1-1-0 mit URL gesammelt (Veeam-Herstellerkonzept; BSI-Baustein CON.3/DER.4 nicht geöffnet).
- SAFER-PDF und B3S-PDF Volltext nicht geprüft.

## 3. Patientenadministration/Abrechnung Österreich: LKF, PRIKRAF, Aufbewahrung

### Takeaway
Privatkrankenanstalten mit PRIKRAF-Status werden über einen öffentlich gespeisten Fonds nach LKF-Punkten vergütet (nicht über direkte Kassenabrechnung); Zusatzversicherer-Direktverrechnung ist ein zweiter Zahlungsstrom, dazu keine Primärquelle gefunden. Aufbewahrung Buchhaltung: 7 Jahre (BAO).

### Cited Findings
- BAO § 132 Abs. 1: Bücher, Aufzeichnungen und Belege sieben Jahre aufzubewahren, darüber hinaus solange für anhängige Abgabenverfahren von Bedeutung; Frist ab Schluss des Kalenderjahres. Abs. 2: Aufbewahrung auf Datenträgern zulässig, wenn vollständige, geordnete, inhaltsgleiche Wiedergabe jederzeit gewährleistet. Konsolidierte Fassung vom 06.12.2026. [V] — [RIS BAO](https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer=10003940&Paragraf=132)
- PRIKRAF-G (BGBl. I 165/2004): Fonds für bettenführende Privatkrankenanstalten; Akontierung nach LKF-Punkten × von Fondskommission festgesetztem Wert; endgültige Verteilung nachträglich (§ 3). [S] — [Sozialministerium PRIKRAF](https://www.sozialministerium.gv.at/Themen/Gesundheit/Gesundheitssystem/Gesundheitssystem-und-Qualitaetssicherung/Institutionen/Der-Privatkrankenanstalten-Finanzierungsfonds-(PRIKRAF).html); [PRIKRAF-G RIS](https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2004_I_165/BGBLA_2004_I_165.html)
- Rechnungshofbericht Bund 2022/19: PRIKRAF-Dotierung ab 2019 +14,70 Mio. EUR; 2020 rd. 150 Mio. EUR; Erlöse/Aufwand 2016 rd. 117 Mio. EUR auf 2020 rd. 151 Mio. EUR; Pauschalbeiträge der Krankenversicherungsträger rd. 150 Mio. EUR (2020). [V] (Volltext per pdftotext gelesen, Zeilen 367–573) — [RH Bund 2022/19 PRIKRAF](https://www.rechnungshof.gv.at/rh/home/home/Bund_2022_19_PRIKRAF.pdf)
- RH: Spanne der Leistungsvergütungen pro PRIKRAF-Anstalt von 16,77 Mio. EUR bis rd. 3.100 EUR; 36 % der Vergütungen entfielen auf fünf Anstalten (Konzentration). [V] — dieselbe Quelle
- Debatte: WKÖ betont, PRIKRAF sei nicht steuerfinanziert. [S] — [WKO PRIKRAF](https://www.wko.at/oe/oesterreich/prikraf-sichert-gesundheitsversorgung)

### Inferences
- Cash-Flow-Argument für BIA: Akontierung + nachträgliche Endabrechnung heißt, Abrechnungsausfall von Tagen bis 1 Woche verschiebt Liquidität, gefährdet sie aber bei KMU-Klinik erst bei längeren Ausfällen (> 4 Wochen) oder Datenverlust (LKF-Dokumentation nicht rekonstruierbar = Erlösverlust). Einordnung der Dauer ist Annahme.
- Datenintegrität der LKF-Diagnose-/Leistungscodes ist erlösrelevant: Manipulation (Szenario Integrität) = falsche Punkte, Rückforderung, Compliance-Risiko.

### Gaps
- Zusatzversicherer (Uniqa, Merkur, Wiener Städtische) Direktverrechnung, Zahlungsfristen, Garantien: keine Primärquelle gefunden. Nur als Annahme verwenden.
- LKF-Dokumentationspflicht (Diagnosen-/Leistungsdokumentation) und Aufbewahrung Krankengeschichte (KAKuG/Landes-KAG; Ärztegesetz § 51: 10 Jahre) nicht mit URL belegt; vor Zitat prüfen.
- Aufnahme-/Patientenstammdaten-Systeme nicht recherchiert.

## 4. Sensible Daten: Gesundheitsdaten, Prominente

### Takeaway
Gesundheitsdaten sind besondere Kategorie (Art. 9 DSGVO); Vertraulichkeitsbruch ist in der Klinik schwerer als Ausfall bei Patienten mit hohem Profil. Kein Quellenmaterial über Prominentenakten gesammelt.

### Cited Findings
- NISG § 34-Meldung und Geldbußen-Information: Wird wegen eines Cybersicherheitsvorfalls mit Datenschutzverletzung (Art. 4 Z 12 DSGVO) ein Bußgeld nach Art. 58 Abs. 2 lit. i DSGVO verhängt, ist die Cybersicherheitsbehörde zu informieren. [V] — [RIS BGBl. I 94/2025](https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_94/BGBLA_2025_I_94.html)
- Kärnten-Leak: Daten im Netz veröffentlicht (5,6 GB sichtbar, ca. 250 GB geschätzt) als Beispiel für Double-Extortion. [S] — [Der Standard](https://www.derstandard.at/story/2000136284267/kaernten-hack-erbeutete-private-daten-im-netz-veroeffentlicht)

### Gaps
- Art. 9, 32, 33, 34, 83 DSGVO und § 1 DSG nicht in dieser Sitzung abgerufen; bekannt aus Allgemeinwissen, aber ohne Link: vor Verwendung auf eur-lex.europa.eu/eli/reg/2016/679 verifizieren (Art. 33: 72 h Meldung an DSB; Art. 83 Abs. 5: bis 20 Mio. EUR/4 %).
- Keine Quelle zu Prominenten-/VIP-Patienten, Reputationsschäden-Zahlen, Zugriffsprotokollierung.

## 5. Cloud/Dienstleister-Abhängigkeit und internationaler Kontext (EU–US)

### Takeaway
EU-US Data Privacy Framework (DPF) gilt weiter; Klage Latombe (T-553/23) wurde am 03.09.2025 abgewiesen, Berufung C-703/25 P beim EuGH anhängig, kein Urteil bis mindestens Oktober 2026 laut Sekundärquellen. CLOUD Act bleibt strukturelles Risiko für US-Anbieter. NISG 2026 verlangt Lieferkettensicherheit (§ 32 Abs. 4 lit. d).

### Cited Findings
- General Court wies Latombe-Klage gegen DPF-Angemessenheitsbeschluss am 03.09.2025 ab (T-553/23); Berufung vom 31.10.2025 als C-703/25 P, nur Rechtsfragen, kein Urteil/Termin gefunden; Prognosen 2027 oder später. [S] — [EDPL Aufsatz](https://edpl.lexxion.eu/article/EDPL/2026/1/15); [BTLJ Feb 2026](https://btlj.org/2026/02/third-times-the-charm-the-fate-of-the-eu-u-s-data-privacy-framework/); [europeanmartech Status 2026](https://europeanmartech.eu/blog/eu-us-data-privacy-framework-2026-status); [BCLP](https://www.bclplaw.com/en-US/events-insights-news/the-eu-us-data-privacy-framework-survives-an-annulment-challenge.html)
- Kontroverse FTC-Unabhängigkeit als neuer Angriffspunkt (noyb), Status unklar. [S] — [secureprivacy.ai](https://secureprivacy.ai/blog/is-the-eu-us-data-privacy-framework-at-risk-the-ftc-ruling-explained-2026) (Blog, geringe Verlässlichkeit)
- EDPB/EDPS 2019: Anordnung einer US-Behörde allein ist keine Rechtsgrundlage für Übermittlung; Art. 48 DSGVO verlangt internationales Abkommen (MLAT); Art.-49-Ausnahmen i. d. R. nicht tragfähig. [S] — [EDPB/EDPS CLOUD-Act-Annex](https://edps.europa.eu/sites/edp/files/publication/19-07-10_edpb_edps_cloudact_annex_en.pdf); [CMS](https://cms.law/en/deu/legal-updates/edpb-rules-on-the-cloud-act-restrictive-position-on-the-legitimacy-of-data-transfers-to-us-investigating-authorities)
- EDPB Guidelines 02/2024 zu Art. 48; US-Regierung forderte im Jan 2025 Änderungen. [S] — [US-Kommentar](https://edpb.europa.eu/sites/default/files/webform/public_consultation_reply/2025.01.27-usg-comments-on-edpb-guidance-on-gdpr-art-48.pdf)
- NISG § 32 Abs. 4 lit. d: Lieferkettensicherheit inkl. Dienstleister-Schwachstellen. [V] — [RIS](https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_94/BGBLA_2025_I_94.html)

### Inferences
- Für Abteilung 2 (Abrechnung): Abhängigkeit von externem IT-Dienstleister/SaaS (Abrechnungsportal, Cloud-Backup) = Single Point of Failure und Drittlandrisiko; Szenario "Dienstleister/US-Cloud nicht verfügbar oder rechtlich gesperrt (DPF fällt)" als eigenes Sub-Szenario, Ausfall wäre rechtlich bedingt, nicht technisch. Gegenmaßnahme: EU-Hosting, SCC + TIA als Rückfall, Exit-Plan.

### Gaps
- DPF-Status vom EuGH selbst (curia.europa.eu) nicht abrufbar (Seite leer); nur Sekundärquellen. Vor Abgabe auf curia/eur-lex C-703/25 P prüfen.
- e-Evidence-Verordnung Anwendungsbeginn 18.08.2026: nur eine Sekundärquelle, nicht bestätigt.
- Kein bestätigtes US-EU CLOUD-Act-Abkommen gefunden. Nichts zu EHDS (Europäischer Gesundheitsdatenraum) recherchiert.
- Keine österreichische Quelle zu Cloud-Nutzung in Krankenanstalten.

## Nicht erreichbar / nicht gemacht
- healthit.gov SAFER-PDF (404-HTML), curia.europa.eu (leere Antwort), B3S-PDF und Comparitech nicht im Volltext.
- Nicht recherchiert wegen Rechercheumfang (~17 Tool-Aufrufe): BSI-Grundschutz-Bausteine, HIMSS-Empfehlungen, 3-2-1-1-0 Primärquelle, Austrian Health Telematics (GTelG § 8a Text), ELGA, Patientenakten-Aufbewahrungsfristen.
- Anmerkung: Das konsolidierte NISG 2026 liegt im RIS (BGBl. I 94/2025); Anlage 1 und §§ 24–26 für die Einstufung im Text als nächster Schritt direkt dort nachlesen.
