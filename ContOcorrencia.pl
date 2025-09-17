cont_ocorrencia(_,[], 0).

cont_ocorrencia(Elemento, [Elemento|Tail], Cont):-
        cont_ocorrencia(Elemento, Tail, ContTail ),
        Cont is ContTail + 1,
        !.
cont_ocorrencia(Elemento, [Head|Tail], Cont):-
        Elemento =\= Head,
        cont_ocorrencia(Elemento, Tail, Cont).
        
