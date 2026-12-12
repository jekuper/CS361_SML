% 9_cut.pl - slides 41-42 (cut, bubble sort)

% slide writes "f(X,5) :-." which is a syntax error
f(0, 1) :- !.
f(_, 5).

bsort(L, S) :- append(U, [A, B|V], L), B < A, !,
    append(U, [B, A|V], M), bsort(M, S).
bsort(L, L).

% my tests
:- begin_tests(cut).

test(f_zero_one_answer, [true(L == [1])]) :- findall(X, f(0, X), L).
test(f_other, [true(X == 5)]) :- f(7, X).
% unlike slide 33, the cut version also covers negative x
test(f_negative, [true(X == 5)]) :- f(-2, X).
% the cut only runs after the head matches, so f(0,5) still succeeds
test(f_zero_five) :- f(0, 5).
test(bsort_slide, [true(S == [1, 2, 3, 5])]) :- bsort([5, 2, 3, 1], S).
test(bsort_one_answer, [true(L == [[1, 2, 3, 5]])]) :-
    findall(S, bsort([5, 2, 3, 1], S), L).
test(bsort_edge_cases, [true(L == [[], [7], [1, 2, 3], [1, 2, 3, 3]])]) :-
    bsort([], A), bsort([7], B), bsort([1, 2, 3], C), bsort([3, 1, 3, 2], D),
    L = [A, B, C, D].
test(bsort_matches_msort) :-
    forall(member(L, [[4, -1, 0, 9, 2], [2, 2, 1], [10, 9, 8, 7, 6, 5]]),
           (bsort(L, S), msort(L, S))).

:- end_tests(cut).
