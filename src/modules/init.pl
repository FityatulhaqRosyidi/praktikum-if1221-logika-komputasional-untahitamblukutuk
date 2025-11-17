:- dynamic(isStarted/0).
:- dynamic(totalplayer/1).
% player(Name, Cards, Score, Trap)
:- dynamic(player/4).
:- dynamic(playerTurn/1).
:- dynamic(seed/1).
:- dynamic(ownerTrap/2).


seed(756755). 

init :-
    write('Masukkan Jumlah Player (2-4): '), read(NPlayer), nl,
    (   \+number(NPlayer) ->
        write('Masukkan harus berupa angka'),nl,nl,init
    ;   prepareRule,
        retractall(player(_,_,_,_)),
        retractall(playerTurn(_)),
        NPlayer >= 2, NPlayer =< 4 ->
        assertz(totalplayer(NPlayer)),
        inputAllUser(1, NPlayer, ListTurn),
        shuffle_list(ListTurn, RandomTurn),
        assertz(playerTurn(RandomTurn)),
        assertz(isStarted),
        nextTurn,
        !

    ; 
        write('Mohon masukkan angka antara 2-4'), nl,
        init, !).

createName(X, N) :- 
    format('Masukkan Nama Pemain ~d = ', [N]), read(X), !.

inputAllUser(Curr, N, []) :- Curr > N, !.
inputAllUser(Curr, N, [X|T]) :- 
    repeat,createName(X, Curr),
    (   call(player(X,_,_,_)) ->
        write('Nama sudah digunakan'),nl,fail

    ;   assertz(player(X, [merah, kuning, hijau, biru], 30, 1)),
        assertz(ownerTrap(X,17)),
        CurrN is Curr + 1,
        inputAllUser(CurrN, N, T) ), !.

getPoin(Name, Poin) :- 
    player(Name, _, Poin, _), !.

getTrap(Name, Trap) :- 
    player(Name, _, _, Trap), !.

next_random(Random) :-
    seed(Seed),
    NewSeed is (Seed * 1103515245 + 12345) mod 2147483648,
    Random is NewSeed mod 2147483648,
    retract(seed(_)),
    assertz(seed(NewSeed)).

random_index(Len, Index) :-
    next_random(Random),
    Index is (Random mod Len) + 1.

shuffle_list([], []).
shuffle_list(List, [X|Shuffled]) :-
    length(List, Len),
    random_index(Len, Index),
    nth1(Index, List, X),
    select(X, List, Remaining),
    shuffle_list(Remaining, Shuffled).

prepareRule :-  retractall(seed(_)),
                random(0, 20948, X),
                assertz(seed(X)),
                retractall(ownerTrap(_,_)),
                
                retractall(investation(_, _)),
                assertz(investation(merah, [])),
                assertz(investation(kuning, [])),
                assertz(investation(hijau, [])),
                assertz(investation(biru, [])),

                retractall(papanTrap(_, _)),
                forall(between(0, 16, N), assertz(papanTrap(N, 0))),

                retractall(posisiUnta(_, _)),
                assertz(posisiUnta(merah, 0)),
                assertz(posisiUnta(kuning, 0)),
                assertz(posisiUnta(hijau, 0)),
                assertz(posisiUnta(biru, 0)),
                assertz(posisiUnta(putih, 0)),
                assertz(posisiUnta(hitam, 0)),

                retractall(papan(_, _)),
                assertz(papan(0, [merah, biru, hijau, kuning, putih, hitam])),
                forall(between(1, 15, N), assertz(papan(N, []))),

                retractall(listWarna(_)),
                assertz(listWarna([merah, biru, hijau, kuning, abu-abu])),
                assertz(endTurn).

resetGame :- 
    prepareRule,
    forall(player(Name, _, Score, _), (
        retract(player(Name, _, _, _)),
        assertz(player(Name, [merah, kuning, hijau, biru], Score, 1))
    )),
    playerTurn(X),
    shuffle_list(X, RandomTurn),
    retractall(playerTurn(_)),
    assertz(playerTurn(RandomTurn)),
    write('Game telah di-reset! Selamat Bermain !! \n\n'),
    nextTurn.
