(* 4_list_functions.sml - slides 29-36, randomSML.txt *)

fun concat(x,y) = if x=[] then y
  else hd(x)::concat(tl(x),y);
concat([1,2],[3]);
concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);
concat([],[]);  (* warning: value restriction, dummy type *)
[1,2,3]=1::[2,3];
[1,2] @ [3];

fun length(L) =
  if (L=nil) then 0
  else 1+length(tl(L));
length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];
length([1,7,5]);

fun doubleall(L) =
  if L=[] then []
  else (2*hd(L))::doubleall(tl(L));
doubleall[1,3,5,7];

fun reverse(L) =
  if L = nil then nil
  else reverse(tl(L)) @ [hd(L)];
reverse [1,2,3];
reverse nil;  (* warning: value restriction, dummy type *)

(* slide 36 *)
(1,2) = (2,3);
[1,2] = [1,2,3];
[1,2] <> [1,2,3];
(* 1.2 = 1.2;  Error: equality type required (real is not an equality type) *)

(* randomSML.txt: true if the list is empty, false otherwise *)
fun isEmpty [] = true
  | isEmpty _ = false;
isEmpty [];
isEmpty [1,2];
isEmpty [[]];

(* my tests *)
length([]:int list);
reverse ["a","b","c"];
doubleall [];
