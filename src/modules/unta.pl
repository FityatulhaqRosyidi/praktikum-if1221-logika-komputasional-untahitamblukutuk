
/*Fungsi bantuan*/
deleteAt([], _, _, [],_).
deleteAt([H|T], Cnt, Index, Result,Val) :-
    (Cnt =:= Index ->
        Result = T,
        Val = H
    ;
        Next is Cnt + 1, 
        deleteAt(T, Next, Index, TempResult,Val),
        Result = [H|TempResult]
    ).

deleteObjInList([],_,[]):-!.
deleteObjInList([H|T], Obj, Hasil):-
    deleteObjInList(T,Obj,Temp),
    (H \== Obj -> append([H],Temp,Hasil)
    ;append([],Temp,Hasil)).

ambilStack([H|T],Unta,Hasil,Sisa):- Unta == H, append([],[H],Hasil), Sisa = T,!.
ambilStack([H|T],Unta,Hasil,Sisa):-
    ambilStack(T,Unta,TempHasil,Sisa),
    append([H],TempHasil,Hasil),!.

:-dynamic(posisiUnta/2).
:-dynamic(papan/2).
:- dynamic(listWarna/1).
:- initialization(asserta(listWarna([merah, biru, hijau, kuning, abu-abu]))).

pindahPosisi(Unta,Pos):-
    retract(posisiUnta(Unta,_)),
    assertz(posisiUnta(Unta,Pos)).

pindahSemuaPosisi([],_):-!.
pindahSemuaPosisi([H|T],Pos):-
    pindahPosisi(H,Pos),
    pindahSemuaPosisi(T,Pos).

posisiUnta(merah,0).
posisiUnta(kuning,0).
posisiUnta(hijau,0).
posisiUnta(biru,0).
posisiUnta(putih,0).
posisiUnta(hitam,0).

papan(0,[merah, biru, hijau, kuning, putih,hitam]).
papan(1, []).
papan(2, []).
papan(3, []).
papan(4, []).
papan(5, []).
papan(6, []).
papan(7, []).
papan(8, []).
papan(9, []).
papan(10, []).
papan(11, []).
papan(12, []).
papan(13, []).
papan(14, []).
papan(15, []).

mapper(merah,'UM').
mapper(hijau, 'UH').
mapper(kuning, 'UK').
mapper(biru, 'UB').
mapper(hitam, 'UI').
mapper(putih, 'UP').

pindahStackUnta(Unta,Pos,NextPos):-
    papan(Pos,L1),
    papan(NextPos,L2),
    ambilStack(L1,Unta,Stack,Sisa),
    append(Stack,L2,Hasil),
    retract(papan(NextPos,_)),
    assertz(papan(NextPos,Hasil)),
    retract(papan(Pos,_)),
    assertz(papan(Pos,Sisa)),
    pindahSemuaPosisi(Stack,NextPos).
    
kocokDadu(Unta,Angka):-
    listWarna(L),
    length(L,Len),
    random(1,7,Angka),
    (   Len =:= 1 ->
    random(0,Len,WarnaUnta),
    deleteAt(L,0,WarnaUnta,Result,Val),
    retractall(listWarna(_)),
    asserta(listWarna([merah, biru, hijau, kuning,abu-abu])),
        ( Val == abu-abu, Angka mod 2 =:= 0 ->
            Unta = putih
        ;  Val == abu-abu, Angka mod 2 =:= 1 ->
            Unta = hitam
        ; Unta = Val)
    ; %else
    length(L,Len),
    random(0,Len,WarnaUnta),
    deleteAt(L,0,WarnaUnta,Result,Val),

    retractall(listWarna(_)),
    asserta(listWarna(Result)),
    ( Val == abu-abu, Angka mod 2 =:= 0 ->
            Unta = putih
        ;  Val == abu-abu, Angka mod 2 =:= 1 ->
            Unta = hitam
        ; Unta = Val)
    ),!.

print_all :-
    papan(1, L1), write('L1: '), write(L1), nl,
    papan(2, L2), write('L2: '), write(L2), nl,
    papan(3, L3), write('L3: '), write(L3), nl,
    papan(4, L4), write('L4: '), write(L4), nl,
    papan(5, L5), write('L5: '), write(L5), nl,
    papan(6, L6), write('L6: '), write(L6), nl,
    papan(7, L7), write('L7: '), write(L7), nl,
    papan(8, L8), write('L8: '), write(L8), nl,
    papan(9, L9), write('L9: '), write(L9), nl,
    papan(10, L10), write('L10: '), write(L10), nl,
    papan(11, L11), write('L11: '), write(L11), nl,
    papan(12, L12), write('L12: '), write(L12), nl,
    papan(13, L13), write('L13: '), write(L13), nl,
    papan(14, L14), write('L14: '), write(L14), nl,
    papan(15, L15), write('L15: '), write(L15), nl.

tukarUnta:-
    isStarted,
    \+ endTurn,
    write('Kocok Dadu...'),nl,

    ListUnta2 = [merah,biru,kuning,hijau,hitam,putih],
    length(ListUnta2,Len),
    random(0,Len,WarnaUnta),
    deleteAt(ListUnta2,0,WarnaUnta,Results,Unta1),
    length(Results, Len2),
    random(0,Len2,WarnaUnta2),
    deleteAt(Results,0,WarnaUnta2,_,Unta2),



    posisiUnta(Unta1,Pos1),
    posisiUnta(Unta2,Pos2),

    format('Warna Unta 1: ~w~n',[Unta1]),
    format('Warna Unta 2: ~w~n~n',[Unta2]),

    papan(Pos1,List1),
    papan(Pos2,List2),
    mapperTrap(Pos1, Simbol1),
    mapperTrap(Pos2, Simbol2),

    format('Posisi Sebelum unta ~w: ~w~n', [Unta1, Simbol1]),
    format('Posisi Sebelum unta ~w: ~w~n', [Unta2, Simbol2]),

    

    format('Unta ~w dan ~w bertukar posisi...~n',[Unta1,Unta2]),

    indexOf(0,List1,Unta1,Idx1),
    indexOf(0,List2,Unta2,Idx2),

    (Pos1 =:= Pos2 ->
        setList(0, List1, Idx1, Unta2, Result),
        setList(0, Result, Idx2, Unta1, Result2),
        retract(papan(Pos1,_)),
        assertz(papan(Pos1,Result2))
    

    ;   setList(0, List1, Idx1, Unta2, Result),
        setList(0, List2, Idx2, Unta1, Result2),
        retract(papan(Pos1,_)),
        assertz(papan(Pos1,Result)),
        retract(papan(Pos2,_)),
        assertz(papan(Pos2,Result2)),

        retract(posisiUnta(Unta1,_)),
        assertz(posisiUnta(Unta1,Pos2)),
        retract(posisiUnta(Unta2,_)),
        assertz(posisiUnta(Unta2,Pos1))
    ), 
    format('Posisi Sesudah unta ~w: ~w~n', [Unta1, Simbol2]),
    format('Posisi Sebelum unta ~w: ~w~n', [Unta2, Simbol1]),
    endCurrTurn,
    !.

tukarUnta:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl,!.

tukarUnta:-
    endTurn,
    write('Giliran Anda sudah selesai silakan jalankan perintah nextTurn'), nl,!.


jalankanUnta:-
    isStarted,
    \+ endTurn,
    currPlayer([X|_]),

    player(X,Kartu,Poin,Trap),
    retract(player(X,_,_,_)),
    assertz(player(X,Kartu,Poin+10,Trap)),

    kocokDadu(Unta,Angka),
    posisiUnta(Unta,Pos),

    (Unta \== putih, Unta \== hitam ->
       (Pos + Angka >= 16 ->
            NextPos = 0
        ; NextPos is Pos + Angka)
    ; 
    NextPos is (Pos - Angka) mod 16),

 

    write('Dadu dikocok...'),nl,
    format('Dadu Angka: ~w ~n',[Angka]),
    format('Dadu Warna: ~w ~n~n',[Unta]),
    (Pos =:= 0 -> 
    pindahPosisi(Unta,NextPos),
    papan(0,L1),
    deleteObjInList(L1,Unta,Sisa),
    retract(papan(0,L1)),
    assertz(papan(0,Sisa)),
    retract(papan(NextPos,L2)),
    append([Unta],L2,Hasil),
    assertz(papan(NextPos,Hasil))

    ;pindahStackUnta(Unta,Pos,NextPos)
    ),

    currPlayer([Player|_]),
    papanTrap(NextPos,TrapinBoard),
    
    ( (TrapinBoard =:= 1 ; TrapinBoard =:= 2) ->
        ownerTrap(Player,NextPos),
        (TrapinBoard =:= 1 ->
            NewNext is NextPos + 1,
            write('Unta terkena terkena trap sehingga maju satu langkah'),nl
        ;       
            NewNext is NextPos - 1,
            write('Unta terkena terkena trap sehingga mundur satu langkah'),nl
        ),

        retract(papanTrap(NextPos,_)),
        assertz(papanTrap(NextPos,0)),

        retract(player(Player,Cards,Point,Trap)),
        PlusPoint is Point + 10,
        assertz(player(Player,Cards,PlusPoint,Trap)),

        format('Player ~w mendapatkan 10 point karena ada unta yang menginjak trapnya ~n',[Player]),

        pindahStackUnta(Unta,NextPos,NewNext)
    ; true
    ),
    write('peta:'),nl,
    displayBoard,
    
    endCurrTurn,!,

    (NextPos = 0, Unta \== putih, Unta \== hitam ->
        finishGame,
        retract(isStarted)
    ; true),
    !.


jalankanUnta:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl,!.

jalankanUnta:-
    endTurn,
    write('Giliran Anda sudah selesai silakan jalankan perintah nextTurn'), nl,!.
