godsHand :-
    random(1, 200, Chance),
    (Chance =< 10 ->
        write('Tuhan telah berkehendak.... \n'),
        write('Dan dinamika petak berubah.. \n'),
        nl,
        random(1, 16, RandNum),
        papan(RandNum, Camels),
        (Camels \= [] ->
            last(Camels, TopCamel),
            random(0, 16, GridTo),

            posisiUnta(TopCamel, GridFrom),
            pindahPosisi(TopCamel, GridTo),

            papan(GridFrom,L1),
            deleteObjInList(L1, TopCamel,Sisa),
            retractall(papan(GridFrom,L1)),
            assertz(papan(GridFrom,Sisa)),
            papan(GridTo,L2),
            append([TopCamel],L2,Hasil),
            retractall(papan(GridTo,L2)),
            assertz(papan(GridTo,Hasil)),
            format('Unta ~w telah dipindahkan dari petak ~w ke petak ~w\n', [TopCamel, GridFrom, GridTo])
        ;
            write('Tidak ada unta di petak yang dipilih Tuhan. Bersyukurlah... atau tidak...\n\n\n')
        )
    ;
        true
    ).
