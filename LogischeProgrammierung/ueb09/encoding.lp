#defined water/2.
#defined cherry/2.
#defined golden_apple/2.
#defined bees/2.
#defined portal/3.

cell(R,C) :- row(R), col(C).
grass(R,C) :- cell(R,C), not water(R,C).

% Sonderfelder bleiben begehbar, dürfen aber keine Mauer tragen.
special(R,C) :- horse(R,C).
special(R,C) :- cherry(R,C).
special(R,C) :- golden_apple(R,C).
special(R,C) :- bees(R,C).
special(R,C) :- portal(R,C,_).
wallable(R,C) :- grass(R,C), not special(R,C).
{ wall(R,C) : wallable(R,C) } K :- walls(K).

step(-1,0;1,0;0,-1;0,1).
adjacent(R,C,S,T) :- grass(R,C), step(DR,DC), S = R+DR, T = C+DC, grass(S,T).
adjacent(R,C,S,T) :- portal(R,C,P), portal(S,T,P), grass(R,C), grass(S,T), (R,C) != (S,T).

% Nur Wege vom Pferd weg zählen; eine getrennte Wiese erzielt keine Punkte.
reach(R,C) :- horse(R,C), grass(R,C).
reach(S,T) :- reach(R,C), adjacent(R,C,S,T), not wall(S,T).

edge(R,C) :- grass(R,C), step(DR,DC), not cell(R+DR,C+DC).
:- reach(R,C), edge(R,C).

% Koordinaten und Typ unterscheiden Beiträge gleicher Höhe im Aggregat.
#maximize { 1,R,C,base : reach(R,C);
            3,R,C,cherry : reach(R,C), cherry(R,C);
           10,R,C,apple : reach(R,C), golden_apple(R,C);
           -5,R,C,bees : reach(R,C), bees(R,C) }.
#show wall/2.
