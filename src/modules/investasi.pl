:- dynamic(investation/2).

deleteElement([], _, []) :- !.
deleteElement([A|L], A, Result) :- deleteElement(L, A, Result),!.
deleteElement([B|L], A, [B|Tail]) :- deleteElement(L, A, Tail).

insert([], E, [E]) :- !.
insert([X|Xs], E, [X|Tail]) :- insert(Xs, E, Tail).

investation(merah, []).
investation(kuning, []).
investation(hijau, []).
investation(biru, []).

in([], _) :- !,fail.
in([X|Xs],E) :- X = E ; in(Xs, E).

head([], _) :- fail.
head([X|_], X).

tail([], []) :- !.
tail([_|Xs], Xs).

papan_investasi :-
    write('Papan investasi pada unta merah saat ini:'), nl,
    printInvestation(merah), nl,
    write('Papan investasi pada unta kuning saat ini:'), nl,
    printInvestation(kuning), nl,
    write('Papan investasi pada unta hijau saat ini:'), nl,
    printInvestation(hijau), nl,
    write('Papan investasi pada unta biru saat ini:'), nl,
    printInvestation(biru).

printInvestation(Unta) :-
    investation(Unta, Investors),
    write('+---------------------+'), nl,
    write('|   INVESTASI UNTA    |'), nl,
    write('+---------------------+'), nl,
    printHelper(Investors, 1).

printHelper(Investors, I) :-
    (Investors = []
    -> ((I = 1
        -> write('Belum ada investasi'), nl
        ; true), !)
    ; (head(Investors, H),
        tail(Investors, T),
        format("~d. ~w", [I, H]),
        nl,
        I2 is I + 1,
        printHelper(T, I2), !)).

investasi :- 
    isStarted,
    \+ endTurn,
    currPlayer([P|_]),
    invest(P),
    endCurrTurn , ! .


investasi:-
    \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl.

investasi:-
    endTurn,
    write('Giliran Anda sudah selesai silakan jalankan perintah nextTurn'), nl, ! .

invest(Player) :-
    player(Player, Cards, Point, Trap),
    repeat, write('Pilih warna unta untuk investasi (merah, kuning, hijau, biru): '),
    read(Unta),
    (\+ investation(Unta, _) -> write('Warna unta tidak valid!'), nl ,fail;!, true),
    (in(Cards, Unta)
    -> (retract(investation(Unta, A)),
        insert(A, Player, ResA),
        assertz(investation(Unta, ResA)), 
        retract(player(Player, Cards, Point, Trap)),
        deleteElement(Cards, Unta, ResCards),
        assertz(player(Player, ResCards, Point, Trap)),
        format('Investasi berhasil! ~w telah berinvestasi pada unta ~w', [Player, Unta]), nl,
        format('~w masuk ke daftar investasi unta ~w', [Player, Unta]), nl)
    ; (format('Gagal! ~w sudah berinvestasi pada unta ~w sebelumnya.', [Player, Unta]), nl),fail),
    format('Papan investasi pada unta ~w saat ini:', [Unta]), nl,
    printInvestation(Unta).
