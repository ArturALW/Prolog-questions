% Preciso de dois casos. O caso base e o recursivo.

% Caso 1: X é o ultimo elemento da lista.
ultimo_elemento([X], X):-!.
% Caso 2: Caso X não seja o último elemento.
ultimo_elemento([_|Cauda], X):- ultimo_elemento(Cauda, X).