% 10_exercises.pl - prologexercise.pdf, questions 10-19

% 11. mathematics
perimeterrectangle(W, H, P) :- P is 2 * (W + H).
arearectangle(W, H, A) :- A is W * H.
perimetercircle(R, P) :- P is 2 * pi * R.
areadisk(R, A) :- A is pi * R ** 2.
degrees(Rad, Deg) :- Deg is Rad * 180 / pi.

% 12.
degreesToFahrenheit(C, F) :- F is C * 9 / 5 + 32.

% 13-14. given facts, plus adam so cousin and grandson have answers
father(john, paul).
father(jim, andrew).
father(john, bill).
father(adam, john).
father(adam, jim).

brother(X, Y) :- father(F, X), father(F, Y), X \= Y.
cousin(X, Y) :- father(FX, X), father(FY, Y), brother(FX, FY).
grandson(X, Y) :- father(Y, Z), father(Z, X).
descendent(X, Y) :- father(Y, X).
descendent(X, Y) :- father(Y, Z), descendent(X, Z).

% 15. f(x) = 1 if x = 1, 5 otherwise
f(1, 1) :- !.
f(_, 5).

% 16.
sumN(N, S) :- S is N * (N + 1) // 2.
sumNrec(0, 0).
sumNrec(N, S) :- N > 0, M is N - 1, sumNrec(M, S1), S is S1 + N.

% 17. member: see member1 in 8_lists.pl

% 18.
doubleAll([], []).
doubleAll([H|T], [H2|T2]) :- H2 is 2 * H, doubleAll(T, T2).

% 19. list predicates from the slides: see 8_lists.pl

% my tests
:- begin_tests(exercises).

% 10. is evaluates, = unifies, == compares terms, =:= compares values
test(q10_true) :-
    12 is 2*6, 14 =:= 2*7, 2+3 =:= 3+2, 14 =\= 2*6, 7-2 =\= 9-2,
    14 \== 2*7.
test(q10_unify_fails, [fail]) :- 14 = 2*7.
test(q10_term_equal_fails, [fail]) :- 14 == 2*7.
test(q10_terms_differ, [fail]) :- 2+3 == 3+2.
test(q10_not_unify_fails, [fail]) :- 12 \= 12.
test(q11_rectangle, [true(L == [14, 12])]) :-
    perimeterrectangle(3, 4, P), arearectangle(3, 4, A), L = [P, A].
test(q11_circle) :-
    perimetercircle(1, P), abs(P - 6.2832) < 0.001,
    areadisk(2, A), abs(A - 12.5664) < 0.001.
test(q11_degrees, [true(D =:= 180)]) :- degrees(pi, D).
test(q11_math_functions) :-
    X is sqrt(9), X =:= 3, Y is cos(0), Y =:= 1,
    Z is exp(0), Z =:= 1, W is log(1), W =:= 0, T is tan(0), T =:= 0.
test(q12_fahrenheit, [true(L == [32, 212, -40])]) :-
    degreesToFahrenheit(0, A), degreesToFahrenheit(100, B),
    degreesToFahrenheit(-40, C), L = [A, B, C].
test(q13_brother, [true(L == [paul-bill, bill-paul])]) :-
    findall(X-Y, (brother(X, Y), member(X, [paul, bill])), L).
test(q13_not_brother, [fail]) :- brother(paul, andrew).
test(q13_cousin, [nondet]) :- cousin(paul, andrew).
test(q13_grandson, [true(L == [paul, bill, andrew])]) :-
    findall(X, grandson(X, adam), L).
test(q13_descendents, [true(L == [john, jim, paul, bill, andrew])]) :-
    findall(X, descendent(X, adam), L).
test(q13_not_descendent, [fail]) :- descendent(adam, paul).
test(q15_f, [true(L == [1, 5, 5])]) :-
    f(1, A), f(0, B), f(9, C), L = [A, B, C].
test(q16_sumN_agree) :-
    forall(between(0, 20, N), (sumN(N, S), sumNrec(N, S))).
test(q16_sumN_100, [true(S == 5050)]) :- sumN(100, S).
test(q18_doubleAll, [true(L == [2, 4, -6])]) :- doubleAll([1, 2, -3], L).
test(q18_doubleAll_empty, [true(L == [])]) :- doubleAll([], L).

:- end_tests(exercises).
