% 3_royal_family.pl - slides 21-22, 27-28 (parent and grandparent)

p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).

% my tests
:- begin_tests(royal_family).

test(victoria_grandparent_of_george5) :- g(victoria, george5).
test(grandchildren_of_victoria, [true(L == [george5])]) :-
    findall(X, g(victoria, X), L).
test(grandparents_of_george6, [true(L == [edward7, alexandra])]) :-
    findall(X, g(X, george6), L).
test(not_grandparent, [fail]) :- g(victoria, elizabeth2).
test(parent_is_not_grandparent, [fail]) :- g(edward7, george5).
test(all_pairs_count, [true(N == 4)]) :-
    findall(X-Y, g(X, Y), L), length(L, N).

:- end_tests(royal_family).
