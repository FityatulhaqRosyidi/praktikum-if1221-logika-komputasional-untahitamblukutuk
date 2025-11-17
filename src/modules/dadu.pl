
rollTheDice(CamelList, RandCamel, RandNumber) :- 
  nl, write('Dadu Dikocok...'), nl, nl, 

  % Get Random Camel
  random(0, 5, Index1),
  nth0(Index1, CamelList, RandCamel),
  write('Dadu Warna: '), write(RandCamel), nl,

  % Get Random Number 
  random(0, 6, Index2),
  nth0(Index2, [1,2,3,4,5,6], RandNumber),
  format('Dadu Angka: ~d', [RandNumber]), nl.

test :-
  rollTheDice(['Merah','Kuning','Hijau','Biru','Putih'], Camel, Number),
  write(Camel).
