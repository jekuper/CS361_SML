(* 11_review_questions.sml - in-class review questions *)

(* Q1: SML types. ''a (equality types) is a subset of 'a (any type) *)
true;               (* bool *)
"nine";             (* string *)
3;                  (* int *)
1.5;                (* real *)
#"c";               (* char *)
(1.2, 7);           (* tuple: real * int *)
[1,2,3];            (* list: int list *)
fn x => x;          (* function: 'a -> 'a *)
fn (x,y) => x = y;  (* ''a * ''a -> bool *)
3 = 3;              (* int is an equality type *)
(* 1.2 = 1.2;  Error: real is not an equality type *)

(* Q2: core list functions *)
nil;
[];
hd [1,2,3];
tl [1,2,3];
1::nil;
[1,2] @ [3];

(* Q3: types *)
true orelse false;                                   (* bool *)
fun f1(n) = if n = true then 0 else 1;               (* bool -> int *)
f1(true);
f1(false);
f1(1 > 2);

fun f2(x,y) = if x = 0 then nil else [y]::[y]::nil;  (* int * 'a -> 'a list list *)
f2(0, "a");
f2(1, "a");
f2(5, 2.5);
(* y::[y]::nil (first version on the board) does not type check:
   y and [y] cannot be in the same list *)

(* Q4: add the elements of a list, int list -> int *)
fun sum([]) = 0
  | sum(h::t) = h + sum(t);
sum([]);
sum([1,2,3]);
sum([10,~4,6]);

fun sum2(L) =
  if L = [] then 0
  else hd(L) + sum2(tl(L));
sum2([]);
sum2([1,2,3]);
sum2([10,~4,6]);

(* Q5: factorial and length with patterns *)
fun fact(0) = 1
  | fact(n) = n*fact(n-1);
fact(3);
fact(0);
fact(6);

fun length([]) = 0
  | length(h::t) = 1 + length(t);  (* 'a list -> int *)
length([1.2, 3.0]);
length(["a"]);
length([]:int list);

fun lengthEq(L) = if L = nil then 0 else 1 + lengthEq(tl(L));  (* ''a list -> int *)
lengthEq([1,2,3]);
(* lengthEq([1.2, 3.0]);  Error: real is not an equality type *)

(* apply and map *)
fun apply(f,L) =
  if (L=[]) then []
  else f(hd(L))::(apply(f,tl(L)));   (* (''a -> 'b) * ''a list -> 'b list *)
fun isZero(x) = if x = 0 then true else false;
apply(isZero, [1,2,3]);
apply(isZero, [0,1,0]);
map isZero [1,2,3];                  (* map: ('a -> 'b) -> 'a list -> 'b list *)

(* traversals of the board tree:  2 / (3, 4) *)
datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun inorder(btempty) = []
  | inorder(bt(root,left,right)) = inorder(left) @ (root :: inorder(right));
fun preorder(btempty) = []
  | preorder(bt(root,left,right)) = root :: (preorder(left) @ preorder(right));
fun postorder(btempty) = []
  | postorder(bt(root,left,right)) = postorder(left) @ postorder(right) @ [root];

val t1 = bt(1, btempty, btempty);
val t2 = bt(2, bt(3,btempty,btempty), bt(4,btempty,btempty));
inorder(t2);    (* left 2 right *)
preorder(t2);   (* 2 left right *)
postorder(t2);  (* left right 2 *)
inorder(t1);
