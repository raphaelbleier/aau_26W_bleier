# Reale Cybervorfälle im Gesundheitswesen als Evidenz für BIA-Bewertungen (Stand 2026-12-06)

Legende: **[V]** = Primärdokument selbst abgerufen und gelesen (2026-12-06). **[S]** = nur Suchtreffer/Sekundärmeldung, Primärquelle nicht abgerufen. Zahlen aus [S] vor Abgabe gegenchecken. Alle Vorfälle sind Vergangenheit; "in force"-Status von Gesetzen (NIS2/NISG, DSGVO) ist nicht Teil dieser Notiz (Gap, andere Researcher).

## 1. Vorfälle: Dauer, Kosten, Patientenfolgen (je Fall)

### Takeaway
Realistische Wiederherstellungszeiten nach Totalausfall liegen von 30 h (Neuss, kleines Haus) über 3 Wochen (Barcelona, Antwerpen) bis 130 Tage (HSE). Ein RTO von 4 h/24 h ist für Ransomware-Szenarien historisch fast nie gehalten worden; 72 h bis 1 Woche liegt am unteren Rand der beobachteten Spanne. Direkte Todesfolgen sind selten und juristisch schwer nachweisbar (Düsseldorf: Kausalität verneint; Synnovis: "contributing factor").

### Cited Findings

**Uniklinik Düsseldorf, 10.09.2020 (DoppelPaymer-Ransomware, Citrix-Lücke CVE-2019-19781)**
- IT-Ausfall ab 10.09.2020, Klinik meldete sich von Notfallversorgung ab; am 14.09. weiterhin abgemeldet. Zugang über VPN-Lücke, Patch lag seit Januar 2020 vor — [Ärzteblatt](https://www.aerzteblatt.de/news/it-ausfall-an-uniklinik-duesseldorf-dauert-an-b3630807-a9b4-4e05-ae6a-6c2f945be5dc), [Computerwoche](https://www.computerwoche.de/article/2799033/hacker-kamen-ueber-vpn-schwachstelle.html) [S]
- Patientin wurde nach Wuppertal umgeleitet und starb; Ermittlung wegen fahrlässiger Tötung; Staatsanwaltschaft stellte im Nov 2020 Todesfolge-Ermittlung ein, da kein ursächlicher Zusammenhang (Patientin war ohnehin lebensbedrohlich erkrankt) — [Born City, 18.11.2020](https://borncity.com/blog/2020/11/18/ransomware-befall-in-uniklinik-dsseldorf-nicht-fr-todesfall-verantwortlich/) [S]; Fallsammlung: [CCDCOE Cyberlaw](https://cyberlaw.ccdcoe.org/wiki/German_hospital_ransomware_attack_(2020)) [S]
- BSI: mit IT-Grundschutz vermeidbar — [PC-Welt](https://www.pcwelt.de/news/Nach-Hackerangriff-und-Todesfall-BSI-warnt-vor-neuen-Attacken-10886204.html) [S]
- Täter wohl Russland-Spur, Klinik evtl. nicht Primärziel (Fehlinfektion), keine Täter ermittelt (Ärzte Zeitung ein Jahr später) — [Ärzte Zeitung](https://www.aerztezeitung.de/Nachrichten/Ein-Jahr-nach-Hacker-Angriff-auf-Uniklinik-Duesseldorf-Keine-Spur-zu-Taetern-422517.html) [S]
- Nicht belegt gefunden: Gesamtdauer der Abmeldung, Schadenssumme.

**Lukaskrankenhaus Neuss, Feb 2016 (Ransomware/Trojaner)**
- IT komplett heruntergefahren; ca. 30 h bzw. erste 36 h keine Notfallaufnahme; Angaben zu verschobenen OPs widersprüchlich (Klinikleitung: kleine Zahl, 80 % planmäßig; anderer Bericht: 15–20 %) — [Ärzteblatt](https://www.aerzteblatt.de/news/computervirus-legt-neusser-krankenhaus-lahm-07f4239c-cb49-4fdb-aefb-37cfb4e91e68), [ComputerWoche](https://www.computerwoche.de/article/2791586/so-verlief-die-ransomware-attacke-im-lukaskrankenhaus.html) [S]
- Schaden ca. 0,9–1 Mio. €; Großteil der OPs binnen 5 Tagen nachgeholt (Erlös kaum verloren); keine Cyberversicherung; kein Lösegeld auf LKA-Rat — ComputerWoche/Ärzte Zeitung [S]
- Zeitlich alt (2016): als historischer Referenzfall kennzeichnen.

**Irish HSE, Conti, Einbruch 18.03.2021, Verschlüsselung 14.05.2021**
- Netz komplett abgeschaltet (>70.000 Geräte, ~4.000 Standorte); Lösegeldforderung fast 20 Mio. USD, nicht bezahlt; Decryption-Tool am 21.05.2021 vom Angreifer veröffentlicht, Mandiant prüfte es und baute eigenes Tool; **100 % Server entschlüsselt / 99 % Anwendungen wiederhergestellt am 21.09.2021 = 130 Tage nach Verschlüsselung** (IBM-Durchschnitt Eindämmen/Wiederherstellen: 70 Tage) — [Comptroller & Auditor General, Kap. 12 (2022)](https://www.audit.gov.ie/en/find-report/publications/2022/12-financial-impact-of-cyber-security-attack.pdf) [V]
- Kosten 2021: 37 Mio. € laufend + 14 Mio. € Investition (Aufteilung: Fremdleistungen 17, Hardware 14, Krankenhauskosten 13, Sonstiges 7 Mio.; Abbildung 12.5, Zuordnung der Beträge zu Kategorien nur grafisch); weitere ca. 4,4 Mio. € in 2022 (Office 365); Rechtskosten 2,6 Mio. €; Personalkosten für Papierbetrieb und Nachpflege **nicht quantifiziert** — C&AG [V]
- Folgeinvestition: zusätzliche 43 Mio. €/Jahr IT ab 2022; PwC-Empfehlungen ca. **657 Mio. € über 7 Jahre** — C&AG [V]
- Patientenfolgen: viele Termine abgesagt, Wartelisten gestiegen (teils Covid-bedingt, nicht trennbar) — C&AG [V]
- PwC Post-Incident Review (Dez 2021, 157 S. redigiert): [HSE](https://www.hse.ie/eng/services/publications/conti-cyber-attack-on-the-hse-full-report.pdf) [Link gefunden, Inhalt nur als Teil-PDF 37 KB abgerufen, nicht ausgewertet]
- Widerspruch in Medien: "~100 Mio. €" und "600 Mio. $" kursieren (GovInfoSecurity/andere [S]); verlässlich nur C&AG-Zahlen oben.

**Corbeil-Essonnes (CH Sud Francilien), Aug 2022 (LockBit 3.0)**
- Forderung 10 Mio. USD (nicht bezahlt); ~1.000 Betten; Notaufnahme geschlossen, Patienten verlegt; 12 GB Patienten-/Mitarbeiterdaten (u. a. Sozialversicherungsnummern, Befunde) Ende Sept 2022 veröffentlicht — [BankInfoSecurity](https://www.bankinfosecurity.com/lockbit-publishes-stolen-data-as-hospital-rejects-extortion-a-20155), [Bitdefender](https://www.bitdefender.com/en-us/blog/hotforsecurity/hackers-release-stolen-data-after-french-hospital-refuses-to-pay-decryption-ransom) [S]
- Staatliche Reaktion: +20 Mio. € für Krankenhaus-IT-Sicherheit (Gesundheitsminister Braun) — dieselben [S]
- Wiederherstellungsdauer in den gefundenen Quellen nicht belegt.

**Hospital Clínic Barcelona, 05.03.2023 (RansomHouse)**
- Notaufnahme, Labor, Apotheke betroffen; ca. 150 nicht dringliche OPs und bis ca. 3.000 Kontrollen abgesagt; Papierbetrieb; "nach einigen Wochen" Großteil der Regelleistungen wieder; Forderung 4,5 Mio. USD bzw. 4,2 Mio. € (Quellen uneinig), nicht bezahlt, Daten Ende März veröffentlicht — [INCIBE-CERT](https://www.incibe.es/index.php/en/incibe-cert/publicaciones/bitacora-de-seguridad/ciberataque-ransomware-paraliza-actividad-del-hospital) (Primärbehörde, nicht im Detail abgerufen), [SC Media](https://scmagazine.com/news/barcelona-hospital-experiencing-care-delays-after-ransomhouse-attack), [Catalan News](https://catalannews.com/society-science/item/ransomhouse-cybercriminals-publish-hospital-clinic-data) [S]

**Synnovis / NHS London, 03.06.2024 (Qilin)**
- Pathologie-Dienstleister für King's College Hospital und Guy's & St Thomas'; 1.710 elektive Eingriffe und 10.152 ambulante Termine verschoben (Stand NHS-England-Statement; Vorstand-Update 09/2024: 1.705 / 10.146); NHS-England-Seite (10.11.2025): >11.000 Termine verzögert; Blutversorgung unter Amber-Alert (O-negativ) — [NHS England London](https://www.england.nhs.uk/london/synnovis-ransomware-cyber-attack/latest-media-statement-on-synnovis-cyber-attack/) [S, Seite nicht direkt abrufbar]
- Juni 2025: King's College Hospital bestätigt, dass verzögerte Bluttestergebnisse einer von mehreren beitragenden Faktoren am unerwarteten Tod eines Patienten waren; South East London ICB: 170 Patienten mit Schaden, überwiegend "low harm" — [The Register, 26.06.2025](https://www.theregister.com/2025/06/26/qilin_ransomware_nhs_death/) [S]
- Forensik nach 18 Monaten abgeschlossen (Nov 2025); CaseMatrix schätzt >900.000 betroffene Patientendatensätze (von Synnovis weder bestätigt noch dementiert); Täter erbeuteten unstrukturierte Daten von einem Arbeitslaufwerk, nicht die Labor-Hauptdatenbank; Benachrichtigung der Patienten durch die Gesundheitsdienstleister erst nach 21.11.2025 — [The Register, 13.11.2025](https://www.theregister.com/2025/11/13/synnovis_qilin_investigation/) [V]
- Lektion: Ausfall eines **Zulieferers** (Pathologie) wirkt wie Eigenausfall; Dauer der Folgen >1 Jahr (Daten-Rekonstruktion).

**Change Healthcare / UnitedHealth, Feb 2024 (BlackCat/ALPHV, Credential ohne MFA)**
- Betroffene: ca. 192,7 Mio. Personen (HHS-OCR-Portal, Aug 2025; erste Schätzung 100 Mio., dann 190 Mio.) — [Becker's](https://www.beckershospitalreview.com/healthcare-information-technology/cybersecurity/change-healthcare-data-breach-toll-reaches-192-7-million), [PYMNTS](https://www.pymnts.com/cybersecurity/2025/us-health-dept-says-unitedhealth-hack-impacted-192-7-million-consumers-data/) [S]
- Kosten: UHG nannte zuletzt ca. 3,1 Mrd. USD (Jan 2025, vorher 2,3–2,45 Mrd.); 22 Mio. USD Lösegeld gezahlt (Zeugenaussage CEO Witty) — [Healthcare Dive](https://www.healthcaredive.com/news/unitedhealths-cyberattack-response-costs-to-surpass-23b-this-year/721431/), [CBS](https://www.cbsnews.com/news/unitedhealth-cyberattack-change-healthcare-hack-ransomware/) [S]; Endsumme nach Jan 2025 nicht gefunden.

**Ascension (USA), 08.05.2024 (Black Basta zugeschrieben, "reportedly")**
- 5,6 Mio. Betroffene (Meldung Dez 2024); Rettungswagen-Umleitungen, Terminverschiebungen — [TechCrunch, 20.12.2024](https://techcrunch.com/2024/12/20/ransomware-attack-on-health-giant-ascension-hits-5-6-million-patients), [SecurityWeek](https://www.securityweek.com/5-6-million-impacted-by-ransomware-attack-on-healthcare-giant-ascension/) [S]
- Finanzen: Geschäftsjahr bis 30.06.2024 wiederkehrender Betriebsverlust 1,4 Mrd. USD, Betriebsverlust 1,8 Mrd. (nicht allein dem Angriff zuzurechnen!); Q3 FY2025 Betriebsverlust 466 Mio. YTD — [Fierce Healthcare](https://www.fiercehealthcare.com/providers/ascension-466m-ytd-operating-loss-reflects-steady-gains-last-years-cyberattack), [Healthcare Dive](https://www.healthcaredive.com/news/ascension-cyberattack-hurts-2024-earnings/727470/) [S]. **Die oft zitierte Zahl "130 Mio. USD" wurde nicht bestätigt — nicht verwenden.**

**Vastaamo (Finnland), Einbruch 2018/2019, Erpressung Okt 2020 — Vertraulichkeit**
- Psychotherapie-Aufzeichnungen (tausende Patienten) gestohlen, Patienten direkt erpresst; Insolvenz Feb 2021; Datenschutzbeauftragter verhängte 608.000 € Sanktion (EDPB-Meldung 2022; in Insolvenz nachrangig, praktisch uneinbringlich); Ex-CEO Ville Tapio im April 2023 zu 3 Monaten bedingter Haft verurteilt (Berufung zum Zeitpunkt der Meldung anhängig, Ausgang nicht gefunden); Täter Kivimäki 6 Jahre 3 Monate — [EDPB](https://www.edpb.europa.eu/news/national-news/2022/administrative-fine-imposed-psychotherapy-centre-vastaamo-data-protection_en), [databreaches.net](https://databreaches.net/2023/04/18/fi-hacked-therapy-centres-ex-ceo-gets-3-month-suspended-sentence), [Privacy Laws](https://www.privacylaws.com/news/finland-hacker-in-vastaamo-case-sentenced-to-six-years-in-prison/) [S]
- Lektion für BIA: Vertraulichkeitsbruch bei sensiblen Daten kann ein KMU **existenzvernichtend** sein (Insolvenz), persönliche Haftung der Geschäftsleitung.

**Land Kärnten, 2022 (BlackCat/ALPHV) — Österreich/Kärnten**
- Einbruch 21.04.2022 über Arbeitsplatzrechner, Entdeckung erst **24.05.2022** (≈ 33 Tage unentdeckt); IT-Infrastruktur lahmgelegt; Lösegeld 5 Mio. (Rechnungshof: "Euro in Bitcoins"; Medien: Dollar — Widerspruch), **nicht bezahlt**; ca. 250 GB abgeflossen, 5,6 GB veröffentlicht (3.06.2022), u. a. Daten von ~80.000 Personen (Aufenthaltsbewilligungen), Passdaten; **Backup nicht kompromittiert**; 5,75 Mio. € Sofort-/Wiederherstellungsmittel; Ende 2023 fehlten weiterhin 2FA für alle Arbeitsplätze, vollständige Dokumentation, **IT-Notfallhandbuch** — [Rechnungshof Presseinformation 04.10.2024 (Bericht "Management der IT-Sicherheit im Land Kärnten")](https://www.rechnungshof.gv.at/rh/home/home_1/fragen-medien/Presseinformation_IT-Sicherheit_Kaernten.pdf) [V]
- Hochfahren "langsam", Mail und Schulverwaltung noch zwei Wochen nach Entdeckung offline; keine Cyberversicherung — [ORF](https://orf.at/stories/3267965/), TT/Vienna (Mai/Juni 2022) [S]
- Kein Krankenhaus, aber derselbe regionale Kontext (Kärnten; KABEG ist Landesträger) — Eignung als Regionalbeleg, nicht als Klinikfall.

**Neuere Fälle 2025/2026**
- AZ Monica (Antwerpen/Deurne, Belgien), 13.01.2026: alle OPs des Tages abgesagt (≥70), 7 Patienten verlegt (teils kritisch), Notaufnahme eingeschränkt; elektronische Patientenakte **erst nach 3 Wochen** wieder in Betrieb, Papierbetrieb; Normalbetrieb erst danach — [Wikipedia (Sammelartikel, zitiert Brussels Times 13.01.2026)](https://en.wikipedia.org/wiki/2026_Belgian_hospital_cyberattack) [V, Sekundärquelle], [The Register 14.01.2026](https://www.theregister.com/2026/01/14/belgium_hospital_cyberattack/) [S]
- Kreiskrankenhaus Greiz-Ronneburg (Thüringen), Systemausfall 14.11.2026, Notaufnahme ab 15.11. außer Betrieb, ab 16.11. schrittweise wieder offen (≈ 2 Tage); Erpressungsversuch; Ermittlungen, keine Staatsspur — [Security Affairs, 17.11.2026](https://securityaffairs.com/?p=203279) [V, Meldung < 3 Wochen alt, Lage kann sich ändern]
- Österreichische Krankenhausfälle 2025/2026: keine belastbaren Treffer gefunden (siehe Gaps).

### Inferences
- RTO-Staffel der Aufgabe (4 h/24 h/72 h/1 Woche) deckt sich mit Realität: 4 h und 24 h sind nur mit **vorab geübten Papier-/Notbetriebsprozessen** haltbar (Neuss 30 h, Greiz ~2 Tage Notaufnahme); Wiederherstellung kompletter IT-Landschaft dauert Wochen bis Monate (AZ Monica 3 Wo., Clínic "einige Wochen", HSE 130 Tage). Daraus ableitbar: Für die Neurochirurgie sind 72 h Ausfall ohne Papierprozess bereits kritisch/existenzbedrohend; 1 Woche = höchste Stufe.
- Patientenadministration/Abrechnung toleriert längere Ausfälle als OP (Neuss holte OPs binnen 5 Tagen nach, kaum Erlösverlust; HSE konnte Personalkosten für Papierbetrieb gar nicht beziffern) — Finanzen "mittel" bei 72 h, aber Governance/Recht (Datenschutz) hoch bei Datenabfluss.
- Kleiner Betrieb (KMU-Klinik) hat weniger Rückfallkapazität als HSE/NHS: kein Bypass über Nachbarhäuser in gleicher Qualität für Neurochirurgie; Umleitung wie in Düsseldorf hat Patientenrisiko.
- Vastaamo und Kärnten zeigen: Reputation/Recht-Schaden durch **Veröffentlichung** (Leak) tritt auch ein, wenn Lösegeld verweigert wird (Corbeil, Clínic, Kärnten alle: nicht gezahlt, trotzdem Leak).

### Gaps
- Genaue Düsseldorf-Gesamtdauer/-Kosten, Corbeil-Wiederherstellungsdauer, Clínic-Endzahlen, Ascension-Attack-spezifische Kosten, Change-Healthcare-Endsumme: nicht in abgerufenen Quellen. Schließen: UKD-Pressemitteilungen, Ascension-10-K/Bond-Disclosures, UHG-10-K 2025.
- Österreichische Spitalsfälle (z. B. KABEG, Landeskliniken) 2025/26: keine Treffer; Schließen: gezielte Suche CERT.at/Rechnungshof/ORF.
- Viele Zahlen nur [S] (Suchsnippet-Ebene, Primärseiten teils blockiert, z. B. NHS-England-Seite).

## 2. Statistiken: Kosten, Recovery, Backups, Sterblichkeit, ENISA

### Takeaway
Gesundheit ist seit Jahren die teuerste Branche bei Datenschutzvorfällen (IBM 2025: 7,42 Mio. USD, 279 Tage bis Erkennung+Eindämmung). Backups werden aktiv angegriffen (Sophos 2024: 95 % Versuche, 66 % erfolgreich), und Ransomware korreliert mit 34–38 % höherer Krankenhaussterblichkeit bei bereits aufgenommenen Patienten (McGlave/Neprash/Nikpay).

### Cited Findings
- **IBM/Ponemon Cost of a Data Breach 2025:** Gesundheit 7,42 Mio. USD (2024: 9,77 Mio.), 279 Tage Identifikation+Eindämmung (global 241 Tage, 4,44 Mio. USD, USA 10,22 Mio.) — [TechTarget](https://www.techtarget.com/healthtechsecurity/news/366628031/Healthcare-remains-costliest-industry-for-breaches-at-742M), [Becker's](https://www.beckershospitalreview.com/healthcare-information-technology/cybersecurity/healthcare-data-breaches-remain-the-costliest-5-notes/) [S; IBM-Report selbst hinter Formular]. Eine Suchmeldung nennt für eine spätere Ausgabe 6,64 Mio. USD — **nicht verifiziert**, IBM-Seite prüfen (2026er Edition ggf. erschienen).
- **Sophos State of Ransomware in Healthcare 2025** (292 Befragte, Jan–Mär 2025): 58 % binnen einer Woche erholt (2024: 21 %); 1–6 Monate nur 12 % (2024: 36 %); 97 % binnen 3 Monaten; Backups zur Wiederherstellung genutzt 51 % (von 72 %); Lösegeld gezahlt 36 % (61 % in 2022); mittlere Wiederherstellungskosten 1,02 Mio. USD (2024: 2,57 Mio.) — [Sophos PDF](https://assets.sophos.com/X24WTUEQ/at/cq9bfnh5g9kpw874qqg5th/sophos-state-of-ransomware-in-healthcare-2025.pdf) [V]
- **Sophos 2024 Healthcare** (Vorjahr, älter): 95 % der betroffenen Organisationen: Angreifer versuchten Backups zu kompromittieren; 66 % davon erfolgreich; bei kompromittierten Backups Lösegeldzahlung 63 % vs. 27 %, Median-Wiederherstellungskosten 750 k vs. 375 k USD — [Sophos PDF 2024](https://assets.sophos.com/X24WTUEQ/at/4bk9xt4h7gsm4xs6mfzh3k/sophos-state-of-ransomware-healthcare-2024.pdf) [V für "95 %" und Abschnitt; 66 %/63 %/750 k aus Suchtreffer [S], Zeile im PDF nicht ausgelesen]. Kein "94 %/57 %"-Beleg gefunden.
- **Sophos 2026 Healthcare** (167 Befragte): durchschnittliche Wiederherstellung 3,87 Wochen (langsamste Branche; 2025: 2,28 Wochen); 67 % stellten aus Backups wieder her (2025: 51 %) — [Sophos Blog 2026](https://sophos.com/en-us/blog/the-state-of-ransomware-in-healthcare-2026) [S, Seite nicht direkt abrufbar]. Widerspricht scheinbar 2025 (58 % < 1 Woche): unterschiedliche Metrik und Stichprobe, nicht direkt vergleichbar. Aktuellste verfügbare Ausgabe → für Aktualität zitieren, aber Kleinstichprobe nennen.
- **McGlave/Neprash/Nikpay (Univ. Minnesota), "Hacked to Pieces?":** bei bereits stationär aufgenommenen Medicare-Patienten steigt In-Hospital-Mortalität im Angriffsfall um 34–38 % (publizierte Fassung AEJ: Economic Policy; Working Paper Okt 2023: 35–41 %); Krankenhausvolumen −17 bis −24 % in Angriffswoche (WP: 17–26 %); ca. 3 → 4 Tote je 100; 42–67 zusätzliche Todesfälle 2016–2021; keine Mortalitätssteigerung in Nachbarkrankenhäusern, die Volumen auffangen — [SSRN](https://papers.ssrn.com/abstract=4579292), [STAT News 17.11.2023](https://www.statnews.com/2023/11/17/hospital-ransomware-attack-patient-deaths-study/), [NPR](https://www.npr.org/2023/10/20/1207367397/ransomware-attacks-against-hospitals-put-patients-lives-at-risk-researchers-say) [S]. Nur US-Medicare-FFS; Korrelation, kein Einzelfallbeweis.
- **ENISA Health Threat Landscape (Juli 2023, Zeitraum Jan 2021–Mär 2023):** 215 öffentlich gemeldete Vorfälle (EU+Nachbarn); Ransomware 54 % der Bedrohungen; Gesundheitsdienstleister 53 %, Krankenhäuser 42 % der Vorfälle — [ENISA Publikation](https://www.enisa.europa.eu/publications/health-threat-landscape) [V (Landing Page)], [ENISA News](https://www.enisa.europa.eu/node/11067) [S]. ENISA Threat Landscape 2024: 487 Gesundheitsvorfälle, 45 % Ransomware, 28 % Datenpannen — Suchtreffer, nicht verifiziert, anderer Zeitraum, nicht mischen.
- **HSE vs. IBM-Schnitt:** HSE 130 Tage Wiederherstellung vs. IBM-Schnitt 70 Tage (2022er Studie) — C&AG [V] (s. o.).

### Inferences
- Für das RPO-/Backup-Szenario: Angriff auf Backups ist Regel, nicht Ausnahme (95 % Versuche) → Offline/immutable Backup und Restore-Tests als BIA-Annahme; Kärnten ist Gegenbeispiel (Backup überlebte, daher Wiederherstellung möglich ohne Lösegeld).
- Für Personen-Kategorie: Mortalitätsstudie stützt höchste Einstufung "Personen" bei OP-Ausfall > 24 h.
- 1-Wochen-RTO ist laut Sophos 2025 für 58 % der Betroffenen erreichbar, aber 2026-Daten (3,9 Wochen Schnitt) zeigen Gegenbewegung: Spanne "Tage bis Wochen" statt Punktwert ansetzen.

### Gaps
- IBM-Original 2025/2026 (Formular-Sperre): Healthcare-Zahlen nur über Presse. Schließen: IBM-Seite oder PDF manuell holen.
- Sophos-2026-Seite und 2024-PDF-Details (66 %): nochmals direkt abrufen/lesen.
- ENISA Threat Landscape 2025 (Okt 2025) und Zahlen "Gesundheit": nicht geprüft.
- NIS2/NISG-Status Österreich, DSGVO-Artikel (Art. 33/34/83), Gesundheitstelematik: nicht Teil dieses Auftrags, nicht recherchiert.

## Nicht erreichbar / nicht geprüft
- NHS-England-Synnovis-Seite per curl leer (kein Inhalt); Sophos-Blogseiten per curl leer (JS/Bot-Schutz) → PDF bzw. Suchsnippets genutzt.
- IBM-Report (Formular), PwC-HSE-Report (nur 37-KB-Teil-PDF, nicht ausgewertet), King's-College-Untersuchungsbericht (nur Presse), Rechnungshof-Volltextbericht Kärnten (nur Pressemitteilung gelesen), McGlave-Paper selbst (nur Zusammenfassungen).
- Suchhinweis: Die Websuche liefert Zusammenfassungen; wo "[S]" steht, wurde die genannte URL nicht selbst vollständig gelesen.
