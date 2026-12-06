(* 9_exercises.sml - SMLExercises.pptx *)

(* expressions of each type *)
(3, 4.5);                                  (* int * real *)
fun g(x:int, y:real) = x + trunc(y);       (* int * real -> int *)
g(3, 4.5);
[true, false];                             (* bool list *)
[[true], [false, true], []];               (* bool list list *)

(* x = 3 makes x an int; branches must match 3.0, so y is real *)
fun f(x,y) = if x = 3 then 3.0 else y;     (* int * real -> real *)
f(3, 1.0);
f(4, 1.0);

fun fib 0 = 1
  | fib 1 = 1
  | fib n = fib(n-1) + fib(n-2);
fib 10;

fun addFive [] = []
  | addFive (x::xs) = (x+5)::addFive xs;
addFive [1,2,3];

fun addFiveMap L = map (fn x => x+5) L;
addFiveMap [1,2,3];
