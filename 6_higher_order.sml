(* 6_higher_order.sml - slides 41-44 *)

fun apply(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;
apply(square,[2,3,4]);

fun double(x) = 2*x;
apply(double,[1,3,5,7]);

map;
map square [2,3,4];

fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);
exp(2,10);

(* slide has exp1 x y-1, which parses as (exp1 x y)-1 and never ends *)
fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);
exp1 2 10;

val pow3 = exp1 3;
pow3 4;
val pow10 = exp1 10;
pow10 3;

(* my tests *)
map (fn x => x+5) [1,2,3];
apply(fn s => s ^ "!", ["hi","yo"]);
map pow3 [0,1,2];
