
printList([]) :- 
  write('[  ]').
printList([X]) :-
  write('['),
  mapper(X,Y),
  write(Y), 
  write(']').
printList([X|Xs]) :-
  write('['), 
  mapper(X,Y),
  write(Y), 
  printElements(Xs).

printElements([]) :-
  write(']'). 
printElements([X|Xs]) :-
  write(', '),
  mapper(X,Y),
  write(Y), 
  printElements(Xs).

printListStart([]) :- 
  write('[  ]').
printListStart([X]) :-
  write('['), 
  mapper(X,Y),
  write(Y), 
  write(']').
printListStart([X|Xs]) :-
  write('['), 
  mapper(X,Y),
  write(Y), 
  printElementsStart(Xs).
  
printElementsStart([]) :-
  write(']'). 
printElementsStart([X|Xs]) :-
  write('  '),
  mapper(X,Y),
  write(Y), 
  printElementsStart(Xs).

spacer(LenL,NSpace):-
  (LenL =:= 0 ->
    NSpace = 10
    ; LenL =:= 1 ->
    NSpace = 10
    ; NSpace is 10 - (LenL - 1)* 2).



printTrap(NomorPapan):-
  (papanTrap(NomorPapan, 1) -> write('(>)');
  papanTrap(NomorPapan, 2) -> write('(<)');
  write('( )')).

displayBoard :- 
  isStarted,
  % Upper Block

  displayLine,nl,

  write('|'), loopChar(11, ' '), write('S/F'), loopChar(11, ' '),
  write('|'), loopChar(12, ' '), write('A'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('B'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('C'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('D'), loopChar(12, ' '), write('|'),nl,
  papan(0,L0),
  length(L0,Len0),
  reverse(L0,RL0),
  spacer(Len0,S0),
  write('|'), loopChar(S0+1, ' '), printListStart(RL0), loopChar(S0, ' '),
  papan(1, L1),
  length(L1,Len1),
  reverse(L1,RL1),
  spacer(Len1,S1),
  write('|'), loopChar(S1+1, ' '), printList(RL1), loopChar(S1, ' '),
  papan(2, L2),
  length(L2,Len2),
  reverse(L2,RL2),
  spacer(Len2,S2),
  write('|'), loopChar(S2+1, ' '), printList(RL2), loopChar(S2, ' '),
  papan(3, L3),
  length(L3,Len3),
  reverse(L3,RL3),
  spacer(Len3,S3),
  write('|'), loopChar(S3+1, ' '), printList(RL3), loopChar(S3, ' '),
  papan(4, L4),
  length(L4,Len4),
  reverse(L4,RL4),
  spacer(Len4,S4),
  write('|'), loopChar(S4+1, ' '), printList(RL4), loopChar(S4, ' '),write('|'),nl,

  write('|'), loopChar(11, ' '), write('   '), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(1), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(2), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(3), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(4), loopChar(11, ' '), write('|'),nl,
  
  displayLine, nl,

  % Second Block
  
  write('|'), loopChar(12, ' '), write('O'), loopChar(12, ' '), write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(12, ' '), write('E'), loopChar(12, ' '), write('|'), nl,

  papan(15, L15),
  length(L15,Len15),
  reverse(L15,RL15),
  spacer(Len15,S15),
  write('|'), loopChar(S15+1, ' '), printList(RL15), loopChar(S15, ' '), write('|'),

  loopChar(25*3 + 2, ' '),
  papan(5, L5),
  length(L5,Len5),
  reverse(L5,RL5),
  spacer(Len5,S5),
  write('|'), loopChar(S5+1, ' '), printList(RL5), loopChar(S5, ' '), write('|'), nl,

  write('|'), loopChar(11, ' '), printTrap(15), loopChar(11, ' '),write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(11, ' '), printTrap(5), loopChar(11, ' '),write('|'), nl,

  displayShortLine,
  loopChar(25*3 + 2, ' '),
  displayShortLine, nl,

  % Middle Block

  write('|'), loopChar(12, ' '), write('N'), loopChar(12, ' '), write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(12, ' '), write('F'), loopChar(12, ' '), write('|'), nl,

  papan(14, L14),
  length(L14,Len14),
  reverse(L14,RL14),
  spacer(Len14,S14),
  write('|'), loopChar(S14+1, ' '), printList(RL14), loopChar(S14, ' '), write('|'),
  loopChar(30,' '), write('CAMEL POP!'), loopChar(37, ' '),
  papan(6, L6),
  length(L6,Len6),
  reverse(L6,RL6),
  spacer(Len6,S6),
  write('|'), loopChar(S6+1, ' '), printList(RL6), loopChar(S6, ' '), write('|'), nl,

  write('|'), loopChar(11, ' '), printTrap(14), loopChar(11, ' '),write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(11, ' '), printTrap(6), loopChar(11, ' '),write('|'), nl,

  displayShortLine,
  loopChar(25*3 + 2, ' '),
  displayShortLine, nl,

  % Quarter Block

  write('|'), loopChar(12, ' '), write('M'), loopChar(12, ' '), write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(12, ' '), write('G'), loopChar(12, ' '), write('|'), nl,

  papan(13, L13),
  length(L13,Len13),
  reverse(L13,RL13),
  spacer(Len13,S13),
  write('|'), loopChar(S13+1, ' '), printList(RL13), loopChar(S13, ' '), write('|'),
  loopChar(25*3 + 2, ' '),
  papan(7, L7),
  length(L7,Len7),
  reverse(L7,RL7),
  spacer(Len7,S7),
  write('|'), loopChar(S7+1, ' '), printList(RL7), loopChar(S7, ' '), write('|'), nl,

  write('|'), loopChar(11, ' '), printTrap(13), loopChar(11, ' '),write('|'),
  loopChar(25*3 + 2, ' '),
  write('|'), loopChar(11, ' '), printTrap(7), loopChar(11, ' '),write('|'), nl,

  % Lower Block

  displayLine,nl,

  write('|'), loopChar(12, ' '), write('L'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('K'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('J'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('I'), loopChar(12, ' '),
  write('|'), loopChar(12, ' '), write('H'), loopChar(12, ' '), write('|'),nl,

  papan(12, L12),
  length(L12,Len12),
  reverse(L12,RL12),
  spacer(Len12,S12),
  write('|'), loopChar(S12+1, ' '), printList(RL12), loopChar(S12, ' '),
  papan(11, L11),
  length(L11,Len11),
  reverse(L11,RL11),
  spacer(Len11,S11),
  write('|'), loopChar(S11+1, ' '), printList(RL11), loopChar(S11, ' '),
  papan(10, L10),
  length(L10,Len10),
  reverse(L10,RL10),
  spacer(Len10,S10),
  write('|'), loopChar(S10+1, ' '), printList(RL10), loopChar(S10, ' '),
  papan(9, L9),
  length(L9,Len9),
  reverse(L9,RL9),
  spacer(Len9,S9),
  write('|'), loopChar(S9+1, ' '), printList(RL9), loopChar(S9, ' '),
  papan(8, L8),
  length(L8,Len8),
  reverse(L8,RL8),
  spacer(Len8,S8),
  write('|'), loopChar(S8+1, ' '), printList(RL8), loopChar(S8, ' '), write('|'),nl,

  write('|'), loopChar(11, ' '), printTrap(12), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(11), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(10), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(9), loopChar(11, ' '),
  write('|'), loopChar(11, ' '), printTrap(8), loopChar(11, ' '), write('|'),nl,
  
  displayLine, nl,!.

displayBoard:-
  \+ isStarted,
    write('Anda Belum Menjalankan Game'), nl,!.


displayLine :-  % display long line
  loopChar(5, '+-------------------------'), write('+').

displayShortLine :- % display shorter line
  write('+'),
  loopChar(25, '-'),
  write('+').

loopChar(0, _) :- !.  % just display looping char
loopChar(X, Char) :- 
  write(Char),
  NX is X - 1,
  loopChar(NX, Char).
