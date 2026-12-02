# Gruppenarbeit 4: Business Impact Analyse

Privatklinik Annabichl GmbH, Klagenfurt. Gruppe 1. Abgabe laut Moodle: Dienstag, 08.12.2026, 23:59.

In der [Arbeitsmappe](BIA_Annabichl.xlsx) stehen zwei Abteilungen: Neurochirurgie und OP sowie Patientenadministration und Abrechnung. Die sechs Auswirkungen stehen links. Die Spalten unterscheiden, ob die gesamte IT ausfällt, ob Daten nicht mehr wiederherstellbar sind, ob jemand interne Dokumente ohne Berechtigung einsehen kann oder ob Daten unbemerkt verändert werden. Beim Ausfall und beim Datenverlust unterscheide ich 4 h, 24 h, 72 h und eine Woche. Die Bewertungen sind Annahmen für das fiktive Unternehmen, keine Messwerte.

## Bewertung und Ziele

Eine 1 oder 2 steht für geringe, 3 für mittlere, 4 für hohe und 5 für sehr hohe Auswirkungen. Die Vorlage gewichtet jede 3 mit drei Punkten, jede 4 mit neun Punkten und jede 5 mit 18 Punkten. Unter drei Punkten bleibt die Gesamtauswirkung gering. Ab 3, 9 bzw. 18 Punkten springt sie auf mittel, hoch bzw. sehr hoch. Für die CI-Sensitivität zählt die höhere der beiden Gesamtauswirkungen aus Vertraulichkeit und Integrität. Die Formeln stehen in der Mappe.

In der Neurochirurgie kann der Papierbetrieb einen kurzen Ausfall überbrücken. Er ersetzt aber weder den Zugriff auf Bilddaten und Befunde noch den Abgleich der OP-Dokumentation. Nach 24 Stunden steigt die Auswirkung auf sehr hoch. Deshalb setze ich die Wiederherstellung des klinischen Prozesses auf spätestens vier Stunden an. Vier Stunden verlorene OP-Einträge oder Medikationsänderungen sind bereits kritisch; der Datenverlust muss also unter vier Stunden bleiben. Gezählt wird das Alter des letzten geprüften und tatsächlich wiederherstellbaren Stands, nicht der geplante Abstand der Backups.

In der Administration geht das länger. Sie kann Aufnahmen zunächst auf Papier erfassen und Rechnungen nachziehen, solange die Zahl der offenen Fälle überschaubar bleibt und die Belege später noch eindeutig zugeordnet werden können. Nach drei Tagen wird der Rückstand zu groß. Das Ziel ist deshalb ein Wiederanlauf innerhalb von 24 Stunden und weniger als 24 Stunden Datenverlust. Sobald fehlende Daten die Behandlung betreffen, gilt das strengere klinische Ziel. Bei fehlerhaften Daten genügt es in keiner der beiden Abteilungen, die Systeme wieder einzuschalten. Zuerst braucht es einen geprüften Datenstand und einen Abgleich mit den Papieraufzeichnungen.

Die Angabe steht auf Seite 9 von „Gruppenarbeiten.pdf“ in Moodle. Aufbau und Punktestufen orientieren sich an „BIA_V0.0.xlsx“. Ansprechpartner sind Funktionen, da es sich um ein fiktives Unternehmen handelt.
