# Enclose Horse

Das [Tutorium](https://moodle.aau.at/mod/folder/view.php?id=1545038) gibt ein Raster, die Position des Pferds und ein Mauerlimit vor. Gesucht sind Mauerpositionen, die das Pferd vom Rand trennen und dabei möglichst viele Punkte bringen. In Moodle steht für den Ordner kein Abgabetermin.

## Encoding

`row/1` und `col/1` spannen das Raster auf. Wasser sperrt den Weg. Die Choice Rule wählt höchstens so viele Mauern, wie `walls/1` erlaubt, und lässt dabei das Pferdefeld, die Portale und alle Felder mit Items aus. Das Limit muss nicht ausgeschöpft werden.

`reach/2` beginnt beim Pferd. Von einer erreichten Zelle geht es waagrecht oder senkrecht weiter, solange das Zielfeld begehbar und nicht zugemauert ist. Zwei Portale derselben Farbe bekommen eine zusätzliche Kante in beide Richtungen. Damit zählt auch Gras hinter einem Portal zur Weide, falls das Pferd dorthin kommt. Eine getrennte Wiese ohne Weg vom Pferd zählt dagegen nicht. Sobald `reach/2` ein Randfeld enthält, verwirft der Constraint die ganze Mauerwahl.

Jedes erreichte Feld zählt einen Punkt, auch das Startfeld. Auf einem erreichten Itemfeld kommen nach den [Spielregeln](https://enclose.horse/strategy) für Kirschen 3 Punkte dazu, für goldene Äpfel 10; Bienen ziehen 5 ab. Im `#maximize` stehen Koordinaten und Beitragsart neben dem Gewicht, damit beispielsweise zwei Kirschen nicht zu einem einzigen Beitrag zusammenfallen. Ausgegeben werden nur die gewählten `wall/2`-Atome.

## Ausführen und prüfen

Mit clingo 5.8.0 (`python -m pip install clingo==5.8.0`) im Blattordner ausführen. Die Instanzdateien aus Moodle separat dazulegen, sie sind nicht im Repo. Bei `OPTIMUM FOUND` ist die letzte ausgegebene Mauerwahl optimal. Clingo zeigt dabei den negativen Punktestand als `Optimization` an.

```sh
python -m clingo encoding.lp instance-01.lp
python test_enclose_horse.py instance*.lp
```

Der Test läuft auch ohne Moodle-Dateien. Bei kleinen Gittern probiert Python alle zulässigen Mauerwahlen durch und vergleicht den besten Wert mit clingo. Für die größeren Moodle-Instanzen prüft Python jede ausgegebene Mauerwahl per Wegsuche auf Randkontakt und rechnet den Punktestand nach. Zusätzlich habe ich mit einer zweiten Modellierung für jede Instanz den gefundenen Wert und den nächsthöheren als Ziel gesetzt: Der erste war erreichbar, der zweite nicht. Die Optima für `instance-01` bis `instance-05` sind 96, 25, 80, 48 und 55. Mit Items sind es 34, 64, 36, 36 und 96.
