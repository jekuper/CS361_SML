(* 5_pattern_matching.sml - slides 37-40 *)

fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];
reverse [1,2,3];

fun fact(0) = 1
  | fact(n) = n*fact(n-1);
fact(5);

(* slide calls reverse here; fixed to recurse on reverse1 *)
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];
reverse1 [1.5,2.5,3.5];

(* my tests *)
fact(0);
reverse ["a","b","c"];
reverse1 [[1],[2,3]];
