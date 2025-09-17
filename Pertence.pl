pertence(X, Lista):- Lista = [X|_], ! .
pertence(X, Lista) :- Lista = [_|Z] , pertence(X, Z).