# Homework sheet 2

Logische Programmierung (621.315). Korrektur laut [Moodle-Blatt](https://moodle.aau.at/mod/resource/view.php?id=1509287) am 09.12.2026. Eine Uhrzeit und eine separate Uploadfrist sind dort nicht angegeben.

[Lösung](loesung_blatt06.pdf) · [Erklärung](erklaerung_blatt06.pdf) · [LaTeX-Quelle](blatt06.tex)

In 2.1 ergänze ich die fehlenden Variablendomänen. Bei den Spielen verwende ich gerichtete Freundschaften als zulässige Paarungen. Beim Wetter kommen die Werte aus den Fakten. Der anonyme Platzhalter in der Verletzungsregel ist bei festem Team ein Existenztest und braucht keine zusätzliche Variable.

In 2.2 trenne ich bekannte Atome von bekannten Regeln. So geht keine alternative Herleitung verloren. Bei den numerischen Regeln muss etwa `num(7,3)` berücksichtigt werden, obwohl `p(7)` nicht zur Domäne gehört. Denn die Diagonalregel erzeugt das Paar ohne einen p-Test. Die Wahlregel bleibt mit den numerischen Regeln verzahnt, bis keine neuen Elemente mehr dazukommen. Das Vorgehen folgt den LV-Folien [Grounding](https://moodle.aau.at/mod/url/view.php?id=1509260) und [Language](https://moodle.aau.at/mod/url/view.php?id=1509254). Der Vergleich mit clingo liefert für jedes Grounding genau dieselben Answer Sets wie für das Original.

```sh
pdflatex -halt-on-error -jobname=loesung_blatt06 '\def\explainmode{0}\input{blatt06.tex}'
pdflatex -halt-on-error -jobname=erklaerung_blatt06 '\def\explainmode{1}\input{blatt06.tex}'
```