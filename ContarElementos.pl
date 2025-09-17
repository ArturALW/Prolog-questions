conta_elementos([], 0).
conta_elementos([_|Cauda], Cont):-
        conta_elementos(Cauda, ContCauda ),
        Cont is ContCauda + 1.