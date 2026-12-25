# Standards zum Security-Incident-Prozess (Stand 25.12.2026; BSI 200-4: Ausgabe 2023)

Alle Quellen am 25.12.2026 abgerufen. "Belegt" = Text selbst gelesen; "Folgerung" = meine Ableitung, keine Normaussage.

Quellen:
- [N3] NIST SP 800-61r3 (April 2025): https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r3.pdf
- [N2] NIST SP 800-61r2 (2012, durch r3 abgelöst): https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-61r2.pdf
- [I1] ISO/IEC 27035-1:2023, Vorschau (bis Abschnitt 4.5): https://cdn.standards.iteh.ai/samples/78973/38e0e742e02741ba856510f74aa9f23b/ISO-IEC-27035-1-2023.pdf
- [I2] ISO/IEC 27035-2:2023, Vorschau (nur Inhaltsverzeichnis u. Anfang): https://cdn.standards.iteh.ai/samples/78974/b94b42f6e6c84e70ad0c62f24a960698/ISO-IEC-27035-2-2023.pdf
- [A] ISO/IEC 27001:2022, Anhang A (Kopie auf Drittseite, kein offizieller Bezug): https://www.exactls.com/wp-content/uploads/2025/02/ISO_IEC-270012022-ed.3.pdf
- [D] BSI IT-Grundschutz-Kompendium, DER.2.1, Edition 2023: https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/IT-GS-Kompendium_Einzel_PDFs_2023/05_DER_Detektion_und_Reaktion/DER_2_1_Behandlung_von_Sicherheitsvorfaellen_Edition_2023.pdf?__blob=publicationFile
- [B] BSI-Standard 200-4 Business Continuity Management: https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Grundschutz/BSI_Standards/standard_200_4.pdf?__blob=publicationFile
- [S] SANS/P. Kral, Incident Handler's Handbook (21.02.2012), nur Abstract-Seite: https://www.sans.org/white-papers/33901

## 1 Phasenmodelle

| Standard | Phasen | Beleg |
|---|---|---|
| NIST r2 | Preparation; Detection & Analysis; Containment, Eradication & Recovery; Post-Incident Activity (Kreis) | [N3] 2.1, Abb. 1, Tab. 1; [N2] Kap. 3 |
| NIST r3 | kein eigener Kreislauf mehr: CSF 2.0. Vorbereitung = Govern/Identify/Protect (nicht Teil der Response); Response = Detect, Respond, Recover; laufende Verbesserung = ID.IM | [N3] 2.1, Abb. 2, Tab. 1 |
| ISO 27035-1 | Plan and prepare; Detect and report; Assess and decide; Respond; Learn lessons (5 Phasen) | [I1] Inhaltsverzeichnis 5.2-5.6 (Phasentexte nicht in Vorschau) |
| SANS PICERL | Preparation, Identification, Containment, Eradication, Recovery, Lessons Learned | [S] Abstract bestätigt "six phases"; Namen nur aus Sekundärquellen, z.B. https://www.sentinelone.com/cybersecurity-101/cybersecurity/sans-incident-response/ (nur Suchtreffer) |
| BSI DER.2.1 | keine Phasen, 22 Anforderungen (A1-A22) | [D] Kap. 3 |
| BSI 200-4 | Detektion/Meldung, Einstufung/Entscheidung, Alarmierung BAO, Sofortmaßnahmen, Wiederanlauf, Notbetrieb, Wiederherstellung, Deeskalation, Nacharbeiten, Analyse | [B] 2.3, 5.2-5.9 |

- r3 ausdrücklich: Organisationen sollen das Modell nehmen, das ihnen passt; Lessons Learned sofort teilen, nicht erst nach der Recovery [N3] 2.1.
- r3 Entscheidungspunkte: DE.AE-08 Incident wird ausgerufen, wenn Kriterien erfüllt; RS.MA-02 Triage/Validierung; RS.MA-03 Kategorie und Priorität (nicht first-come-first-served, R1 zu RS.MA); RS.MA-04 Eskalation (mehr Ressourcen) vs. Elevation (höhere Führungsebene); RS.MA-05 Kriterien für Start der Recovery; RC.RP-06 Ende der Recovery nach Kriterien [N3] Tab. Respond/Recover.
- r3 Rollen: Leadership (entscheidet über einschneidende Maßnahmen wie Abschalten kritischer Dienste), Incident Handler (intern, Vertragspartner/externer Dienstleister oder Abruf) [N3] 2.2.
- ISO-Rollen: Incident Management Team (Leitung des Managements), Incident Response Team, Incident Coordinator, Point of Contact [I1] 3.1.1-3.1.3, 3.1.10.

## 2 ISO/IEC 27001:2022 Anhang A (sinngemäß, [A] Tabelle A.1)
- 5.24 Incident-Management planen: Prozesse, Rollen, Verantwortungen festlegen und kommunizieren.
- 5.25 Ereignisse bewerten und entscheiden, ob Incident.
- 5.26 Auf Incidents nach dokumentierten Verfahren reagieren.
- 5.27 Aus Incidents lernen, Controls verbessern.
- 5.28 Verfahren für Identifikation, Sammlung, Erfassung, Bewahrung von Beweisen.
- 5.29 Informationssicherheit während einer Störung aufrechterhalten (planen).
- 5.30 ICT-Readiness anhand der BC-Ziele planen, umsetzen, pflegen, testen.
- 6.8 Meldekanal, über den Personal beobachtete/vermutete Ereignisse rechtzeitig meldet.

## 3 BSI DER.2.1 ([D]; B = MUSS-Basis, S = Standard, H = erhöhter Schutzbedarf; Modalverben je Satz können abweichen)
- A1 (B) Sicherheitsvorfall definieren, von Störungen abgrenzen; Schwellen nach Schutzbedarf.
- A2 (B) Richtlinie, von Institutionsleitung verabschiedet, mit IT-Betrieb abgestimmt; Schnittstelle Notfallmanagement.
- A3 (B) Verantwortliche und Ansprechpersonen; wer über Forensik entscheidet.
- A4 (B) Betroffene intern/extern zeitnah informieren; DSB, Betriebsrat, Recht prüfen; behördliche Meldepflichten beachten.
- A5 (B) Eingrenzen, Ursache finden, Maßnahmen wählen; Freigabe durch Leitung IT-Betrieb vor Umsetzung; Liste interner/externer Fachleute, sichere Kommunikation.
- A6 (B) Wiederherstellung: Komponenten vom Netz, Daten sichern, saubere Quellen/Backups, Zugangsdaten ändern, Funktionstests mit Benutzern, Überwachung.
- A7 (S) Vorgehensweise, von Leitung in Kraft gesetzt. A8 (S) Vorfallteam vorab benannt.
- A9 (S) **Meldewege**, zentrale Anlaufstelle; Kommunikations-/Kontaktstrategie: wer wird informiert, durch wen, Reihenfolge, wer spricht mit Dritten.
- A10 (S) parallel zur Ursachenanalyse entscheiden: eindämmen oder aufklären. A11 (S) einheitliche Einstufung. A12 (S) Schnittstellen Störungsbehebung / Notfall- / Sicherheitsmanagement. A13 (S) Abstimmung mit Notfallmanagement.
- A14 (S) **Eskalationsstrategie**: wer, auf welchem Weg, bei welcher Art, wann; welche Maßnahmen; Werkzeuge auch im Notfall verfügbar; üben.
- A15 (S) Service Desk schulen.
- A16 (S) **Dokumentation**: alle Aktionen mit Zeitpunkt und Protokolldaten, vertraulich; vor Abschluss im System erfasst.
- A17 (S) **Nachbereitung** (Erkennungs-/Behebungsdauer, Meldewege, Wirksamkeit); Institutionsleitung jährlich, bei Sofortbedarf umgehend (MUSS).
- A18 (S) Prozesse weiterentwickeln, Beteiligte berichten.
- A19 (H) **Prioritäten** vorab, von Leitung genehmigt. A20 (H) dedizierte Meldestelle, auch außerhalb der Arbeitszeit. A21 (H) Expertenteam. A22 (H) Wirksamkeit prüfen, Übungen, Kennzahlen (z.B. Zeit Erstmeldung bis Bestätigung).
- [D] 1.3: Die Entscheidung, ob ein **Notfall** vorliegt, wird in diesem Baustein getroffen; das Notfallmanagement selbst steht in DER.4.

## 4 Dokumentation: was, wer, wann
| Was | Wer | Wann | Beleg |
|---|---|---|---|
| Ereignismeldung: Zeit, Ort, Melder, Betroffenes, mögliche Ursache, Sofortmaßnahmen, Auswirkung; Fakten von Vermutung trennen | Meldestelle | Erstmeldung | [B] 5.2.1 |
| Entscheidung Störung/Notfall/Krise: Zeit, Auswirkung, Begründung, Beteiligte | zentrale Entscheidungsinstanz | bei Einstufung | [B] 5.2.2 |
| Logbuch nur mit Fakten | Incident-Response-Team | sofort ab Verdacht | [N2] 3.2.5 Incident Documentation |
| Erhebungen und Maßnahmen, Integrität/Herkunft gewahrt, Zugriff beschränkt | Incident Handler; Incident Lead oft für Schutz zuständig | laufend | [N3] RS.AN-06 |
| Beweise inkl. Chain of Custody (je Übergabe Unterschriften) | wer sichert/übernimmt | bei Sicherung | [N3] RS.AN-07; [N2] 3.3.2; [A] 5.28 |
| Aktionen mit Zeitpunkten, Protokolldaten | Bearbeiter | vor Schließen | [D] A16 |
| Stabsprotokoll: Meldungen, Ereignisse, Beschlüsse, Ort/Zeit/Status, Anwesenheit, Entscheidungsgrundlage | Rolle Protokollierung | während BAO | [B] 5.4 (Grundsätze), 5.5.4 |
| Abschlussbericht (after-action) | - | Erklärung Recovery-Ende | [N3] RC.RP-06 |
| Lessons-Learned-Sitzung | alle Beteiligten | "within several days" nach Ende, v.a. bei großen Incidents | [N2] 3.4.1 |
| Analyse der Bewältigung; zeitnah plus zweite mit Abstand (Empfehlung) | BCB (BC-Beauftragte) | nach Notfall/Krise | [B] 5.9 |

- ISO 27035-1 sieht vier Dokumenttypen vor: event report, incident management log, incident report, incident register [I1] Inhaltsverzeichnis 4.7.2-4.7.5 (Inhalte nicht gelesen).

## 5 Übergabe an BCM / DRP
Belegt:
- Störung = im Normalbetrieb (AAO, allgemeine Aufbauorganisation) behebbar; kann zum Notfall eskalieren, wenn nicht in angemessener Zeit behoben. Notfall kann schon bei drohender Unterbrechung ausgerufen werden. Krise: keine passenden Notfallpläne [B] 2.1.
- Meldestelle macht Ersteinschätzung (Ja/Nein-Fragen), meldet Notfallpotenzial an **zentrale Entscheidungsinstanz** (geschult, erfahren, befugt; häufig Stabsleitung oder BCB). Diese entscheidet; bei Notfall Alarmierung der BAO (besondere Aufbauorganisation = Notfallstab); Stab bestätigt oder deeskaliert. "Lieber zu viel melden" [B] 2.3, 5.2.1-5.2.3.
- Bei Störung bleibt die Entscheidungsinstanz über den Verlauf informiert [B] 5.2.2.
- Abfolge: Sofortmaßnahmen (Leib und Leben zuerst, ggf. schon vor der Eskalation), Wiederanlauf in den Notbetrieb, Geschäftsfortführung, Wiederherstellung parallel dazu (durch Fachbereiche, nicht Teil der BAO), Deeskalation, Nacharbeiten (z.B. Daten vom Ersatzsystem zurückführen) [B] 2.3, 5.3, 5.8.
- **Ende**: Stab erklärt und kommuniziert die Deeskalation. Kriterien: Ursache beseitigt, Schaden eingedämmt, BAO nicht mehr nötig [B] 2.3; Leitfragen: Rest in AAO lösbar, keine Verschärfung beim Zurückführen, Kommunikation wieder über AAO [B] 5.8. Deeskalation ist nicht gleich Normalbetrieb.
- ITSCM (IT-Seite, entspricht dem DRP): stellt Wiederanlauf der IT innerhalb der BCM-Vorgaben sicher; nicht jeder Major Incident/IT-Notfall ist ein BCM-Notfall; Schnittstellen, gemeinsame Alarmierungswege und keine doppelten Stäbe [B] 2.4.2.
- IR startet bei Bedarf BC- und DR-Pläne [N3] RS.MA-01 R3; Recovery-Kriterien inkl. Störwirkung der Recovery selbst [N3] RS.MA-05; Backups vor Rückspielen prüfen, kritische Funktionen in richtiger Reihenfolge, Systemverantwortliche bestätigen [N3] RC.RP-03 bis -05; BC- und IR-Pläne synchronisieren [N3] ID.IM-04 R1.
- ISO: Eskalation zu Krisen-/BC-Management; Verantwortung geht rasch hinüber und nach Krisenbewältigung zurück, damit der Incident vollständig abgeschlossen wird [I1] 4.2 d.

Folgerung:
- BCM (klinischer Notbetrieb) und DRP (IT-Wiederherstellung) sind zwei getrennte, parallele Zweige. DRP braucht nicht zwingend BCM (redundanter Ausfall), BCM nicht zwingend DRP (z.B. reiner Vertraulichkeitsvorfall braucht keines von beiden).
- Kein Standard nennt eine Zeitschwelle. Sinnvoll: BCM auslösen, sobald absehbar ist, dass RTO 4 h (OP) bzw. 24 h (Verwaltung) nicht gehalten wird oder Patientensicherheit betroffen ist; nicht erst bei Ablauf der RTO.

## 6 Parallele Aktivitäten
- Dokumentation: ab erstem Verdacht durchgehend, keine eigene Schlussphase [N2] 3.2; [N3] RS.AN-06; [B] 5.4.
- Meldung/Kommunikation: in r3 eigene Kategorie RS.CO innerhalb Respond (Koordination, Benachrichtigung, Öffentlichkeit, Informationsaustausch), in Recovery als RC.CO fortgesetzt; RS.CO-02 verlangt gesetzliche Meldungen und festgelegte Zeitpunkte [N3].
- BSI: Sofortmeldung an Regulator kann Sofortmaßnahme sein [B] 2.3/5.3; Notfall-/Krisenkommunikation läuft während der ganzen Bewältigung [B] 2.3; Eindämmen vs. Aufklären parallel zur Analyse [D] A10.
- BSI: Schritte überschneiden sich, Sofortmaßnahmen und Alarmierung auch in umgekehrter Reihenfolge [B] 2.3.
- Folgerung: im Swimlane Dokumentation, Meldepflichten und Kommunikation als durchgehende Balken/Lane, nicht als Kettenglieder.

## Offene Lücken (womit zu schließen)
- Phasentexte ISO 27035-1 Kap. 4.6-5.6 und 27035-2 Kap. 6 (Plan, Klassifizierungsskala 6.5, Formulare 6.6): Volltext kaufen oder über Uni-Bibliothek/Austrian Standards.
- SANS-Phasennamen an Primärquelle: Handbook-PDF von der Abstract-Seite laden (nicht gemacht).
- BSI DER.4 nicht gelesen; ob DER.2.1 Edition 2023 im Dez. 2026 noch die gültige Fassung ist (Umstellung Grundschutz++) nicht geprüft.
- Meldepflichten selbst (DSGVO Art. 33/34, Gesundheits-/Medizinprodukterecht) waren nicht Teil dieser Recherche; primär an EUR-Lex/RIS belegen. NISG 2026 laut Vorgabe nicht anwendbar.
- ISO 22301 und CISM-Material nicht gelesen.

## Nicht zugänglich
- ISO-Volltexte (kostenpflichtig); ANSI-Vorschau 27035-1 lieferte HTML statt PDF.
- SANS-Poster https://www.sans.org/media/score/504-incident-response-cycle.pdf: PDF ohne Textebene; Poster-Webseite HTTP 404.

Faults: webtext liefert bei PDF-URLs rohe PDF-Bytes; mit curl + pdftotext umgangen.

## Folgerung fuer unseren Prozess
- Phasen (ISO-Gerüst, deckt 27001 ab): 0 Vorbereitung (außerhalb des Flusses) - 1 Erkennen & Melden (6.8) - 2 Bewerten & Entscheiden (5.25) - 3 Eindämmen & Beseitigen (5.26) - 4 Wiederherstellen - 5 Abschluss & Lernen (5.27), mit Rückpfeil.
- Entscheidungsrauten: (a) Sicherheitsvorfall? sonst Störung an IT; (b) Priorität inkl. Patientensicherheit/OP; (c) personenbezogene Daten/Meldepflicht?; (d) Notfall (BCM)?; (e) IT-Wiederherstellung (DRP) nötig?; (f) Deeskalationskriterien erfüllt?
- Rollen (Vorschlag): alle melden an eine Meldestelle mit Rufbereitschaft (IT/Dienstleister); QM-Leitung = Incident-Koordination und Protokoll bis Stabsbildung; IT-Leitung = Freigabe der Maßnahmen (DER.2.1.A5); DSB = Meldepflichtprüfung; GF = Außenkommunikation, einschneidende Entscheidungen.
- Notfall ausrufen: Ärztliche Leitung für klinischen Notbetrieb zusammen mit Geschäftsführung, mit Stellvertretung; genau eine Entscheidungsinstanz benennen (BSI 5.2.2), nachts/Wochenende erreichbar.
- DRP als eigener Zweig (IT-Leitung + Dienstleister): Backups prüfen, Reihenfolge PACS/KIS/Neuronavigation vor Verwaltung, Abnahme durch Fachanwender.
- Durchgehende Balken: Protokoll/Beweissicherung, Meldungen (Fristen ab Kenntnis), Kommunikation.
- Ende Notbetrieb: Ursache beseitigt, Schaden eingedämmt, Stab nicht mehr nötig, klinische Funktionstests ok; Stab erklärt Deeskalation; danach Nacherfassung (Papierdaten ins KIS/PACS).
- Abschluss: Abschlussbericht, Lessons Learned binnen weniger Tage, Maßnahmen ins ISMS, GF informieren (sofort bei Handlungsbedarf, sonst jährlich).
