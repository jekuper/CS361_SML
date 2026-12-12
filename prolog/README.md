# Prolog

Joe Sharipov - CS361 Fall 2026, Prolog

All the Prolog code from the Predicate Logic / Prolog slides, plus the
Prolog exercises sheet. Each file has the slide code followed by its tests.

| File | Topic | Slide pages | Tests |
|------|-------|-------------|-------|
| 1_socrates.pl | Aristotle syllogism, modus ponens | 7, 10 | 4 |
| 2_propositional.pl | Propositional logic program, resolution | 20, 25-26 | 4 |
| 3_royal_family.pl | Parent / grandparent rules | 21-22, 27-28 | 6 |
| 4_likes.pl | Facts, queries, closed world assumption | 29-31 | 5 |
| 5_arithmetic.pl | is, predefined functions, comparisons, type checks | 32 | 9 |
| 6_functions.pl | f, g, factorial, fib | 33-35 | 9 |
| 7_talkswith.pl | speaks / talkswith, backtracking | 34, 36-37 | 5 |
| 8_lists.pl | List patterns, built-ins, member, append | 38-40 | 10 |
| 9_cut.pl | Cut, bubble sort | 41-42 | 8 |
| 10_exercises.pl | prologexercise.pdf questions 10-19 | - | 21 |

81 tests in total, all passing (see `outputs/`).

## Running

Install [SWI-Prolog](https://www.swi-prolog.org), then load a file and query it:

```
swipl 6_functions.pl
?- factorial(4, X).
X = 24.
```

Run the tests of one file:

```
swipl -g run_tests -t halt 6_functions.pl
```

Run every file and save the results to `outputs/`:

```
sh run_tests.sh
```

Each file is loaded on its own because some names repeat between files
(`f/2`, `g/2`).

## Testing

The tests use PlUnit, the unit test library that ships with SWI-Prolog.
For each predicate I tested:

- the example query from the slide, with the answer the slide gives
- queries that must fail (closed world assumption, wrong answers)
- all answers of a query with `findall`, to check backtracking and answer order
- base cases and edge cases (0, negative numbers, empty lists)
- the cut: that it removes extra answers, and where it does not help
  (`f(0,5)` still succeeds in `9_cut.pl`)
- bubble sort compared against the built-in `msort`

## Slide fixes

- Slide 40: the two `append` clauses use different names (`append` and
  `append1`). Both clauses must use the same name; I used `append1`.
- Slide 41: `f(X,5) :-.` is a syntax error; written as `f(_, 5).`
- `member` and `append` are renamed `member1` and `append1` so they do not
  clash with the SWI-Prolog built-ins, which are tested separately.
