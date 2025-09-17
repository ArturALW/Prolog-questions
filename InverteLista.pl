inverte(Lista, ListaInvertida):-
        inverteAux(Lista, [], ListaInvertida).

inverteAux([],Acumulada, Acumulada).
inverteAux([Cabeca|Cauda], Acumulador, ListaInvertida):-
         inverteAux(Cauda, [Cabeca|Acumulador], ListaInvertida).
