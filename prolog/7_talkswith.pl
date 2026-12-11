% 7_talkswith.pl - slides 34, 36-37 (unification, evaluation, backtracking)

speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :- speaks(Person1, L),
    speaks(Person2, L), Person1 \= Person2.

% my tests
:- begin_tests(talkswith).

% slide 36: goal without variables
test(bob_allen, [fail]) :- talkswith(bob, allen).
% slide 37: goal with variables
test(who_talks_with_allen, [true(L == [mary])]) :-
    findall(Who, talkswith(Who, allen), L).
test(mary_bob, [nondet]) :- talkswith(mary, bob).
test(not_with_self, [fail]) :- talkswith(mary, mary).
test(all_pairs, [true(L == [allen-mary, bob-mary, mary-allen, mary-bob])]) :-
    findall(A-B, talkswith(A, B), L).

:- end_tests(talkswith).
