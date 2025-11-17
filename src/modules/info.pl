cekInfo :-
   isStarted,
   repeat,write('Masukkan nama pemain: '),
   read(Player),
   nl,
   (player(Player, Cards, Point, Trap)->
   format('Poin: ~d', [Point]), nl,
   format('Kartu: ~w', [Cards]), nl,
   format('Trap: ~d', [Trap]),
   nl
   ; format('Tidak ada player dengan nama ~w~n',[Player]), fail),!.

cekInfo:-
   \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl.
