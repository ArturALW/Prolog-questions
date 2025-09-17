conta_distintos([], 0).
conta_distintos([Cabeca|Cauda], Soma):-
       conta_distintos(Cauda, SomaCauda),
       Soma is Cabeca + SomaCauda.


