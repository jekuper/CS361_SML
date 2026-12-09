% 1_socrates.pl - slides 7, 10 (Aristotle syllogism, modus ponens)

man(socrates).
mortal(X) :- man(X).

% my tests
:- begin_tests(socrates).

test(socrates_is_mortal) :- mortal(socrates).
test(plato_not_known, [fail]) :- mortal(plato).
test(who_is_mortal, [true(L == [socrates])]) :- findall(X, mortal(X), L).
test(unify_gives_socrates, [true(X == socrates)]) :- man(X).

:- end_tests(socrates).
