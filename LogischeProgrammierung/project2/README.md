# Project 2: Seating plan

ASP-Encoding für optimale Sitzpläne bei Prüfungen, aus der LV 621.315. Studenten und Supervisors kommen in einen rechteckigen Hörsaal. Schummeln kann, wer nicht direkt neben einem Supervisor sitzt (auch diagonal) und links, rechts oder in der Reihe davor jemanden mit besserer erwarteter Note hat. Im Modus `check` wird die Zahl dieser Studenten minimiert, im Modus `cheat` maximiert. Die Angabe liegt in Moodle (project02.pdf), das Framework mit vierzehn Beispielinstanzen als seating.zip.

Abgabe: Dienstag, 26. Jänner 2027 über Moodle, die Präsentation ist am 27. Jänner. Der Zwischenstand war am 16. Dezember 2026 nach der Kurs-Session fällig.

## Die Lösung

[seating.lp](seating.lp) behält die Struktur und die Task-Beschreibungen vom Template, darunter steht jeweils unser Code:

1. Zwei Choice Rules setzen jeden Studenten auf genau einen Platz und die Supervisors auf genau N Plätze. Constraints verbieten doppelt belegte Plätze und Supervisors mit Manhattan-Distanz unter 3.
2. `observed(X,Y)` sind alle Plätze rund um einen Supervisor, über `observe/2` aus dem Template.
3. `improves(X,Y)` vergleicht nicht jedes Studentenpaar. `below(X,Y,G)` sagt, dass auf einem Platz jemand mit einer Note kleiner als G sitzt, und wird über `next/2` von Note zu Note weitergereicht.
4. `cheats(X,Y)` gilt, wenn `improves(X,Y)` stimmt und der Platz nicht beobachtet ist. Zwei Weak Constraints zählen diese Plätze, je nach Modus mit Gewicht 1 oder -1.

Für die Laufzeit helfen vor allem zwei Dinge:

- **Spiegelsymmetrie:** Links und rechts vertauschen ändert nichts an Sicht und Aufsicht. Ein Constraint lässt deshalb nur Pläne zu, bei denen die Supervisors in Summe nicht rechts der Mitte sitzen. Vorne und hinten zu tauschen geht nicht, weil man nur in die Reihe davor sieht.
- **Zählen pro Platz:** Im Cheat-Modus können höchstens so viele Studenten schummeln, wie es unbeobachtete Plätze ohne Supervisor gibt. Diese Schranke hängt nur von den Supervisors ab. Das macht den Optimalitätsbeweis leichter.

## Ausführen

clingo installieren (Version 5.8.x, etwa über conda-forge oder pip), dann die Instanzen aus seating.zip dazulegen:

```sh
clingo instance07.lp seating.lp --stats
```

Im Cheat-Modus ist der Optimization-Wert negativ: -8 heißt, dass acht Studenten schummeln können.

## Test-Report

Alle 14 Instanzen enden mit `OPTIMUM FOUND`. Ein separates Python-Skript hat jeden letzten Plan gegen die Regeln der Angabe geprüft und die Schummler neu gezählt. Die Zahl stimmt überall mit der Referenzlösung in den Instanz-Kommentaren überein.

| Instanzen | Modus | Schummler im Optimum |
|---|---|---|
| 01, 03, 05, 07, 09, 11, 13 | check | 0 |
| 02, 04, 06, 08, 10, 12, 14 | cheat | 5, 4, 5, 8, 12, 24, 34 |

Am längsten braucht instance14 mit 2 bis 3 Sekunden, alle anderen bleiben unter einer halben Sekunde. Eine einfache Version ohne `below/3` und ohne Spiegelsymmetrie war bei instance14 nach 60 Sekunden noch nicht fertig. Models und Conflicts in der Tabelle sind von clingo 5.8.3 (Python-Paket) und können auf einer anderen Version abweichen.

## Anmerkungen

- Gruppe: Raphael Bleier, Fabio Schmickl, Devis Mele. Alle drei stehen im Header von seating.lp, und jeder muss selbst eine Kopie hochladen.
- Die vierzehn Instanzen liegen nicht im Repo, sie gehören zum Framework der LV.
