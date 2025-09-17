enesimo_elemento(1, [Cabeca|_], Cabeca):- !.

enesimo_elemento(N, [_|Cauda], Elemento):-
        N1 is N - 1,
        enesimo_elemento(N1, Cauda, Elemento).
        
