filtra_par([], []).

filtra_par([Cabeca|Cauda], [Cabeca|Lista]):-
        Cabeca mod 2 =:= 0,
        !,
        filtra_par(Cauda, Lista).        

filtra_par([Cabeca|Cauda], Lista):-
        Cabeca mod 2 =:= 1,
        filtra_par(Cauda, Lista).        