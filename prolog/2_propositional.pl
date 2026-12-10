% 2_propositional.pl - slides 20, 25-26 (propositional logic program)

e.
f.
b.
c :- a, b.
a :- e, f.

% my tests
:- begin_tests(propositional).

test(goal_c) :- c.
test(subgoal_a) :- a.
test(subgoals_e_f_b) :- e, f, b.
test(not_c_fails, [fail]) :- \+ c.

:- end_tests(propositional).
