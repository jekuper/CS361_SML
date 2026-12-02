(* 2_recursion.sml - slides 19-20, randomSML.txt *)

fun factorial(x) = if x=0 then 1
  else x*factorial(x-1);
factorial(5);
factorial(10);

fun gcd(m,n):int = if m=n then n
  else if m>n then gcd(m-n,n)
  else gcd(m,n-m);
gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);

(* randomSML.txt *)
fun max2(x,y) = if (x>y) then x else y;
max2(5,8);

fun fact(n) = if n = 0 then 1 else n*fact(n-1);
(* fact(13);  uncaught exception Overflow on 32-bit SML/NJ (13! > 2^31) *)
fact(12);

fun fib(n) = if n = 0 orelse n = 1 then 1 else fib(n-1) + fib(n-2);
fib(27);

(* my tests *)
fact(0);
gcd(48,18);
max2(~3,~7);
fib(10);
