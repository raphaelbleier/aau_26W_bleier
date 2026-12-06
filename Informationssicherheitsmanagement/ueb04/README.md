# Gruppenarbeit 4: Business Impact Analyse

Privatklinik Annabichl GmbH, Klagenfurt. Gruppe 1: Bleier, Bugelnig, Lugger, Mele, Schmickl. Abgabe laut Moodle: Dienstag, 08.12.2026, 23:59.

| Datei | Inhalt |
|---|---|
| [BIA_Annabichl.xlsx](BIA_Annabichl.xlsx) | Abgabeversion: Moodle-Vorlage BIA_V0.0 befüllt, alle Formeln der Vorlage unverändert, dazu das Blatt „Kontext und Quellen“ |
| [Gruppenarbeit4_Business_Impact_Analyse.pdf](Gruppenarbeit4_Business_Impact_Analyse.pdf) | Die fünf Folien als PDF (Export des Artifacts) |
| [praesentation/](praesentation) | Quelldateien der fünf Folien (Claude-Artifact „Privatklinik Annabichl – Business Impact Analyse“), Quellen in den Sprechernotizen |
| [reports/BIA Kontext Österreich EU.md](reports/BIA%20Kontext%20%C3%96sterreich%20EU.md) | Recherchebericht zum nationalen und internationalen Rahmen |
| [research_notes/](research_notes) | Rohnotizen der Recherche mit Quellen, dazu `verifikation_*.md`: jede Zahl gegen Primärquelle geprüft (06.12.2026) |
| [Angabe_Gruppenarbeiten.pdf](Angabe_Gruppenarbeiten.pdf) | Angabe, GA4 auf Seite 9 |

## Was bewertet wird

Die Angabe erlaubt zwei Abteilungen: Neurochirurgie und OP sowie Patientenadministration und Abrechnung. IT und Medizintechnik (PACS, KIS, Neuronavigation) sind keine eigene Abteilung, sie stecken als Abhängigkeit in der Bewertung des OP. Vier Szenarien: Ausfall der gesamten IT (4 h, 24 h, 72 h, 1 Woche), Ausfall des Backups mit Datenverlust (gleiche Stufen), Offenlegung interner Dokumente und Manipulation durch einen Hacker. Je Szenario bewerten wir Reputation, Markt, Finanzen, Governance, Recht und Personen. Die Vorlage lässt nur Werte von 2 bis 5 zu.

Die Vorlage rechnet selbst: Jede 3 zählt 3 Punkte, jede 4 zählt 9, jede 5 zählt 18. Ab 3 Punkten ist die Gesamtauswirkung mittel, ab 9 hoch, ab 18 sehr hoch. Ist die Auswirkung schon bei 4 h Ausfall hoch, gilt RTO 4 h; der RPO ist die erste Verlustdauer mit hoher Auswirkung; die CI-Sensitivität ist die höhere Stufe aus Vertraulichkeit und Integrität.

## Ergebnis

| Abteilung | Bewertung | RTO | RPO | CI-Sensitivität |
|---|---|---|---|---|
| Neurochirurgie und OP | sehr hoch | 4 h | < 4 h | sehr hoch |
| Patientenadministration und Abrechnung | hoch | 24 h | < 24 h | sehr hoch |

Im OP treiben die Personen die Bewertung. Die Navigation braucht das MRT vom Vortag (GA1), ohne Bilder, Befunde und Medikation sind Patienten schon nach vier Stunden gefährdet. In der Verwaltung sind es Finanzen und Recht: Ohne Aufnahme startet das OP-Programm des nächsten Tages nicht, und verlorene Personendaten sind selbst eine meldepflichtige Datenschutzverletzung (DSGVO Art. 4 Z 12, Art. 33). Vertraulichkeit und Integrität sind in beiden Abteilungen sehr hoch, weil auch die Abrechnung Diagnosecodes hält (Klasse 4 aus GA3).

## Nationaler und internationaler Rahmen

Bei der letzten Abgabe fehlte der internationale Kontext. Deshalb steht er diesmal in jeder Begründung und auf einem eigenen Blatt.

- EU: NIS2 Art. 21 (Backup, Disaster Recovery) und Art. 23 (Meldung 24 h, 72 h, ein Monat), DSGVO Art. 9, 32 bis 34 und 83, EHDS ab 26.3.2027, EU-Aktionsplan für Krankenhäuser vom 15.1.2025, MDR für die Medizingeräte.
- Österreich: NISG 2026, in Kraft seit 1.10.2026. Mit 36 Mitarbeitenden und rund 9 Mio. € Umsatz liegt die Klinik unter der Schwelle von § 25 und nimmt das Gesetz freiwillig als Maßstab. Dazu DSG, BAO § 132, PRIKRAF-G und RKEG.
- Kärnten: K-KAO § 34 (Krankengeschichte 30 Jahre), ÄrzteG §§ 51 und 54. Lokaler Vorfall: Land Kärnten 2022 (BlackCat).
- Vorfälle als Beleg für die Stufen: Neuss 2016, Düsseldorf 2020, HSE Irland 2021, Vastaamo 2020, Barcelona 2023, Synnovis London 2024, Change Healthcare 2024, AZ Monica Antwerpen 2026, dazu die Mortalitätsstudie der University of Minnesota (Neprash, McGlave, Nikpay, AEJ: Economic Policy 2026).

Die Bewertungen sind Annahmen für ein fiktives Unternehmen, keine Messwerte. Ansprechpartner sind Funktionen.
