# Reale Vorfälle: Lehren für Alarmierung, Eskalation, Notbetrieb, Wiederanlauf, Meldung (rs-faelle, Stand 2026-12-25)

Kennzeichen: **[V]** Seite/PDF selbst gelesen (2026-12-25) · **[V04]** aus ueb04 übernommen (`ueb04/research_notes/BIA Kontext Österreich EU/{vorfaelle,verifikation_faelle}.md`, verifiziert 2026-12-06) · **[S]** nur Such-Zusammenfassung, nicht zitierfest.

## 1. Fälle mit Zeitverlauf (erstes Zeichen → Erkennung → Abschaltung → Notbetrieb → Wiederanlauf)

| Fall | Erstes Zeichen / Erkennung | Abschaltung | Notbetrieb | Wiederanlauf | Meldung an |
|---|---|---|---|---|---|
| Neuss, Lukaskrankenhaus, 10.02.2016 | früh morgens Verzögerungen in Radiologie-Bildgebung, kurz darauf Erpressertext | Krisenstab innerhalb ~30 min, erste Entscheidung: alles herunterfahren | Papier; 36 h keine Notfälle; OPs abgesagt | 15.02. Hochfahren beginnt (Tag 5); ~6 Wochen bis 80 % IT; Rest Monate bis Jahre | Polizei/LKA, BSI |
| HSE Irland, 14.05.2021 | Einbruch 18.03.; Verschlüsselung 01:00; erste Spitalsmeldungen 02:50 | 04:36 Verschlüsselung im RZ, 04:41 Critical Incident Process, 05:10 erste Lagekonferenz mit Netztrennung | ab Morgen; 31 von 54 Akutspitälern melden Absagen | 14.06. ~47 % Server; 21.09. 100 % Server, ~99 % Anwendungen (130 Tage) | NCSC, Garda, Interpol (Vormittag); DSB (DPC): Anruf ~07:30, Meldung am selben Abend, formell 15.05. ff. |
| AZ Monica Antwerpen, 13.01.2026 | Störung am Morgen (Di) | Server beider Standorte vorsorglich aus | Papier; nur sehr dringende OPs, ~70 Patienten heimgeschickt, 7 verlegt | 14.01. ~30 % der Planleistung; 15.01. ~50 %; 19.01. Deurne 70 %; Tag 23 elektronische Akte; ~Woche 5 Normalbetrieb erwartet | Staatsanwaltschaft, Federal Computer Crime Unit; Meldung an DSB (GBA) nicht belegt |
| Hospital Clínic Barcelona, So 05.03.2023 | Uhrzeit nicht belegt | nicht belegt | 150 OPs verschoben | Mi 08.03. 70 % der geplanten OPs; Do 09.03. 100 % OPs (Haupthaus), 50 % Ambulanzen | Cybersicherheitsagentur Kataloniens; Datenschutzbehörde (Sanktion 2024) |
| Uniklinik Düsseldorf, 10.09.2020 | IT-Ausfall 10.09. | nicht belegt | 13 Tage von der Notfallversorgung abgemeldet | 23.09. Notaufnahme wieder offen; Voraussetzung war Zugriff auf CT/Röntgen | Polizei; BSI involviert [V04] |
| Privatklinik Maria Hilf, Klagenfurt (Humanomed), Ende Juni 2025 | eigene Monitoring-Systeme/EDV: versuchter Angriff auf ein Medizinprodukt (Radiologie, Fernwartung eines externen Anbieters) | betroffenes System rechtzeitig vom Netz | kein Stillstand | ~4 Wochen Forensik mit Wiener Spezialfirma: kein Datenabfluss; Fernwartung ersetzt | öffentlich kommuniziert; Behördenmeldung nicht belegt |

Quellen:
- Neuss: [Computerwoche, Interview Geschäftsführer Krämer, 08.10.2019](https://www.computerwoche.de/a/so-verlief-die-ransomware-attacke-im-lukaskrankenhaus,3547811), Fragen „Aufdeckung bis Krisenstab“, „Blackout“, „Backup“ [V]
- HSE: PwC, *Conti Cyber Attack on the HSE, Independent Post Incident Review*, 03.12.2021, gedruckte S. 1–3 und 29–31 (PDF-S. 6–8, 34–36); Originallink liefert 404, gelesen über [Webarchiv 04.12.2025](http://web.archive.org/web/20251204184420id_/https://www.hse.ie/eng/services/publications/conti-cyber-attack-on-the-hse-full-report.pdf) [V]; Absagen: gedr. S. 20 [V]
- AZ Monica: VRT NWS [13.01.](https://www.vrt.be/vrtnws/nl/2026/01/13/netwerk-az-monica-ziekenhuizen-ligt-plat-niet-dringende-zorg-vo/), [14.01.](https://www.vrt.be/vrtnws/nl/2026/01/14/update-az-monica-antwerpen-deurne-50-procent/), [19.01.](https://www.vrt.be/vrtnws/nl/2026/01/18/az-monica-deurne-cyberaanval-spoed-halve-capaciteit/), [05.02.2026](https://www.vrt.be/vrtnws/nl/2026/02/05/az-monica-antwerpen-elektronisch-patientendossier-cyberaanval/) [V]. Ransomware; laut 14.01. kein Lösegeld gefordert (Staatsanwaltschaft), aber Botschaft hinterlassen.
- Clínic: [3Cat 08./09.03.2023](https://www.3cat.cat/3catinfo/el-clinic-preveu-recuperar-dema-el-100-de-cirurgies-i-el-50-de-consultes-externes/noticia/3216674/) [V]; 150 OPs und Sanktion: [3Cat 07.11.2024](https://www.3cat.cat/3catinfo/sancionat-el-clinic-arran-del-ciberatac-del-2023-no-tenia-prou-mesures-de-seguretat/noticia/3320603/) [V], [V04]
- Düsseldorf: [Ärzteblatt 23.09.2020](https://www.aerzteblatt.de/nachrichten/116750/Nach-Hackerangriff-Notaufnahme-der-Uniklinik-wieder-in-Betrieb) [V]
- Maria Hilf: ORF Kärnten [01.07.2025](https://kaernten.orf.at/stories/3311723/), [22.07.2025](https://kaernten.orf.at/stories/3314504/) [V]

### Was gut / schlecht lief
**HSE (schlecht, Kern für Alarmierung/Eskalation)** — PwC gedr. S. 2, 29–30, PDF-S. 9 [V]:
- 31.03.: Virenschutz erkennt Cobalt Strike und Mimikatz, stand auf „monitor“, blockierte nicht.
- 10.05.: Spital C fragt den Sicherheitsanbieter wegen Cobalt-Strike-Alarmen; Antwort „geringes Risiko“, kein Incident eröffnet.
- 13.05.: Anbieter mailt „unhandled threat events“ seit 07.05. auf ≥16 Systemen; Reaktion: Server neu starten lassen. Am selben Tag Alarm von Spital A falsch zugeordnet (Quelle verwechselt).
- Gegenbeispiel: Gesundheitsministerium eröffnete am 13.05. auf den Anbieteralarm einen Vorfall, holte Incident-Response-Firma, installierte EDR und verhinderte die Verschlüsselung weitgehend.
- Keine vorbereitete Prioritätenliste der klinischen Systeme; kein BCM-Plan für wochenlangen IT-Totalausfall (gedr. S. 20); kein CISO, keine 24/7-Überwachung (Empfehlungen).
- Gut: Krisenstrukturen aus COVID, Kommunikation über Mobiltelefone/Fax/persönlich; Dienstpläne gegen Erschöpfung erst nachträglich.

**Neuss (gut):** Abschaltung nach ~30 min; Verfahrensanweisung „Strom-/IT-Ausfall“ seit 2014; tägliches Backup, Datenverlust nur Minuten; Krisenstab mit Betriebsleitung, IT-Leiter, Leiter Notfallmedizin, Juristin, 2 Pressesprechern. **Schlecht:** Phishing in der Verwaltung; beim Hochfahren zerstörten sich Systeme gegenseitig (Datenrettungsfirma nötig); Nacherfassung der Papierdaten kostete viele Überstunden; Krisenfall bis 2019 nicht geübt. Kosten ~1 Mio. € [V].

**AZ Monica:** gut: sofort abgeschaltet, Patienten telefonisch verständigt, Not-Website, stufenweiser Ausbau mit Zielwerten; Wiederanlauf erst, wenn Eintrittstor sicher geschlossen. Schlecht: ohne Bildgebung keine ungeplanten Aufnahmen; Lohnverrechnung ausgefallen ([VRT 28.01.](https://www.vrt.be/vrtnws/nl/2026/01/28/az-monica-antwerpen-deurne-lonen-personeel-cyberaanval/) [S]).

**Maria Hilf:** gut: Monitoring erkennt, Gerät isoliert, externe Forensik. Lehre: Fernwartung von Medizinprodukten ist realer Eintrittsweg, in Klagenfurt selbst.

## 2. Weitere AT/DACH- und Kleinbetrieb-Fälle

- **Klagenfurter Hausarztpraxis, Anfang Dez. 2026:** Ordination geschlossen, e-card und Patientendaten nicht verfügbar, Lösegeldforderung; inzwischen wieder offen; Schließdauer nicht genannt. [ORF 04.12.2026](https://kaernten.orf.at/stories/3382384/), [5min](https://www.5min.at/klagenfurt/5202612041534/hacker-legen-klagenfurter-arztpraxis-lahm-und-fordern-loesegeld/) [V]; „wieder offen“ und Schaden mehrere 10.000 € [S].
- **Clinique Bizet Paris (private chirurgische Klinik, bester Größen-/Typvergleich; Bettenzahl nicht geprüft), Nacht 06./07.12.2026:** Lösegeldforderung; Pflege-Software und Telefonie weg; ~150 geplante OPs (7./8.12.) abgesagt, nicht Verschiebbare verlegt, Krisenstab, Nutzbarkeit der Backups zunächst unbekannt. [Quartz/franceinfo 07.12.2026](https://fr.qz.com/clinique-bizet-paris-cyberattaque-operations-annulees-120726) [V]. Wiederanlaufdatum nicht gefunden.
- **Gleis D Chur (kleines Gesundheitszentrum), Nov. 2026:** IT-Partner stoppt Angriff, Datenabfluss dennoch; Betrieb normal, separate Patientenakte unberührt; gemeldet an BACS und EDÖB, Strafanzeige. [Netzwoche 09.11.2026](https://www.netzwoche.ch/news/2026-11-09/cyberkriminelle-erbeuten-patienten-und-mitarbeiterdaten-von-churer) [V]
- **Land Kärnten 2022** [V04]: 33 Tage unentdeckt, Backup intakt, kein Lösegeld; Rechnungshof: IT-Notfallhandbuch fehlte noch Ende 2023.
- **Wunschkind Klinik Wien, Juli 2026:** nur Leak-Seiten-Behauptung (TheGentlemen) [S], nicht verwenden.
- **Synnovis 2024** [V04]: Ausfall eines Dienstleisters (Labor) wirkt wie Eigenausfall; 1.710 Eingriffe und 10.152 Termine verschoben.

## 3. Meldewege und Sanktionen

- **DSGVO Art. 33:** Behörde unverzüglich, möglichst binnen 72 h ab Kenntnis (außer voraussichtlich kein Risiko); Verspätung begründen; Auftragsverarbeiter (externer IT-Dienstleister) meldet dem Verantwortlichen unverzüglich; Nachreichen in Stufen erlaubt; jede Verletzung dokumentieren (Abs. 5). [Art. 33](https://dsgvo-gesetz.de/art-33-dsgvo/) [V]. Art. 34: Betroffene bei hohem Risiko (nicht neu gelesen).
- **DSB Österreich, Entscheidung 04.09.2025:** Bußgeld wegen unterlassener Meldung. Kenntnis begann mit der ersten Hinweis-Mail, die eine Mitarbeiterin als Spam behandelte; DSB in CC ersetzt die Meldung nicht. [delegedata 04.11.2025](https://www.delegedata.de/2025/11/externe-spam-mail-zu-einer-sicherheitsluecke-oesterreichische-datenschutzbehoerde-verhaengt-bussgeld-gegen-unternehmen-wegen-unterlassener-meldung-einer-datenpanne/) [V]; Betrag nicht gefunden; kein Gesundheitsfall.
- **NISG 2026 § 34 (in Kraft 01.10.2026):** Frühwarnung 24 h, Meldung 72 h, Zwischenbericht auf Ersuchen, Abschlussbericht 1 Monat nach der 72-h-Meldung, an das CSIRT; bei Dienstbeeinträchtigung Empfänger informieren. Gilt nur für wesentliche/wichtige Einrichtungen. [RIS NOR40273895](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273895/NOR40273895.pdf) [V]. Klinik laut Annahme unter Schwelle: keine Pflicht; im Prozess als Prüfschritt „NISG-Einstufung“ führen.
- **Anzeige:** jede Polizeidienststelle; Meldestelle im C4 des Bundeskriminalamts. [BKA Ansprechstellen](https://www.bundeskanzleramt.gv.at/themen/cybersicherheit/ansprechstellen.html) [V]
- **Sanktionen nach Klinik-Ransomware (beide für mangelnde Sicherheit, nicht für späte Meldung):** belgisches Spital (Angriff 2021, 300.000 Betroffene), 200.000 €, 17.12.2024; u. a. fehlende DSFA und kohärente Sicherheitsrichtlinie, getrennter „Notfallplan“ reicht nicht. [Stibbe 27.01.2025](https://www.stibbe.com/publications-and-insights/belgian-data-protection-authority-fines-hospital-after-data-breach-for) [V]. Clínic: Sanktion ohne Geld (öffentliche Stelle) wegen fehlender Präventions-, Erkennungs- und Eindämmungsmaßnahmen und Risikoanalyse [V].
- **Späte Meldung, branchenfremd:** Booking.com 475.000 € (NL; 25 Tage bis Meldung). [KPMG Law 15.04.2021](https://kpmg-law.de/bussgeld-in-hoehe-von-475-000-euro-wegen-verspaeteter-meldung-eines-datenschutzvorfalls/) [V]
- **Kein Klinikfall mit Bußgeld allein wegen verspäteter Meldung gefunden.**

## 4. Zeitleiste für die Folie „Ransomware an einem OP-Tag“

Belegt = ein Fall zeigt diese Zeit/Reihenfolge; Annahme = Sollwert für die fiktive Klinik. Uhrzeiten selbst sind Setzung.

| Zeit | Schritt | Grundlage |
|---|---|---|
| Nacht (z. B. 01:00) | Verschlüsselung startet, unbemerkt | belegt: HSE 01:00; Bizet nachts. Einbruch oft Wochen früher (HSE 8 Wochen) |
| 06:30 (T0) | OP-Vorbereitung: PACS/KIS hängt, Erpressertext; Meldung an IT-Leitung | belegt: Neuss (Radiologie, früh morgens) |
| T+15 min | Isolation: Netztrennung, Fernwartungen sperren, nichts neu starten/löschen; externen Dienstleister alarmieren | Annahme (Reihenfolge); Fernwartung: Maria Hilf |
| T+30 min | Krisenstab, Abschaltentscheidung, Notbetrieb ausgerufen | belegt: Neuss ~30 min; HSE ~2 h von ersten Meldungen bis Incident-Prozess |
| T+45 min | Ärztliche Leitung entscheidet je OP: laufende sicher beenden, elektive verschieben, Dringende verlegen; Neuronavigation nur, wenn autark geprüft | Grundsatz belegt (Monica, Bizet); Zeitpunkt und Neuronavigation Annahme |
| T+1–2 h | Patienten anrufen; Papierbetrieb; Kommunikation über Mobiltelefon | belegt ohne Uhrzeit: Monica, HSE; Telefonieausfall: Bizet |
| T+2–4 h | Dienstleister/Forensik vor Ort; Anzeige | Annahme (HSE: IR-Firma ~10:30, ~8 h nach ersten Meldungen) |
| bis T+24 h | DSB-Erstmeldung (schrittweise); falls NISG-pflichtig Frühwarnung | HSE: DSB am selben Tag (belegt); 72 h Gesetz |
| ≤ 72 h | DSGVO-Meldung spätestens; Betroffene bei hohem Risiko | Gesetz |
| T+2–5 Tage | OP-Notbetrieb/reduziertes Programm aus sauberem Backup: erst Bildgebung und OP-Systeme | belegt: Clínic 70 % Tag 3, 100 % Tag 4; Monica 30 % Tag 2, 70 % Tag 7; Neuss Hochfahren Tag 5 |
| Woche 3–6 | Kern-IT normal, Nacherfassung Papier | belegt: Monica Akte Tag 23; Neuss 80 % nach ~6 Wochen |
| ≤ 1 Monat nach Meldung | Abschlussbericht, Lessons Learned, Pläne ändern | NISG-Frist als Maßstab (Annahme: freiwillig übernommen) |

**RTO-Befund:** In keinem recherchierten Verschlüsselungsfall mit Abschaltung ist eine Wiederherstellung der OP-IT in 4 h belegt (schnellste belegte Rückkehr zu 100 % OP: Clínic, ~4 Tage, Großhaus mit Behördenunterstützung). Die 4 h aus der BIA sind nur als **Frist bis zum funktionierenden Notbetrieb** (Papier, lokale Bildkopien, autarke Geräte) plausibel oder für Einzelausfälle ohne Kompromittierung; die Folie sollte „Notbetrieb ≤ 4 h“ und „Systemwiederherstellung: Tage bis Wochen“ trennen. Ebenso 24 h Verwaltung.

## Offene Lücken (und was sie schließt)
- Uhrzeiten Clínic, Düsseldorf (Erkennung/Abschaltung): Klinik-Pressemitteilungen bzw. Landtagsbericht NRW.
- AZ Monica: genaue Erkennungsuhrzeit (Suche nennt 06:32 [S]), Meldung an GBA, Abschlussbericht: Presse 2027.
- Clinique Bizet, Arztpraxis Klagenfurt: Dauer bis Wiederanlauf noch offen.
- DSB-Bußgeld 04.09.2025: Betrag (Volltext RIS/GDPRhub).
- Österreichischer Spitalsfall mit verschlüsselter Klinik-IT und abgesagten OPs: in den Suchen keiner gefunden (heißt nicht, dass es keinen gibt).
- DSGVO-Änderung „Digital Omnibus“ (hohes Risiko, 96 h) laut DSB-Newsletter 3/2025 nur Vorschlag [S]; Stand vor Abgabe nicht geprüft.

## Nicht zugänglich
- PwC-Bericht auf hse.ie: HTTP 404 (Webarchiv-Kopie genutzt; geschwärzte Fassung). Gelesen nur Zusammenfassung, Zeitleiste, Auswirkungen, Teile der Empfehlungen, nicht alle 157 Seiten.
- ORF 3311512: 404 (ersetzt durch ORF 3311723 und 3314504).

Faults: webtext für hse.ie-PDF und ORF 3311512 = HTTP 404; RIS-PDF mit curl+pdftotext statt webtext (liefert Roh-PDF).
## Folgerung fuer unseren Prozess
- **Jeder Alarm wird ein Ticket mit Eigentümer und Frist**; Entwarnung nur durch IT-Leitung nach Prüfung, nie allein durch Tool/Anbieter („geringes Risiko“). Antivirus/EDR auf Blockieren, nicht „monitor“ (HSE).
- **Niedrige Meldeschwelle, ein Meldeweg** (auch „komische Mail“): die 72 h laufen ab dem ersten Hinweis an irgendeine mitarbeitende Person (DSB 2025).
- **Abschalt-/Isolationsbefugnis vorab delegieren** (IT-Leitung bzw. Dienstleister, ohne auf die Geschäftsführung zu warten), Ziel ≤ 30 min bis Krisenstab (Neuss).
- **Swimlane-Gabel „Klinik zuerst“:** Ärztliche Leitung entscheidet parallel zur IT-Response über laufende/geplante OPs und Verlegung; BCM startet bei Isolation, nicht erst nach der Analyse.
- **Offline vorhalten:** Prioritätenliste der Systeme (Bildgebung zuerst), OP-Plan, Patienten- und Notfallkontakte, Papierformulare, Telefonie-Ersatz.
- **DRP:** Wiederanlauf erst, wenn Eintrittsweg geschlossen; Reihenfolge und Abhängigkeiten geübt; Nacherfassung als eigener Schritt. RTO 4 h = Notbetrieb, nicht Restore.
- **Meldebox mit Fristen und Rollen:** DSB ≤ 72 h (DSB-Beauftragte/r berät, Geschäftsführung verantwortet), Betroffene bei hohem Risiko, Anzeige C4/Polizei, NISG-Prüfschritt, Versicherer/Vertragspartner (Annahme); Dienstleistervertrag mit sofortiger Meldepflicht und Fernwartungsregeln.
- **Alles protokollieren (auch Nicht-Meldungen), Nachbereitung mit Abschlussbericht und jährliche Übung** (Neuss übte nicht; Belgien: unverbundene Dokumente genügen nicht).
