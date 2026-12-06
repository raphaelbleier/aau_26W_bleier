# EU- und internationaler Regulierungs-/Standardkontext für eine Klinik-BIA (Stand 2026-12-06)

Legende: **[V]** = Primärtext in dieser Session gelesen (EUR-Lex/RIS/ENISA-PDF, abgerufen 2026-12-06). **[S]** = nur Suchsnippet/Sekundärquelle. **[U]** = aus Modellwissen, NICHT in dieser Session verifiziert – vor Abgabe prüfen.

## 1. NIS2 (RL (EU) 2022/2555) und österreichische Umsetzung

### Takeaway
NIS2 gilt seit 18.10.2024 als Mindestharmonisierung; Österreich hat sie mit dem NISG 2026 (BGBl. I Nr. 94/2025) umgesetzt, in Kraft seit **1.10.2026**. Gesundheitsdienstleister sind Sektor "hohe Kritikalität" (Anhang I). Art. 21(2)(c) nennt Backup-Management/Disaster Recovery/Krisenmanagement ausdrücklich – direkter Aufhänger für BIA/RTO/RPO.

### Cited Findings
- Umsetzungsfrist 17.10.2024, Anwendung ab 18.10.2024 (Art. 41(1)). [V] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- Anhang I, Sektor Gesundheit: "Healthcare providers as defined in Art. 3(g) of Directive 2011/24/EU", EU-Referenzlabore, Hersteller pharmazeutischer Grundstoffe/Medizinprodukte (kritisch). [V] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- Art. 3(1)(a): Einrichtungen nach Anhang I, die die Mittelgrenze der Empfehlung 2003/361/EG überschreiten = "wesentlich"; mittlere Unternehmen in Anhang I = in der Regel "wichtig". [V für (a), Rest aus Systematik Art. 3] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- **Art. 20(1)**: Leitungsorgane müssen die Risikomanagementmaßnahmen nach Art. 21 *genehmigen*, deren Umsetzung *überwachen* und können für Verstöße *haftbar gemacht* werden. **Art. 20(2)**: Pflicht zu Schulungen der Leitungsorgane. [V] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- **Art. 21(1)**: geeignete, verhältnismäßige technische/operative/organisatorische Maßnahmen; Verhältnismäßigkeit nach Größe, Eintrittswahrscheinlichkeit, Schwere inkl. gesellschaftlicher/wirtschaftlicher Auswirkung. **Art. 21(2)**: All-Hazards-Ansatz, Mindestmaßnahmen u. a. (a) Risikoanalyse-Policies, (b) Incident Handling, **(c) Business Continuity, z. B. Backup-Management und Disaster Recovery, und Krisenmanagement**, (d) Lieferkettensicherheit, (f) Wirksamkeitsbewertung, (h) Kryptografie, (i) Zugriffskontrolle/Asset Management, (j) MFA. [V] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- **Art. 23**: Meldung "erheblicher Vorfälle" (3): schwere Betriebsstörung oder finanzieller Verlust, oder erheblicher materieller/immaterieller Schaden bei Dritten. Fristen (4): **Frühwarnung ≤24 h**, **Meldung ≤72 h**, danach Zwischenbericht auf Anfrage, **Abschlussbericht ≤1 Monat** nach Meldung. [V für 24 h/72 h; Monatsfrist [U]] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- **Art. 34 Bußgelder**: wesentliche Einrichtungen bei Verstoß gegen Art. 21/23 bis mind. **€10 Mio. oder 2 % des weltweiten Jahresumsatzes** (höherer Wert); wichtige Einrichtungen bis mind. **€7 Mio. oder 1,4 %**. [V] — [EUR-Lex NIS2](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2555)
- **Österreich**: NISG 2026, BGBl. I Nr. 94/2025, Inkrafttreten **01.10.2026** (RIS-Kopfdaten). [V] — [RIS NISG 2026 (konsolidiert)](https://ris.bka.gv.at/Dokumente/Bundesnormen/NOR40277627/NOR40277627.pdf)
- NISG-2026-Inhaltsverzeichnis: § 31 Governance, § 32 Risikomanagementmaßnahmen, § 33 Nachweis der Wirksamkeit, § 34 Berichtspflichten, § 35 erheblicher Vorfall, § 44 Geldstrafen (Bedingungen), § 45 Verwaltungsstrafbestimmungen. [V, nur TOC gelesen] — [RIS](https://ris.bka.gv.at/Dokumente/Bundesnormen/NOR40277627/NOR40277627.pdf)
- Beschluss Nationalrat 12.12.2025, Kundmachung 23.12.2025; Registrierung bis ca. 31.12.2026/1.1.2027 (Quellen uneinheitlich). [S] — [KPMG AT](https://kpmg.com/at/de/insights/2025/12/nisg-2026.html), [WKO Gesundheitsbetriebe](https://www.wko.at/tourismus-freizeitwirtschaft/gesundheitsbetriebe/nisg-2026)
- WKO listet Krankenanstalten, Sonderkrankenanstalten, Kuranstalten und selbständige Ambulatorien iSd KAKuG als erfasst; Langzeitpflege ausgenommen. [S] — [WKO](https://www.wko.at/tourismus-freizeitwirtschaft/gesundheitsbetriebe/nisg-2026)

### Inferences
- Privatklinik Annabichl (KMU, Neurochirurgie): als Krankenanstalt im Gesundheitssektor vermutlich NIS-pflichtig; Einstufung "wichtig" (mittleres Unternehmen, 50–249 MA / ≤€50 Mio. Umsatz) wahrscheinlicher als "wesentlich" → Rahmen €7 Mio./1,4 % statt 10 Mio./2 %. Größenklasse ist fiktiv, in der Arbeit als Annahme kennzeichnen.
- BIA-Ergebnisse (RTO/RPO) sind Nachweis für Art. 21(2)(c); Szenario "Integritätsangriff/Ransomware" löst Art. 23 (24 h/72 h) und parallel DSGVO Art. 33 (72 h) aus.
- Art. 20 → Geschäftsführung der GmbH muss BIA-Ergebnis/Maßnahmen freigeben (Governance-Kategorie in der Auswirkungsmatrix, persönliche Haftung).

### Gaps
- Österreichische Höchststrafen (§ 45 NISG 2026) nicht verifiziert: Der RIS-Abruf lieferte nur Kopfdaten/TOC. Schließen: RIS-Volltext § 45 lesen.
- Ob/wie Privatkrankenanstalten (nicht öffentlich finanziert) konkret in Anlage 1 NISG 2026 erfasst sind: nur Sekundärquelle (WKO). Schließen: Anlage 1 im RIS-Text.
- Registrierungsfrist (31.12.2026 vs. 1.1.2027) – Quellen widersprüchlich; genau prüfen.

---

## 2. DSGVO (VO (EU) 2016/679)

### Takeaway
Gesundheitsdaten = besondere Kategorie (Art. 9); Art. 32 verlangt ausdrücklich Vertraulichkeit, Integrität, Verfügbarkeit, Belastbarkeit und Wiederherstellbarkeit – exakt die BIA-Szenarien. Meldung an DSB binnen 72 h (Art. 33), Betroffenenbenachrichtigung bei hohem Risiko (Art. 34).

### Cited Findings
- **Art. 32(1)(b)** "ability to ensure ongoing confidentiality, integrity, availability and resilience"; **(c)** "ability to restore the availability and access to personal data in a timely manner"; **(d)** regelmäßige Wirksamkeitsprüfung. [V] — [EUR-Lex DSGVO](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679)
- **Art. 33(1)**: Meldung an Aufsichtsbehörde unverzüglich, möglichst ≤72 h nach Kenntnis; Verzögerung ist zu begründen. Auftragsverarbeiter melden unverzüglich an Verantwortlichen (33(2)). [V] — [EUR-Lex DSGVO](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679)
- **Art. 34(1)**: Benachrichtigung der Betroffenen bei voraussichtlich hohem Risiko, unverzüglich. [V] — [EUR-Lex DSGVO](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679)
- **Art. 83(5)**: bis €20 Mio. oder 4 % des weltweiten Jahresumsatzes (Verstöße gegen Art. 5, 6, 7, 9, Betroffenenrechte u. a.); Art. 83(4) (u. a. Art. 32, 33, 34) bis €10 Mio./2 %. [V für 83(5); Zuordnung Art. 32–34 zu 83(4) [U]] — [EUR-Lex DSGVO](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679)
- Art. 9 (besondere Datenkategorien, Gesundheitsdaten): in Art. 83(5)(a) referenziert. [V] — [EUR-Lex DSGVO](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679)

### Inferences
- Szenario "Vertraulichkeitsbruch": Art. 33 + ggf. 34 + Art. 83; Szenario "Datenverlust/Backup-Fehler": Art. 32(1)(c) (Wiederherstellbarkeit) und Verlust von Behandlungsdokumentation (zusätzlich ÄrzteG-Dokumentationspflicht, national – anderes Notizfile).

### Gaps
- **Bekannte EU-Gesundheitsdaten-Bußgelder nicht recherchiert/verifiziert** (nur Modellwissen, [U]: u. a. Centro Hospitalar Barreiro Montijo/PT €400.000 (2018), Krankenhaus Rotterdam/ NL Haga €460.000 (2019), Krankenhaus Bayern/DE-Fälle; AT-Bezug: Verfahren DSB gg. Krankenanstalten). Schließen: enforcementtracker.com (CMS) nach Branche "Health Care" filtern; Beträge/Datum notieren.

---

## 3. CER-Richtlinie (RL (EU) 2022/2557)

### Takeaway
Gesundheit ist CER-Sektor; Mitgliedstaaten mussten kritische Einrichtungen bis **17.7.2026** identifizieren. Für eine private Spezialklinik mit KMU-Größe ist Einstufung als "kritische Einrichtung" unwahrscheinlich.

### Cited Findings
- Art. 6(1): Identifizierung kritischer Einrichtungen **bis 17.7.2026**; Kriterien (2): wesentliche Dienste, Betrieb im Hoheitsgebiet, Vorfall hätte erhebliche Störwirkung. [V] — [EUR-Lex CER](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2557)
- Anhang, Sektor Gesundheit: Gesundheitsdienstleister iSd Art. 3(g) RL 2011/24/EU, EU-Referenzlabore, Pharma-/Medizinproduktehersteller (kritisch). [V] — [EUR-Lex CER](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2557)
- Umsetzung der Richtlinie ab 18.10.2024. [V] — [EUR-Lex CER](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022L2557)

### Inferences
- Kurzer Absatz genügt: CER = physische Resilienz (Strom, Wasser, Gebäude) → relevant für Szenario "Totalausfall" nur als Randnotiz; kritische Einrichtungen unterliegen automatisch NIS2 (Art. 3 NIS2 [U]).

### Gaps
- Österreichische CER-Umsetzung (RKEG o. ä.) Status nicht geprüft.

---

## 4. EHDS – Verordnung (EU) 2025/327

### Takeaway
In Kraft seit 2025; allgemeine Anwendung ab **26.3.2027**, gestaffelt bis 2031/2035 – zum Stichtag 2026-12-06 noch **nicht anwendbar**, aber absehbar.

### Cited Findings
- Veröffentlicht ABl. L 5.3.2025 (VO (EU) 2025/327 vom 11.2.2025). Inkrafttreten am 20. Tag nach Veröffentlichung (= 25.3.2025). [V für Veröffentlichung/20-Tage-Regel; Datum 25.3.2025 berechnet] — [EUR-Lex EHDS](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=OJ:L_202500327)
- Art. 105: Anwendung ab **26.3.2027**; Art. 3–15, 23(2)–(6), 25–27, 47–49 ab **26.3.2029** (priorisierte Datenkategorien 14(1)(a)–(c): Patientenkurzakte, e-Rezept/e-Abgabe, Bildbefunde?) bzw. **26.3.2031** für (d)–(f); Kap. IV (Sekundärnutzung) ab 26.3.2029; Art. 75(5) ab 26.3.2035. [V; Inhalt der Kategorien a–f [U]] — [EUR-Lex EHDS](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=OJ:L_202500327)
- Kap. III (EHR-Systeme in Betrieb): ab 26.3.2031. [V] — [EUR-Lex EHDS](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=OJ:L_202500327)

### Inferences
- In der BIA nur als Ausblick: Patientenverwaltungs-/KIS-System wird künftig EHR-Systemanforderungen (Interoperabilität, Logging) erfüllen müssen; erhöht Verfügbarkeitsanforderungen an Patientendaten ab 2029.

### Gaps
- Genaue Bezeichnung der Kategorien Art. 14(1)(a)–(f) und Datum Inkrafttreten (25.3.2025?) nicht im Text gegengeprüft.

---

## 5. EU-Aktionsplan Cybersicherheit Krankenhäuser (15.1.2025) und ENISA

### Takeaway
Kommission legte am 15.1.2025 einen Aktionsplan vor; zentral: ein von ENISA aufzubauendes **European Cybersecurity Support Centre** für Krankenhäuser/Gesundheitsdienstleister, Frühwarndienst bis 2026. Rechtlich unverbindlich (Communication), aber Orientierung für Good Practice.

### Cited Findings
- Veröffentlichung 15.1.2025 (COM(2025) 10), GD SANTE. [V] — [EC Health](https://health.ec.europa.eu/publications/european-action-plan-cybersecurity-hospitals-and-healthcare-providers_en)
- Plan: pan-europäisches Cybersecurity Support Centre bei ENISA, Frühwarndienst (nahezu Echtzeit) bis 2026, Maßnahmen 2025–2026. [S] — [EC News](https://commission.europa.eu/news/bolstering-cybersecurity-healthcare-sector-2025-01-15_en), [ENISA](https://www.enisa.europa.eu/news/proposed-enisa-role-to-safeguard-cybersecurity-of-health-sector)
- ENISA veröffentlichte u. a. Beschaffungsleitlinien und 2025 einen "Cyber Hygiene in the Health Sector"-Leitfaden. [S/V] — [ENISA](https://www.enisa.europa.eu/news/first-steps-forward-for-the-implementation-of-the-health-action-plan), [ETL 2026](https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf)

### Gaps
- Aktueller Betriebsstatus des Support Centre Ende 2026 nicht verifiziert.

---

## 6. Medizinprodukte: MDR 2017/745, MDCG 2019-16, Cyber Resilience Act

### Takeaway
MDR Anhang I (Software/IT-Sicherheit, Abschnitte 17.2 und 17.4) verpflichtet Hersteller zu Cybersicherheit; Betreiber (Klinik) hängt von Herstellerpatches ab. CRA schließt Medizinprodukte, die unter MDR fallen, aus.

### Cited Findings
- MDCG 2019-16 Rev.1 = Herstellerleitfaden zu Cybersicherheit unter MDR/IVDR (Datumsangaben der Quellen widersprüchlich: Dez. 2019 / Juli 2020). [S] — [EC MDCG 2019-16](https://health.ec.europa.eu/document/download/b23b362f-8a56-434c-922a-5b3ca4d0a7a1_en)
- **CRA (VO (EU) 2024/2847)**: Anwendung ab **11.12.2027**; Art. 14 (Meldepflicht Hersteller) ab **11.9.2026**; Kap. IV (Konformitätsbewertungsstellen) ab **11.6.2026**. [V] — [EUR-Lex CRA](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R2847)
- Ausnahme Medizinprodukte nach MDR/IVDR vom CRA-Anwendungsbereich (Art. 2). [U, nicht im Text gegengeprüft] — [EUR-Lex CRA](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R2847)

### Inferences
- Neuronavigation/OP-Geräte: Vorfälle an Geräten sind zusätzlich MDR-Vigilanz-relevant [U]; BIA: Geräteausfall ohne IT-Alternative → manuelle Navigation/Verschiebung OP (Personen).

### Gaps
- Wortlaut MDR Anhang I 17.2/17.4: Sekundärquellen widersprüchlich, nicht im Primärtext geprüft. Schließen: EUR-Lex CELEX:32017R0745 Anhang I Kap. II.

---

## 7. DORA

DORA (VO 2022/2554) gilt für Finanzsektor, nicht für Kliniken → nicht anwendbar. [U] (Hinweis in einer Zeile genügt.)

---

## 8. Normen: ISO 22301, ISO/TS 22317, ISO 27001:2022, ISO 27799

### Takeaway
Methodenrahmen für BIA: ISO 22301:2019 Kl. 8.2.2 + ISO/TS 22317. Alles Modellwissen – nicht verifiziert (Normen kostenpflichtig).

### Cited Findings (alle [U])
- ISO 22301:2019, Kl. 8.2.2 "Business impact analysis": Prozesse/Aktivitäten, Auswirkungen über Zeit, MTPD/MAO, Wiederanlaufzeitziele (RTO), Abhängigkeiten.
- ISO/TS 22317:2021 – Leitfaden BIA (ersetzt 2015er Fassung).
- ISO/IEC 27001:2022 Anhang A: A.5.29 (InfoSec bei Störungen), A.5.30 (ICT readiness for business continuity), A.8.13 (Information backup), A.8.14 (Redundanz).
- ISO 27799:2016 – InfoSec-Management im Gesundheitswesen (Anwendung ISO 27002); Neufassung gegenüber 27002:2022 offen.

### Gaps
- Keine Primärquelle abrufbar (Paywall). Schließen: iso.org-Katalogseiten (Abstract) zitieren.

---

## 9. BSI-Standard 200-4 und B3S (DE-Vergleich)

### Takeaway
BSI 200-4 (2023) ist die BCM-Methodik; BIA ist Kernstück. Genaue Zeitkategorien und B3S-RTO-Werte nicht verifiziert.

### Cited Findings
- BSI 200-4 stellt BIA als Kernelement dar (Ergebnis MTPD/RTO/RPO); Stufenmodell Reaktiv-/Aufbau-/Standard-BCMS. [S] — [Sekundärquellen via Suche, z. B. mailbox.org, legiscope]; [SVA-PDF Community Draft](https://www.sva.de/sites/default/files/2022-09/BSI-standard-200-4.pdf)

### Gaps
- Empfohlene Kategorien (Schadensniveau/Zeitklassen), B3S "Medizinische Versorgung" (DKG, KRITIS) inkl. typischer RTO-Ziele: **nicht gefunden**; Suche lieferte keine relevanten Treffer. Schließen: BSI-Seite zu 200-4 (Final 2023) PDF; DKG/BSI "B3S Medizinische Versorgung" aktuelle Version (Eignungsfeststellung §8a BSIG).

---

## 10. ENISA-Lage Gesundheit

### Takeaway
Ransomware dominiert im Gesundheitssektor; Krankenhäuser sind Hauptziel.

### Cited Findings
- **ENISA Threat Landscape: Health Sector (5.7.2023)**: 215 Vorfälle Jan 2021–Mär 2023; Ransomware 54 % der Bedrohungen; Gesundheitsdienstleister 53 %, davon Krankenhäuser 42 % der Vorfälle; Patientendaten (EHR) 30 % der Ziele bei Ransomware; 73 % ohne Ransomware-Programm. [S, bestätigt durch ENISA-PR] — [ENISA PR](https://www.enisa.europa.eu/node/11067), [Report](https://www.enisa.europa.eu/publications/health-threat-landscape)
- ETL-Auswertung 2024 (ENISA-Gesundheitsseite): 487 Gesundheitsvorfälle, 45 % Ransomware, 28 % Datenabfluss. [S] — [ENISA Health](https://www.enisa.europa.eu/topics/cybersecurity-of-critical-sectors/health)
- **ENISA Threat Landscape 2026** (Zeitraum 2025): Gesundheit in Top 5 der betroffenen Sektoren (NIS2-Meldungen); 46 % finanziell motivierter unbefugter Zugriff, davon Ransomware 26,8 % (Qilin, INC, SafePay); Datenabflüsse v. a. bei Leistungserbringern (63,6 %); 85,5 % der DDoS-Claims gegen Leistungserbringer. [V] — [ETL 2026 PDF](https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf)
- ETL 2025 (Jul 2024–Jun 2025): 4875 Vorfälle, öffentliche Verwaltung 38,5 % meistbetroffen. [S] — [ENISA ETL 2025](https://enisa.europa.eu/publications/enisa-threat-landscape-2025)

### Inferences
- Zahlen der Jahre nicht direkt vergleichbar (Methodik); Aussage "Ransomware = Hauptbedrohung, Krankenhäuser = Hauptziel" bleibt robust.

---

## 11. USA: HIPAA / HHS 405(d) HICP (kurz)

### Cited Findings
- HHS 405(d)-Programm stellt HICP (Health Industry Cybersecurity Practices; Ausgabe 2023 mit "Hospital Resiliency Landscape Analysis") und Schulungsmaterial bereit. [V] — [405d.hhs.gov](https://405d.hhs.gov/)
- HIPAA Security Rule 45 CFR 164.308(a)(7) Contingency Plan (Data Backup Plan, Disaster Recovery Plan, Emergency Mode Operation Plan – "required"); Breach Notification Rule: ≤60 Tage. [U] — Primär: hhs.gov (nicht abgerufen)

### Gaps
- HIPAA-Paragraphen nicht in dieser Session verifiziert; geplante Änderung der Security Rule (NPRM Jan 2025, RTO-Ziel 72 h) Status unbekannt.

---

## Nicht zugänglich / nicht erledigt
- Kostenpflichtige Normen (ISO 22301, 22317, 27001, 27799), BSI-200-4-Volltext, B3S-Dokument, MDR-Volltext, enforcementtracker (DSGVO-Gesundheitsbußgelder), RIS-Volltext NISG § 45 (Abruf lieferte nur Kopfdaten/TOC) – wegen Tool-Budget (≈15 Aufrufe) nicht mehr geprüft.
- Alle [U]-Punkte vor Abgabe gegen Primärquelle prüfen.
