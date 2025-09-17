homem(joao).
homem(pedro).
homem(vitor).
mulher(maria).
mulher(vitoria).
mulher(alice).

pai(vitor, pedro).
pai(alice, pedro).
pai(pedro, joao).

mae(vitor, vitoria).
mae(alice, vitoria).
mae(pedro, maria).
mae(vitoria, marta).

genitor(X, Y) :- pai(X, Y) ;
     mae(X, Y).


avo(Avo, Neto) :- genitor(Avo, PaiOuMae), genitor(PaiOuMae, Neto).

avosPaternos(X, Y) :-  pai(X, Z), pai(Z, Y) ; pai(X, Z), mae(Z, Y).

