# 311.160 Linear Optimization

Lösungen zu den Übungsblättern der Lehrveranstaltung Linear Optimization (WS 2026/27, AAU Klagenfurt). Die Lösungen sind in LaTeX gesetzt, die PDFs liegen neben den Quelldateien.

## Blätter

| Blatt | Thema | Abgabe | Lösung | Quelle |
|---|---|---|---|---|
| [ueb01](ueb01) | Definitionen, Informationsquellen, FreshShine (1.1 bis 1.3) | | [Bleier_sheet_1.pdf](ueb01/Bleier_sheet_1.pdf) | [Bleier_sheet_1.tex](ueb01/Bleier_sheet_1.tex) |
| [ueb02](ueb02) | Standardform, Graph lesen, grafische Lösung (2.1 bis 2.3) | 19.10.2026 | [Bleier_sheet_2.pdf](ueb02/Bleier_sheet_2.pdf) | [Bleier_sheet_2.tex](ueb02/Bleier_sheet_2.tex) |
| [ueb03](ueb03) | Basis/Nichtbasis, Dictionary, erster Pivot und Optimalität (3.1 bis 3.3) | 26.10.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb03/loesung_blatt03.pdf), [Erklärung](ueb03/erklaerung_blatt03.pdf), [Uploadname](ueb03/Bleier_sheet_3.pdf) | [blatt03.tex](ueb03/blatt03.tex) |
| [ueb04](ueb04) | Zulässige Basislösungen, Kernrichtungen, Initial-Dictionary in Python (4.1 bis 4.3) | 02.11.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb04/loesung_blatt04.pdf), [Erklärung](ueb04/erklaerung_blatt04.pdf), [Uploadname](ueb04/Bleier_sheet_4.pdf) | [blatt04.tex](ueb04/blatt04.tex), [Python-Abgabe](ueb04/Bleier_sheet_4.py) |
| [ueb05](ueb05) | Mehrere Optima, Null-Rechte-Seite, Entering/Leaving in Python (5.1 bis 5.3) | 09.11.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb05/loesung_blatt05.pdf), [Erklärung](ueb05/erklaerung_blatt05.pdf), [Uploadname](ueb05/Bleier_sheet_5.pdf) | [blatt05.tex](ueb05/blatt05.tex), [Python-Abgabe](ueb05/Bleier_sheet_5.py) |
| [ueb06](ueb06) | Basis unter dem Pivot beweisen, Two-Phase-Simplex, Simplex-Algorithmus in Python (Exercise 6.1 bis 6.3) | 16.11.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb06/loesung_blatt06.pdf), [Erklärung](ueb06/erklaerung_blatt06.pdf), [Uploadname](ueb06/Bleier_sheet_6.pdf) | [blatt06.tex](ueb06/blatt06.tex), [Python-Abgabe](ueb06/Bleier_sheet_6.py) |
| [ueb07](ueb07) | Bland-Regel, schwache Dualität und Existenz eines dualen Optimums (Exercise 7.1 bis 7.3) | 23.11.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb07/loesung_blatt07.pdf), [Erklärung](ueb07/erklaerung_blatt07.pdf), [Uploadname](ueb07/Bleier_sheet_7.pdf) | [blatt07.tex](ueb07/blatt07.tex) |
| [ueb08](ueb08) | Dualisierungsregeln begründen, primales und duales Problem unzulässig, Rezept für Minimierung, Dual des Duals (Exercise 8.1 bis 8.3) | 30.11.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb08/loesung_blatt08.pdf), [Erklärung](ueb08/erklaerung_blatt08.pdf), [Uploadname](ueb08/Bleier_sheet_8.pdf) | [blatt08.tex](ueb08/blatt08.tex) |
| [ueb09](ueb09) | Gemischte Vorzeichen, komplementärer Schlupf und Ressourcenpreise (Exercise 9.1 bis 9.3) | 07.12.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb09/loesung_blatt09.pdf), [Erklärung](ueb09/erklaerung_blatt09.pdf) | [blatt09.tex](ueb09/blatt09.tex) |
| [ueb10](ueb10) | Dualisierung mit freien Variablen und komplementärer Schlupf (Exercise 10.1 bis 10.3) | 14.12.2026, 12:00 (auch Kreuzeln) | [Lösung](ueb10/loesung_blatt10.pdf), [Erklärung](ueb10/erklaerung_blatt10.pdf) | [blatt10.tex](ueb10/blatt10.tex) |

Die Classroom-Aufgabe gehört laut Kursablauf nicht zur schriftlichen Abgabe. Ab Blatt 3 liegt sie nur als Lernzusatz im Erklär-PDF. Blatt 1 und 2 behalten ihre bisherige Form mit Erklärungen direkt im Lösungs-PDF; ab Blatt 3 entstehen eine schlichte Lösung und eine ausführlichere Erklärung aus derselben LaTeX-Quelle.

## Bauen

```bash
cd ueb01
pdflatex Bleier_sheet_1.tex
```
