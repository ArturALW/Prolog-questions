confere_par([]).
confere_par([Cabeca|Cauda]):-
        0 is Cabeca mod 2,
        confere_par(Cauda).
        