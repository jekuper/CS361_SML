% 4_likes.pl - slides 29-31 (facts and queries)

likes(john, mary).
likes(mary, sue).
likes(mary, tom).

% my tests
:- begin_tests(likes).

test(people_mary_likes, [true(L == [sue, tom])]) :-
    findall(X, likes(mary, X), L).
test(who_likes_mary, [true(L == [john])]) :-
    findall(X, likes(X, mary), L).
test(ground_fact) :- likes(john, mary).
test(not_symmetric, [fail]) :- likes(mary, john).
% closed world assumption: unknown facts are false
test(closed_world, [fail]) :- likes(bob, _).

:- end_tests(likes).
