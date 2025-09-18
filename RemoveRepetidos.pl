% remove_repetidos/2
% remove_repetidos(ListaOriginal, ListaSemRepetidos)

% Caso base 1: a lista vazia permanece vazia.
remove_repetidos([], []).

% Caso base 2: uma lista com um único elemento.
remove_repetidos([X], [X]).

% Cláusula recursiva 1: Se o primeiro e o segundo elementos são iguais,
% ignore o primeiro e continue com o resto da lista.
remove_repetidos([Cabeca, Cabeca|Cauda], ListaSemRepetidos) :-
    remove_repetidos([Cabeca|Cauda], ListaSemRepetidos).

% Cláusula recursiva 2: Se o primeiro e o segundo elementos são diferentes,
% mantenha o primeiro e continue com o resto da lista.
remove_repetidos([Cabeca1, Cabeca2|Cauda], [Cabeca1|ListaSemRepetidos]) :-
    Cabeca1 \= Cabeca2,
    remove_repetidos([Cabeca2|Cauda], ListaSemRepetidos).