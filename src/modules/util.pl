indexOf(_, [], _, Idx):- 
    Idx = -1,!.
indexOf(Cnt, [H|_], Elmt, Idx):-
    H = Elmt, 
    Idx = Cnt,!.
indexOf(Cnt, [_|T], Elmt, Idx):-
    NextCnt is Cnt + 1,
    indexOf(NextCnt, T, Elmt, Idx),!.

setList(_,[],_,_,[]).
setList(Cnt, [_|T], Idx, Elmt, Result):-
    Cnt = Idx,
    append([Elmt], T, Result),!.
setList(Cnt,[H|T], Idx, Elmt, Result):-
    NextCnt is Cnt + 1,
    setList(NextCnt, T, Idx,  Elmt, TempResult),
    append([H], TempResult, Result).