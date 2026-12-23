% Please provide the names of your (up to three) group members:
% - Raphael Bleier
% - Fabio Schmickl
% - Devis Mele

% AUXILIARY PREDICATES

% The room has the number "R" of rows times the number "C" of columns many seats.

seat(1..R,1..C) :- rows(R), cols(C).

% The seat in the row before or directly to the left or right are potentially visible.

visible(-1,0;0,-1;0,1).

% A supervisor observes horizontally, vertically, or diagonally adjacent seats.

observe(-1,-1..1;0,(-1;1);1,-1..1).

% IMPLEMENTATION TASKS: Please add rules encoding each of the below conditions.

% (1) Add choice rules that generate a predicate "at(P,X,Y)" representing that a person "P", which is either a student or the constant "supervisor" for a supervisor, is seated in row "X" and column "Y". There must be exactly one seat per student and "N" seats for supervisors, where "N" is given by a fact "supervisors(N)". Moreover, the same seat cannot host more than one person, which should be expressed by an integrity constraint, and any two supervisors must be placed at least three seats away from each other.

% jeder student genau ein platz, supervisor genau N plätze
1 = { at(P,X,Y) : seat(X,Y) } :- grade(P,_).
N = { at(supervisor,X,Y) : seat(X,Y) } :- supervisors(N).

% max. eine person pro platz
:- seat(X,Y), 2 { at(_,X,Y) }.

% manhattan-distanz zwischen zwei supervisors mind. 3, mit < wird jedes paar nur einmal gegroundet
:- at(supervisor,X,Y), at(supervisor,X',Y'), (X,Y) < (X',Y'), |X-X'| + |Y-Y'| < 3.

% symmetrie: links/rechts spiegeln ändert nichts an sicht und aufsicht, also nur pläne wo die supervisors
% in summe nicht rechts von der mitte sitzen. oben/unten geht nicht, weil man nur nach vorne sieht
:- cols(C), #sum{ 2*Y-C-1,X,Y : at(supervisor,X,Y) } > 0.

% (2) Define a predicate "observed(X,Y)" indicating rows "X" and columns "Y" of seats observed by some supervisor. In the ASP Chef visualization (see below), the "observed(X,Y)" atoms will be indicated by a gray background.

observed(X+DX,Y+DY) :- at(supervisor,X,Y), observe(DX,DY), seat(X+DX,Y+DY).

% (3) Define a predicate "improves(X,Y)" indicating that a student seated in row "X" and column "Y" has a fellow with lower/better grade at a nearby visible seat. In the ASP Chef visualization (see below), the "improves(X,Y)" atoms will be indicated by a green text color.

% next(G,H): H ist die nächsthöhere note, die in der instanz vorkommt
next(G,H) :- grade(_,G), H = #min{ I : grade(_,I), I > G }, grade(_,H).

% below(X,Y,G): auf (X,Y) sitzt ein student mit note < G, wird über next/2 nach oben weitergereicht
% spart das grounding über alle studentenpaare
below(X,Y,H) :- at(P,X,Y), grade(P,G), next(G,H).
below(X,Y,H) :- below(X,Y,G), next(G,H).

improves(X,Y) :- at(P,X,Y), grade(P,G), visible(DX,DY), below(X+DX,Y+DY,G).

% (4) Add any required auxiliary predicate(s), integrity constraints and optimization statements needed to minimize or maximize, respectively, the number of students that are unobserved by supervisors and may improve. The minimization is activated by a fact "mode(check)", and maximization by "mode(cheat)".

cheats(X,Y) :- improves(X,Y), not observed(X,Y).

% pro platz zählen statt pro student: im cheat mode ist die zahl der unbeobachteten plätze dann direkt eine
% obere schranke, die nur von den supervisors abhängt
:~ mode(check), cheats(X,Y). [ 1,X,Y]
:~ mode(cheat), cheats(X,Y). [-1,X,Y]

% Once your encoding is complete, you may uncomment the below "#show" statement to restrict the output to atoms of the predicate "at/3", while auxiliary predicates will then no longer be indicated in the ASP Chef visualization.

#show at/3.

% After completing the encoding, record the number of "Models" and "Conflicts" reported by clingo calls of the form "clingo instanceXX.lp seating.lp --stats" in the table:
%*
-------------------------------------------------------------------------------------
| Instance      | Rows | Cols | Students | Supervisors |  Mode | Models | Conflicts |
|------------------------------------------------------------------------------------
| instance01.lp |    3 |    3 |        6 |           0 | check |      1 |         4 |
| instance02.lp |    3 |    3 |        6 |           0 | cheat |      6 |      2266 |
| instance03.lp |    3 |    3 |        6 |           1 | check |      1 |         2 |
| instance04.lp |    3 |    3 |        6 |           1 | cheat |      4 |       178 |
| instance05.lp |    4 |    3 |        6 |           1 | check |      2 |         6 |
| instance06.lp |    4 |    3 |        6 |           1 | cheat |      5 |      2614 |
| instance07.lp |    4 |    4 |       13 |           2 | check |      5 |       140 |
| instance08.lp |    4 |    4 |       13 |           2 | cheat |      5 |       181 |
| instance09.lp |    5 |    4 |       15 |           2 | check |      4 |        75 |
| instance10.lp |    5 |    4 |       15 |           2 | cheat |     10 |      1127 |
| instance11.lp |    6 |    6 |       27 |           3 | check |     10 |       706 |
| instance12.lp |    6 |    6 |       27 |           3 | cheat |     16 |     10679 |
| instance13.lp |    7 |    8 |       42 |           5 | check |     15 |      1177 |
| instance14.lp |    7 |    8 |       42 |           5 | cheat |     16 |     94229 |
-------------------------------------------------------------------------------------
*%

% ASP CHEF VISUALIZATION

% An ASP Chef visualization, which can be used to develop the encoding step by step, is available here: https://asp-chef.alviano.net/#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%21
