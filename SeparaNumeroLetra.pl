% separa/3
% separa(ListaOriginal, Numeros, Letras)

% Caso base: a lista original está vazia, as listas de números e letras também estarão vazias.
separa([], [], []).

% Cláusula 1: Se o primeiro elemento é um número...
separa([Cabeca|Cauda], [Cabeca|Numeros], Letras) :-
    number(Cabeca), % Verifica se a Cabeca é um número.
    separa(Cauda, Numeros, Letras). % Processa o resto da lista.

% Cláusula 2: Se o primeiro elemento é um átomo (letra)...
separa([Cabeca|Cauda], Numeros, [Cabeca|Letras]) :-
    atom(Cabeca), % Verifica se a Cabeca é um átomo.
    separa(Cauda, Numeros, Letras). % Processa o resto da lista.