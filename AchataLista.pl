% Predicado principal que "acha" (aplana) a lista
achata_lista([], []).
achata_lista([Cabeca | Cauda], ListaUnica) :-
    % Verifica se a Cabeca é uma lista
    is_list(Cabeca),
    % Se for uma lista, achata-a e anexa o resultado
    achata_lista(Cabeca, ListaAchatada),
    achata_lista(Cauda, RestoDaLista),
    append(ListaAchatada, RestoDaLista, ListaUnica).

achata_lista([Cabeca | Cauda], [Cabeca | ListaUnica]) :-
    % Se a Cabeca não for uma lista, ela é um elemento,
    % então a adiciona à nova lista
    \+ is_list(Cabeca),
    achata_lista(Cauda, ListaUnica).