# Gruppenarbeit 5: Security Incident Prozess

Privatklinik Annabichl GmbH, Klagenfurt. Gruppe 1: Bleier, Bugelnig, Lugger, Mele, Schmickl. Abgabe laut Moodle: Dienstag, 19.01.2027, 23:50.

| Datei | Inhalt |
|---|---|
| [Security_Incident_Prozess.pptx](Security_Incident_Prozess.pptx) | Vier Folien, Flussdiagramm aus bearbeitbaren Formen, Quellen in den Sprechernotizen |
| [Security_Incident_Prozess.pdf](Security_Incident_Prozess.pdf) | Dieselben Folien als PDF |
| [praesentation/](praesentation) | Quelldateien des Claude-Artifacts „Privatklinik Annabichl – Security Incident Prozess“ |
| [reports/Security Incident Prozess Klinik.md](reports/Security%20Incident%20Prozess%20Klinik.md) | Recherchebericht zu Standards, Meldepflichten, Eskalation und echten Vorfällen |
| [research_notes/](research_notes) | Rohnotizen der Recherche mit Quellen und offenen Punkten |
| [Angabe_Gruppenarbeiten.pdf](Angabe_Gruppenarbeiten.pdf) | Angabe, GA5 auf Seite 10 |

## Der Ablauf

Folie 2 zeigt fünf Bahnen: Mitarbeitende, IT-Leitung mit Dienstleister, QM-Leitung, Ärztliche Leitung und Geschäftsführung. Alle melden an eine Nummer, die IT öffnet ein Ticket und prüft. Bestätigt sich der Vorfall, legt die QM-Leitung oder ihre Vertretung binnen 15 Minuten die Stufe fest, denn sie führt seit GA2 das ISMS. Die IT dämmt sofort ein und wartet nicht darauf. Bei einer Störung gibt der betroffene Fachbereich den Betrieb frei, ab Stufe 2 die Ärztliche Leitung.

Notbetrieb und Wiederanlauf sind zwei getrennte Aufgaben. Die Ärztliche Leitung hält mit dem Notbetrieb (BCM, Business Continuity Management) die Versorgung aufrecht, während die IT nach dem Disaster-Recovery-Plan (DRP) die Systeme wiederherstellt. Dokumentation und Meldepflichten laufen ab dem ersten Hinweis mit und stehen deshalb als durchgehende Balken unter dem Diagramm.

Die 4 h aus der BIA in [Gruppenarbeit 4](../ueb04) gelten für den Notbetrieb im OP. In keinem der recherchierten Verschlüsselungsfälle ist belegt, dass die OP-IT nach 4 h wieder lief. Die Wiederherstellung dauerte Tage bis Wochen.

## Warum drei Stufen

Mit jeder Stufe wechselt, wer entscheidet: bei einer Störung die IT-Leitung, im Notfall die QM-Leitung mit der Ärztlichen Leitung, in der Krise die Geschäftsführung. Eine vierte Stufe würde bei 36 Mitarbeitenden daran nichts ändern. Die Begriffe stammen aus dem BSI-Standard 200-4. Weil wir für Kliniken dieser Größe keine Vorlage mit Stufen und Alarmzeiten gefunden haben, sind die Zeiten (15 min, 1 h) unsere eigene Festlegung. Der Recherchebericht schlägt für Störungen den nächsten Werktag vor. Das haben wir verworfen, weil die QM-Leitung jede Stufe selbst festlegt.

## Meldepflichten

Ob gemeldet werden muss, hängt vom Ereignis ab und nicht von der Stufe.

| Meldung | Frist | Grundlage |
|---|---|---|
| Datenschutzbehörde, außer die Datenpanne führt voraussichtlich zu keinem Risiko | unverzüglich, möglichst binnen 72 h ab Kenntnis | DSGVO Art. 33 |
| Betroffene bei voraussichtlich hohem Risiko | unverzüglich | DSGVO Art. 34 |
| BASG und Hersteller bei einem schwerwiegenden Vorkommnis mit einem Medizinprodukt, über die Ärztliche Leitung (außer bei Gefahr im Verzug) | unverzüglich | MPG 2021 § 40 |
| IT-Dienstleister an die Klinik | unverzüglich | DSGVO Art. 33 Abs. 2 |
| Freiwillig: CERT.at oder Austrian HealthCERT | keine | NISG 2026 § 37 |
| Freiwillig: Strafanzeige | keine | StPO § 80 |

Jede Datenpanne kommt zusätzlich ins interne Verzeichnis (Art. 33 Abs. 5). Mit 36 Mitarbeitenden und rund 9 Mio. € Umsatz liegt die Klinik unter der Schwelle des NISG 2026, solange keine verbundenen Unternehmen dazukommen und kein Bescheid nach § 26 vorliegt.

## Ransomware am OP-Tag als Beispiel

Um 06:30 hängt das Bildarchiv, ein Erpressertext erscheint. Um 06:45 ist das Netz getrennt und alle sind alarmiert, um 07:00 tagt der Krisenstab. Spätestens um 10:30 steht der Notbetrieb. Die Uhrzeiten sind Annahmen, Reihenfolge und Dauer orientieren sich an Neuss 2016, Barcelona 2023 und Antwerpen 2026.

## Offen

- Die Datenschutzbehörde hat am 18.12.2026 eine Bekanntmachung zu Meldungen nach Art. 33 veröffentlicht. Ihre Seite war am 25.12.2026 nicht erreichbar, der Inhalt ist nicht geprüft.
- Ob das Austrian HealthCERT freiwillige Meldungen von Kliniken unter der Schwelle annimmt, ist nicht bestätigt.
- ISO/IEC 27035 haben wir nur in der Vorschau gelesen. Verwendet sind daraus die Phasen.

Alle Quellen mit Links stehen im [Recherchebericht](reports/Security%20Incident%20Prozess%20Klinik.md).
