intervalo_decrescente(I1, I2, 'Nao Existe') :-
    I1 < I2.
intervalo_decrescente(I1, I2, Lista) :-
    I1 >= I2,
    intervalo_decrescente_aux(I1, I2, Lista).

intervalo_decrescente_aux(I1, I1, [I1]).

intervalo_decrescente_aux(I1, I2, [I1 | Resto]) :-
    I1 > I2,
    Novo_I1 is I1 - 1,
    intervalo_decrescente_aux(Novo_I1, I2, Resto).


