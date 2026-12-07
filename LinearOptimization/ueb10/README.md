# Exercise sheet 10

Abgabe und Kreuzeln bis Montag, 14. Dezember 2026, 12:00. Die [Lösung](loesung_blatt10.pdf) und die [Erklärung](erklaerung_blatt10.pdf) kommen aus derselben [LaTeX-Datei](blatt10.tex). Für den Upload ist der Name `Bleier_sheet_10.pdf` vorgesehen. Die Classroom-Aufgabe gehört nicht zur Abgabe. In der Erklärung rechne ich dazu vor, warum bei einer Minimierung eine $\le$-Zeile eine nichtpositive duale Variable bekommt.

## 10.1

Ich ersetze jede Gleichung durch zwei Ungleichungen mit entgegengesetzten Vorzeichen. Im Dual tauchen die vier neuen Variablen dann nur paarweise als Differenzen auf. Jede Differenz kann jeden reellen Wert annehmen, weil jeweils eine der beiden nichtnegativen Variablen den ganzen Betrag übernehmen kann. Deshalb reichen zwei freie Variablen, genau eine pro ursprünglicher Gleichung.

## 10.2

Für die Standardform zerlege ich $x_2$ und $x_4$ in je zwei nichtnegative Teile und ergänze in den beiden Ungleichungen je eine Schlupfvariable. Im Dual liefern die Schlupfspalten die Vorzeichen $y_2,y_3\ge0$. Aus den Plus- und Minus-Teilen entstehen jeweils eine obere und eine untere Schranke auf denselben Ausdruck, die ich zur Gleichung zusammenfasse. Das direkte Rezept liefert dieselben Gleichungen und Vorzeichen ohne den Umweg über die Standardform.

## 10.3

Mit den vorgegebenen Punkten $x^*$ und $y^*$ rechne ich zuerst $Ax^*$ und $A^\top y^*$ aus. Wo die Variable auf der anderen Seite positiv ist, muss der Schlupf null sein. Das legt $b_1,b_2,c_1,c_3$ fest, während bei $b_3,c_2,c_4$ auch eine echte Ungleichung zulässig ist. Ein Beispiel ist $b=(1,8,2)^\top$ und $c=(4,6,3,4)^\top$. Beide Zielfunktionen haben dabei den Wert $17$.
