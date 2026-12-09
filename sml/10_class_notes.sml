(* 10_class_notes.sml - in-class examples not on the slides *)

1 + 5;
1.0;
true orelse false;
20 mod 2;
7 mod 2;

(* type annotation: real instead of int *)
fun double(x:real) = x*2.0;
double(3.0);
double(0.5);
double(~1.5);

(* without :real, < defaults to int *)
fun minInt(x,y) = if x < y then x else y;
fun min(x:real, y) = if x < y then x else y;
minInt(4,9);
min(2.5,1.5);
min(3.0,3.0);
min(~1.0,0.0);

(* sum of the first n numbers: int -> int *)
fun sum(n) = if n = 0 then 0 else n + sum(n-1);
sum(10);
sum(0);
sum(100);

fun sum_list(L) =
  if L = [] then 0
  else hd(L) + sum_list(tl(L));
sum_list([]);
sum_list([1,2,3,4]);
sum_list([~5,5,10]);

fun filter_even(L) =
  if L = [] then []
  else if hd(L) mod 2 = 0 then hd(L)::filter_even(tl(L))
  else filter_even(tl(L));
filter_even([]);
filter_even([1,2,3,4,5,6]);
filter_even([1,3,5]);

(* map with a non-trivial function; map f is itself a function *)
fun f(x) = if x = 0 then 1 else 5;
map f [1,2,4];
map f [0,3,0];
map f;
val fAll = map f;
fAll [];

(* small BST to test lookup *)
datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun lookup(btempty, _) = false
  | lookup(bt(root:int,left,right),x:int) =
      if x = root then true
      else if x <= root then lookup(left,x)
      else lookup(right,x);

btempty;
val small = bt(5, bt(3,btempty,btempty), bt(8,btempty,btempty));
lookup(small, 8);
lookup(small, 4);
lookup(small, 3);

(* not a BST: lookup misses 3 even though it is in the tree *)
val notBst = bt(2, bt(3,btempty,btempty), bt(4,btempty,btempty));
lookup(notBst, 3);
