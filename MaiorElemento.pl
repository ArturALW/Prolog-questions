
maior_elemento([X], X).

maior_elemento([Cabeca|Cauda], Cabeca) :-
    maior_elemento(Cauda, MaiorCauda),
    Cabeca >= MaiorCauda.
    
maior_elemento([Cabeca|Cauda], MaiorCauda) :-
    maior_elemento(Cauda, MaiorCauda),
    Cabeca < MaiorCauda.