% 6_functions.pl - slides 33-35 (explicit and recursive definitions)

% f(x) = if x=0 then 1 else 5
f(0, 1).
f(X, 5) :- X > 0.

% g(x) = 2*x
g(X, Y) :- Y is 2 * X.

factorial(0, 1).
factorial(N, Result) :- N > 0, M is N - 1,
    factorial(M, SubResult), Result is N * SubResult.

fib(0, 1).
fib(1, 1).
fib(N, R) :- N > 1, N1 is N - 1, N2 is N - 2, fib(N1, R1),
    fib(N2, R2), R is R1 + R2.

% slide 35: trace(factorial/2), factorial(4, X).

% my tests
:- begin_tests(functions).

test(f_zero, [true(X == 1), nondet]) :- f(0, X).
test(f_positive, [true(X == 5)]) :- f(3, X).
% slide version has no clause for negative x
test(f_negative, [fail]) :- f(-1, _).
test(g_double, [true(L == [0, 10, -6])]) :-
    g(0, A), g(5, B), g(-3, C), L = [A, B, C].
test(factorial_base, [nondet]) :- factorial(0, 1).
test(factorial_values, [true(L == [1, 1, 2, 6, 24, 120])]) :-
    findall(R, (between(0, 5, N), factorial(N, R)), L).
test(factorial_negative, [fail]) :- factorial(-1, _).
test(fib_values, [true(L == [1, 1, 2, 3, 5, 8, 13, 21])]) :-
    findall(R, (between(0, 7, N), fib(N, R)), L).
test(fib_wrong_answer, [fail]) :- fib(5, 7).

:- end_tests(functions).
