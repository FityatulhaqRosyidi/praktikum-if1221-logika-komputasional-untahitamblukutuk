
:- dynamic(papanTrap/2).

papanTrap(0, 0).
papanTrap(1, 0).
papanTrap(2, 0).
papanTrap(3, 0).
papanTrap(4, 0).
papanTrap(5, 0).
papanTrap(6, 0).
papanTrap(7, 0).
papanTrap(8, 0).
papanTrap(9, 0).
papanTrap(10, 0).
papanTrap(11, 0).
papanTrap(12, 0).
papanTrap(13, 0).
papanTrap(14, 0).
papanTrap(15, 0).
papanTrap(16, 0).

mapperTrapp(0, 'S/F').
mapperTrap(1, 'A').
mapperTrap(2, 'B').
mapperTrap(3, 'C').
mapperTrap(4, 'D').
mapperTrap(5, 'E').
mapperTrap(6, 'F').
mapperTrap(7, 'G').
mapperTrap(8, 'H').
mapperTrap(9, 'I').
mapperTrap(10, 'J').
mapperTrap(11, 'K').
mapperTrap(12, 'L').
mapperTrap(13, 'M').
mapperTrap(14, 'N').
mapperTrap(15, 'O').

mapperJenisTrap(1, 'maju').
mapperJenisTrap(2, 'mundur').

isValidateTrap(Pos):-
    papanTrap(Pos,Trap0),
    PosPrev is Pos - 1,
    PosNext is Pos + 1,
    papanTrap(PosNext,Trap1),
    papanTrap(PosPrev,Trap2),
    papan(Pos,[]),
    Trap0 =:= 0,
    Trap1 =:= 0,
    Trap2 =:= 0.

pasangTrap :- 
    isStarted,
    \+ endTurn,
    currPlayer([Player|_]),
    player(Player,_,_,Trap),
    Trap \= 0,
    repeat,write('Masukkan kode petak: '), read(KodeTrap),
    
    (   \+ mapperTrap(_,KodeTrap) ->
        write('Kode petak tidak valid, silakan masukkan kode dari A-O'),nl,fail,!

    ;   mapperTrap(N, KodeTrap), isValidateTrap(N)  ->
        (   repeat, write('jenis apa? (maju/mundur): '), read(Jenis),
            (   Jenis \== 'maju', Jenis \== 'mundur' ->
                write('Jenis tidak valid'), nl, fail, !

            ;   
                mapperJenisTrap(X, Jenis),
                retract(papanTrap(N, _)), 
                assertz(papanTrap(N, X)),

                retract(ownerTrap(Player,_)),
                assertz(ownerTrap(Player,N)),
                
                retract(player(Player, Cards, Point, Trap)),
                assertz(player(Player, Cards, Point, 0))
            )
        ,endCurrTurn,!)
        ;   format('Tidak dapat meletakkan trap di petak ~w', [KodeTrap]),nl, fail,!).


pasangTrap:-
    isStarted,
    \+ endTurn,
    currPlayer([Player|_]),
    player(Player,_,_,Trap),
    Trap =:= 0,
    write('Kamu sudah kehabisan Trap :('),nl,!.


pasangTrap:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl.

pasangTrap:-
    endTurn,
    write('Giliran Anda sudah selesai silakan jalankan perintah nextTurn'), nl, ! .


