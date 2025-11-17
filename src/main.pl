:- include('modules/init.pl').
:- include('modules/info.pl').
:- include('modules/map.pl').
:- include('modules/unta.pl').
:- include('modules/trap.pl').
:- include('modules/turn.pl').
:- include('modules/investasi.pl').
:- include('modules/util.pl').
:- include('modules/godshand.pl').


startGame :-
    isStarted -> 
    (
        write('Kamu telah memulai game sebelumnya!\n'),
        write('Apakah ingin memulai permainan yang baru dengan:\n'),
        write('1. Pemain baru\n'),
        write('2. Pemain yang sama\n'),
        write('3. Batal\n'),
        write('Masukkan Pilihanmu : '),
        read(Ans), nl,
        handleAnswer(Ans)
    );
    player(_,_,_,_) -> 
    (
        write('Apakah ingin memulai permainan yang baru dengan:\n'),
        write('1. Pemain baru\n'),
        write('2. Pemain yang sama\n'),
        write('3. Batal\n'),
        write('Masukkan Pilihanmu : '),
        read(Ans), nl,
        handleAnswer(Ans)
    );
    (
        displayGameTitle,
        init,
        !
    ).

handleAnswer(1) :- 
    write('Permainan akan dimulai lagi dengan pemain baru!\n'),
    retract(endTurn),
    init.

handleAnswer(2) :- 
    write('Permainan akan dimulai lagi dengan pemain yang sama!\n\n'),
    assertz(isStarted),
    resetGame.

handleAnswer(3) :- !.

handleAnswer(_) :- 
    write('Pilihan tidak valid! Silakan coba lagi.\n'),
    startGame.

displayGameTitle :-
    write(' ________  ________  _____ ______  _______   ___               ________  ________  ________  ___  ___   '), nl,
    write('|\\   ____\\|\\   __  \\|\\   _ \\  _  \\|\\  ___ \\ |\\  \\             |\\   __  \\|\\   __  \\|\\   __  \\|\\  \\|\\  \\  '), nl,
    write('\\ \\  \\___|\\ \\  \\|\\  \\ \\  \\\\__\\ \\  \\ \\   __/|\\ \\  \\            \\ \\  \\|\\  \\ \\  \\|\\  \\ \\  \\|\\  \\ \\  \\ \\  \\ '), nl,
    write(' \\ \\  \\    \\ \\   __  \\ \\  \\|__| \\  \\ \\  \\_|/_\\ \\  \\            \\ \\   ____\\ \\  \\\\\\  \\ \\   ____\\ \\  \\ \\  \\'), nl,
    write('  \\ \\  \\____\\ \\  \\ \\  \\ \\  \\   \\ \\  \\ \\  \\_|\\ \\ \\  \\____        \\ \\  \\___|\\ \\  \\\\\\  \\ \\  \\___|\\ \\__\\ \\__\\'), nl,
    write('   \\ \\_______\\ \\__\\ \\__\\ \\__\\   \\ \\__\\ \\_______\\ \\_______\\       \\ \\__\\    \\ \\_______\\ \\__\\    \\|__|\\|__|'), nl,
    write('    \\|_______|\\|__|\\|__|\\|__|    \\|__|\\|_______|\\|_______|        \\|__|     \\|_______|\\|__|        ___  ___'), nl,
    write('                                                                                                   |\\__\\|\\__\\'), nl,
    write('                                                                                                   \\|__|\\|__|'), nl, nl, nl.

