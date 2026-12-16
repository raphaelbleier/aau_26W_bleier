# Gruppenarbeit 5: Security Incident Prozess

Privatklinik Annabichl GmbH, Klagenfurt (Gruppe 1). Abgabe laut Moodle: Dienstag, 19. Jänner 2027, 23:50 Uhr.

[PowerPoint (2 Folien)](Security_Incident_Prozess.pptx) · [PDF zur Ansicht](Security_Incident_Prozess.pdf) · [Angabe auf Moodle](https://moodle.aau.at/mod/resource/view.php?id=1545711), Folie 10

## Warum der Ablauf so aufgebaut ist

Ein Alarm ist noch kein bestätigter Vorfall. Deshalb legt der IT-Bereitschaftsdienst zuerst einen Fall an und prüft, welche Systeme, Daten und Klinikbereiche betroffen sind. Wenn ein Befund fehlt, die OP-Planung ausfällt oder Patientendaten offengelegt sein könnten, wartet die Klinik bei akuter Gefahr nicht auf die abgeschlossene Ursachenanalyse. Die ärztliche Leitung schützt den laufenden Betrieb, während die IT den Vorfall eingrenzt.

BCM (Business Continuity Management) und DRP (Disaster Recovery Plan) haben unterschiedliche Aufgaben: Der klinische Notbetrieb hält die Versorgung aufrecht, etwa mit freigegebenen Papierabläufen oder einer Verlegung. Der IT-Wiederanlauf folgt dem DRP, wenn eine reguläre Behebung nicht reicht. Aus der BIA in [Gruppenarbeit 4](../ueb04) übernehmen wir für Neurochirurgie und OP ein Wiederanlaufziel von 4 h, für Patientenadministration und Abrechnung 24 h. Das sind Ziele für die Planung, keine Wartezeiten: Ist die Patientensicherheit gefährdet, eskalieren wir sofort. Vor dem Normalbetrieb prüfen die IT und der betroffene Fachbereich Funktion und Datenintegrität, gleichen im Notbetrieb entstandene Unterlagen ab und geben den Betrieb frei. Schlägt die Prüfung fehl, bleibt der Notbetrieb aktiv und die IT bessert nach. Im Abschlussbericht halten wir fest, wer welche Maßnahme bis wann umsetzt und welche Erkenntnisse in die nächste Notfallübung einfließen.

## Externe Meldungen

Die Meldeprüfung läuft schon während der Eindämmung. Die Geschäftsführung verantwortet die Datenschutzmeldung für die Klinik; der Datenschutzbeauftragte unterstützt die Risikobewertung. Eine Datenschutzverletzung ist nicht nur ein Datenabfluss. Auch Patientendaten, die durch einen Vorfall verloren gehen oder nicht mehr verfügbar sind, können eine Datenschutzverletzung darstellen. Die Klinik dokumentiert jede solche Verletzung einschließlich Folgen und Abhilfe, auch wenn sie nicht extern gemeldet wird. Bei einer verspäteten Meldung an die Datenschutzbehörde begründet sie die Verzögerung; fehlende Angaben kann sie schrittweise nachreichen. Die Benachrichtigung Betroffener bei voraussichtlich hohem Risiko steht unter den Ausnahmen in Art. 34 Abs. 3 DSGVO.

Für die fiktive Klinik gehen wir wie in der BIA von 36 Beschäftigten und rund 9 Mio. € Jahresumsatz aus. Wir setzen voraus, dass keine hinzuzurechnenden Partner- oder verbundenen Unternehmen und kein Einstufungsbescheid vorliegen. Damit ist die Klinik im Modell weder wichtige noch wesentliche Einrichtung nach NISG 2026 und hat keine Pflichtmeldung nach § 34. Für Einrichtungen außerhalb des Anwendungsbereichs nennt § 37 Abs. 2 die freiwillige Meldung an das nationale Computer-Notfallteam (CSIRT). Bei einer späteren Einstufung wären erhebliche Vorfälle im Gesundheitssektor an das Austrian HealthCERT zu melden. Auch für das RKEG nehmen wir an, dass keine Einstufung als kritische Einrichtung vorliegt. Vertragliche Meldewege (etwa laut Dienstleistervertrag) prüft die Geschäftsführung im Einzelfall.

## Drei Fälle zum Durchspielen

- Fehlalarm: Eine geplante Wartung löst einen Alarm aus. Die IT bestätigt die Wartung anhand des Freigabetickets, dokumentiert den Grund und schließt den Fall.
- OP-Ausfall: Bilddaten im OP sind nicht abrufbar. Die IT informiert den Informationssicherheitsbeauftragten und die ärztliche Leitung sofort. Der OP startet bei Bedarf den klinischen Notbetrieb, die IT den Wiederanlaufplan. Der Datenschutzbeauftragte prüft parallel, ob der Verlust der Verfügbarkeit eine meldepflichtige Datenschutzverletzung darstellt. Erst nach klinischer und technischer Freigabe endet der Notbetrieb.
- Neuronavigation: Ein Sicherheitsvorfall führt zu einem schwerwiegenden Vorkommnis am Medizinprodukt. Der OP verwendet das betroffene Gerät nicht weiter und schaltet Medizintechnik und ärztliche Leitung ein. Die Meldung an das BASG und die Information des Herstellers laufen parallel zur technischen Bearbeitung. Ein möglicher Patientendatenbezug wird getrennt geprüft.

## Quellen

- Moodle: [Gruppenarbeiten](https://moodle.aau.at/mod/resource/view.php?id=1545711), Folie 10; [Informationssicherheitsmanagement](https://moodle.aau.at/mod/resource/view.php?id=1545691), Abschnitt „Management von Informationssicherheitsvorfällen“ (u. a. Sechs-Phasen-Modell und Einbindung von BCM/DRP).
- DSGVO, [Art. 4 Z 12](https://dsgvo-gesetz.de/art-4-dsgvo/), [Art. 33](https://dsgvo-gesetz.de/art-33-dsgvo/) und [Art. 34](https://dsgvo-gesetz.de/art-34-dsgvo/).
- [BGBl. I Nr. 94/2025](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_94/BGBLA_2025_I_94.html): NISG 2026 §§ 24–26, 34 und 37; GTelG 2012 § 8a.
- [BGBl. I Nr. 122/2021](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2021_I_122/BGBLA_2021_I_122.html): Medizinproduktegesetz 2021 § 40.
- [BGBl. I Nr. 60/2025](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_60/BGBLA_2025_I_60.html): RKEG §§ 11 und 17.
