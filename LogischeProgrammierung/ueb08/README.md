# Preparation for Minitest 2

Drei Aufgaben aus dem Tutorium: zwei zu Bottom-up-Grounding, eine zu Safety. Das ist zum Üben. Im Moodle-Ordner steht keine Abgabefrist.

Bei Grounding 1 nehme ich für jede Runde nur die Köpfe aus der vorherigen Runde. Auch wenn ein Kopf schon vorkommt, kann noch eine Regel mit einem anderen Körper dazukommen. In Grounding 2 gilt die Obergrenze pro Wahl: Das globale X aus `a(X)` hält fest, welche Paare zusammengehören, damit man die Picks aus verschiedenen Wahlen nicht versehentlich zusammenzählt. Möglich heißt noch nicht wahr.

Bei Safety 1 brauchen die Wahl und die Regeln für Konflikte und Endzeiten keine Änderung. `elective` bekommt seine Domäne aus `course(C)`. Für `room_usage` steht `room(R)` außerhalb des Aggregats. Damit liefert die Regel auch für einen leeren Raum eine Null.

[Lösung](loesung_blatt08.pdf) · [Erklärung](erklaerung_blatt08.pdf)
