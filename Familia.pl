% Fatos (informações que consideramos verdadeiras)

homem(joao).
homem(pedro).
mulher(maria).
mulher(ana).

pai(joao, pedro).    % joao é pai de pedro
pai(pedro, ana).     % pedro é pai de ana
mae(maria, pedro).   % maria é mãe de pedro
mae(maria, ana).     % maria é mãe de ana

% Regras (como deduzir novas informações a partir dos fatos)

% A regra para 'filho'
filho(Filho, Pai) :-
    pai(Pai, Filho).

% A regra para 'filha'
filha(Filha, Pai) :-
    mae(Pai, Filha).

% A regra para 'irmao'
irmao(Irmao, OutraPessoa) :-
    homem(Irmao),
    pai(Pai, Irmao),
    pai(Pai, OutraPessoa),
    Irmao \= OutraPessoa.

% A regra para 'irma'
irma(Irma, OutraPessoa) :-
    mulher(Irma),
    pai(Pai, Irma),
    pai(Pai, OutraPessoa),
    Irma \= OutraPessoa.

% A regra para 'genitor' (pai ou mãe)
genitor(Genitor, Filho) :-
    pai(Genitor, Filho);
    mae(Genitor, Filho).