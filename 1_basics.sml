(* 1_basics.sml - slides 7, 13-18 *)

3;
3+2;
Math.sqrt(2.0);
not(true);
true andalso false;

val three = 3;
three;
val five = 3+2;
three + five;

fun double(x) = 2*x;
double(222);
(* double(2.0);  Error: operator and operand don't agree [tycon mismatch] (int vs real) *)

fun max3(x:int,y:int,z:int) =
  if ((x>y) andalso (x>z)) then x
  else (if (y>z) then y else z);
max3(3,2,2);

(* slide 7 *)
fun f(x,y) = x*x+y+1.5;
f(2.0,1.0);

(* my tests *)
double(0);
max3(1,5,9);
f(0.5,0.25);
