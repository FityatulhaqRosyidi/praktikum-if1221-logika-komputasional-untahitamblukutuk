:- dynamic(currPlayer/1).
:- dynamic(endGame/0).
:- dynamic(endTurn/0).


% endTurn.

tentukanUrutan(Cnt,Result):- Cnt < 1, append([],[],Result) ,! .
tentukanUrutan(Cnt,Result):-
    Count is Cnt mod 16,
    papan(Count, L),
    Next is (Count + 15) mod 16,
    tentukanUrutan(Next,TempResult),
    append(L,TempResult,Result).

tentukanUrutanInvestasi(_,[], _ , _):-!.
tentukanUrutanInvestasi(Unta,[Player|T],RewardAwal,UrutanInvest):-
    (UrutanInvest =:= 0 -> 
        retract(player(Player, Cards, Point, Trap)),
        assertz(player(Player, Cards, Point + RewardAwal, Trap)),
        NextUI is UrutanInvest + 1,
    tentukanUrutanInvestasi(Unta, T, 10, NextUI)
    ; UrutanInvest =:= 1  -> 
        retract(player(Player, Cards, Point, Trap)),
        assertz(player(Player, Cards, Point + RewardAwal, Trap)),
        NextUI is UrutanInvest + 1,
    tentukanUrutanInvestasi(Unta, T, 5, NextUI )
    ; UrutanInvest =:= 2  ->      
        retract(player(Player, Cards, Point, Trap)),
        assertz(player(Player, Cards, Point + RewardAwal, Trap)),
        tNextUI is UrutanInvest + 1,
    tentukanUrutanInvestasi(Unta, T, 0, NextUI )
    
    ;   UrutanInvest =:= 3  ->      
        retract(player(Player, Cards, Point, Trap)),
        assertz(player(Player, Cards, Point + RewardAwal, Trap)),
        NextUI is UrutanInvest + 1,
    tentukanUrutanInvestasi(Unta, T, 0, NextUI )
    ),format('~w mendapatkan ~w point karena berinvestasi kepada unta ~w~n~n',[Player, RewardAwal, Unta]),!.


countInvest([],_):-!.
countInvest([Unta|T], UrutanUnta):-
    ( Unta \== hitam, Unta \== putih ->
        (UrutanUnta =:= 0 -> 
            RewardAwal = 50,
            investation(Unta,ListInvestor),
            tentukanUrutanInvestasi(Unta,ListInvestor,RewardAwal,0),
            NextUU is UrutanUnta + 1,
            countInvest(T,NextUU)
        ; UrutanUnta =:= 1 -> 
            RewardAwal = 30,
            investation(Unta,ListInvestor),
            tentukanUrutanInvestasi(Unta, ListInvestor, RewardAwal,0),
            NextUU is UrutanUnta + 1,
            countInvest(T,NextUU)
        ; 
            RewardAwal = 20,
            investation(Unta,ListInvestor),
            tentukanUrutanInvestasi(Unta, ListInvestor, RewardAwal,0),
            NextUU is UrutanUnta + 1,
            countInvest(T,NextUU)
         )
    ; countInvest(T,UrutanUnta)
        ),!.

determineWinner([Player], MaxPoint):- player(Player,_,Point,_), MaxPoint = Point.
determineWinner([Player|T], MaxPoint):-
    player(Player,_,Point,_),
    determineWinner(T,Temp),
    (Point >= Temp ->
        MaxPoint = Point
    ;   MaxPoint = Temp),!.

infoAll([Player]):-
    player(Player,_,Point,_),
    format('~w: ~d ~n',[Player, Point]), !.
infoAll([Player|T]):-
    player(Player,_,Point,_),
    format('~w: ~d ~n',[Player, Point]), !,
    infoAll(T),!.


finishGame:- 
    tentukanUrutan(16,Result),
    countInvest(Result, 0),
    playerTurn(LP),
    determineWinner(LP,MaxPoint),
    player(Player,_,MaxPoint,_),!,
    write('Point akhir para player: '),nl,
    infoAll(LP),
    format('Pemenangnya adalah ~w dengan ~d points',[Player,MaxPoint]),!.


nextTurn :-
    isStarted,
    endTurn,
    (\+ currPlayer(_) -> playerTurn(X), assertz(currPlayer(X)); true),
    currPlayer([H|_]),
    godsHand,
    format('Giliran ~w ~n', [H]),
    write('Pilih Aksimu !!! Kamu bisa melakukan : '), nl,
    write('    1. Jalankan Unta                   [ jalankanUnta ]'), nl,
    write('    2. Investasi (Judi Jirrr)          [   investasi  ]'), nl,
    write('    3. Pasang Trap                     [  pasangTrap  ]'), nl,
    write('    4. Tampilkan Map                   [ displayBoard ]'), nl,
    write('    5. Tampilkan Data Pengguna         [    cekInfo   ]'), nl,
    write('    6. Skip (Player Selanjutnya)       [   nextTurn   ]'), nl,
    retract(endTurn),!.

nextTurn:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl.

endCurrTurn :-  
    isStarted,
    currPlayer([X|T]),
    format('Turn ~w Selesai !~n', [X]),
    retract(currPlayer([X|T])),
    (T \= [] -> assertz(currPlayer(T)); true),
    assertz(endTurn).

endCurrTurn:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl.
