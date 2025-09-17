insere_ordenado(Numero, [], [Numero]).
insere_ordenado(Numero, [Cabeca|Cauda], [Numero, Cabeca|Cauda]):-
    Numero =< Cabeca.
insere_ordenado(Numero, [Cabeca|Cauda], [Cabeca|NovaCauda]):-
        Numero > cabeca,
        insere_ordenado(Numero, Cauda, NovaCauda).