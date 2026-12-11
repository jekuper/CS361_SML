% 5_arithmetic.pl - slide 32 (is, predefined functions, comparisons, types)
% The slide only lists built-ins, so this file is the queries from the slide.

% my tests
:- begin_tests(arithmetic).

test(is_assignment, [true(X == 9)]) :- X is 4 + 5.
test(sin_pi_half, [true(X =:= 1.0)]) :- X is sin(pi / 2).
test(functions, [true(L == [1, 3, 2, 7, -1, 4.0, 8])]) :-
    A is 7 mod 3, B is abs(-3), C is min(2, 5), D is max(2, 7),
    E is sign(-4), F is sqrt(16), G is 2 ^ 3,
    L = [A, B, C, D, E, F, G].
test(log_exp, [true(X =:= 1.0)]) :- X is log(exp(1)).
test(random_in_range) :- X is random(10), X >= 0, X < 10.
test(comparisons) :-
    2 + 3 =:= 3 + 2, 5 =\= 4, 3 > 2, 2 < 3, 3 >= 3, 3 =< 3.
test(compare_false, [fail]) :- 2 + 3 =\= 3 + 2.
test(type_checks) :-
    var(_), nonvar(a), integer(5), float(2.5), number(5),
    atom(hello), string("Hello").
test(type_check_false, [fail]) :- integer(2.5).

:- end_tests(arithmetic).
