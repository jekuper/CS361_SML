% 8_lists.pl - slides 38-40 (lists, built-ins, member, append)
% Named member1 and append1 so they do not clash with the built-ins.

member1(X, [X|_]).
member1(X, [_|Y]) :- member1(X, Y).

% slide mixes append and append1, both clauses must use the same name
append1([], X, X).
append1([H|T], Y, [H|Z]) :- append1(T, Y, Z).

% my tests
:- begin_tests(lists).

test(list_patterns) :-
    [X, Y] = [1, 2], X == 1, Y == 2,
    [_, _, Z] = [a, b, c], Z == c,
    [H|T] = [1, 2, 3], H == 1, T == [2, 3].
test(builtins, [true(L == [[1, 2, 3], 3, [3, 2, 1], [1, 2, 3]])]) :-
    append([1], [2, 3], A), length(A, N), reverse(A, R),
    sort([3, 1, 2, 3, 1], S), L = [A, N, R, S].
test(member1_head, [nondet]) :- member1(a, [a, b, c]).
test(member1_last, [nondet]) :- member1(c, [a, b, c]).
test(member1_missing, [fail]) :- member1(d, [a, b, c]).
test(member1_empty, [fail]) :- member1(_, []).
test(member1_enumerates, [true(L == [a, b, a])]) :-
    findall(X, member1(X, [a, b, a]), L).
test(append1_slide, [true(L == [english, russian, spanish])]) :-
    append1([english, russian], [spanish], L).
test(append1_empty, [true(L == [])]) :- append1([], [], L).
test(append1_splits, [true(L == [[]-[1, 2], [1]-[2], [1, 2]-[]])]) :-
    findall(X-Y, append1(X, Y, [1, 2]), L).

:- end_tests(lists).
