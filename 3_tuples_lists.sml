(* 3_tuples_lists.sml - slides 22-28, randomSML.txt *)

val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

#1(t1);
#1(t2);
#2(t2);
#2(#2(t2));
#3(t3);
(* #4(t3);  Error: operator and operand don't agree (t3 has only 3 fields) *)

[1,2,3];
[true,false,true];
[[1,2,3],[4,5],[6]];
(* [1,[2]];  Error: operator and operand don't agree (int vs int list) *)

[];
nil;

hd[1,2,3];
hd[[1,2],[3]];
tl[1,2,3];
tl[[1,2],[3]];
hd;
tl;

5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];
(* [1]::[2,3];  Error: operator and operand don't agree (int list :: int list) *)

[1,2,3]=[1,2,3];
[1,2]=[2,1];
tl[1] = [];

(* randomSML.txt *)
val t = (1, true, (1,2));
(* #5(t);  Error: t has only 3 fields *)

(* my tests *)
#1(#3(t));
"a"::["b","c"];
hd(tl[10,20,30]);
