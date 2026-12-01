# Exercise sheet 2

Logische Programmierung (621.315). Vorführung laut [Moodle-Blatt](https://moodle.aau.at/mod/resource/view.php?id=1509284) am 02.12.2026. Auf dem Blatt stehen keine Uhrzeit und keine Uploadfrist.

[Lösung](loesung_blatt05.pdf) · [Erklärung](erklaerung_blatt05.pdf) · [LaTeX-Quelle](blatt05.tex)

In 2.1 geht es darum, woher jede Variable ihre Werte bekommt. Beim Geschwisterprogramm liefert die Elternrelation die Paare. Bei den Boxen braucht jedes Wahlelement seine eigene Domäne. In der Gewichtssumme bleibt die Gegenstands-ID im Tupel, damit zwei Gegenstände mit demselben Gewicht beide zählen.

Für 2.2 baue ich die Atomdomäne rundenweise auf. Bekannt heißt hier möglich, nicht zwingend wahr. Ich liste auch neue Regeln für schon bekannte Köpfe auf, weil sie eine andere Herleitung haben. Bei den bedingten Wahlen ersetzt die neue Fassung jeweils die vorherige. Als Grundlage dienen die LV-Folien [Grounding](https://moodle.aau.at/mod/url/view.php?id=1509260) und [Language](https://moodle.aau.at/mod/url/view.php?id=1509254). Zum Prüfen habe ich die Answer Sets der Originalprogramme aus 2.2 mit denen der ausgeschriebenen Groundings in clingo verglichen.

```sh
pdflatex -halt-on-error -jobname=loesung_blatt05 '\def\explainmode{0}\input{blatt05.tex}'
pdflatex -halt-on-error -jobname=erklaerung_blatt05 '\def\explainmode{1}\input{blatt05.tex}'
```