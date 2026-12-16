
import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TwoDouble29
abbrev F := Fin 5

-- Binary row cosets and minimum character representatives.
def bit (m i : Nat) : Bool := ((m >>> i) &&& 1) == 1
def wt (m n : Nat) : Nat := (List.range n).foldl (fun s i => if bit m i then s+1 else s) 0
def dot (a b : Nat) : Bool := wt (a &&& b) 4 % 2 == 1
def rowword (a : Nat) : Nat := (List.range 12).foldl
  (fun s i => if dot a (i+4) then s ||| (1 <<< i) else s) 0
def words : List Nat := [0, 2730, 3276, 1638, 3855, 1445, 963, 2409, 4080, 1370, 828, 2454, 255, 2645, 3123, 1689]
theorem word_list : words = (List.range 16).map rowword := by decide
def triples : List Nat := [7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 67, 69, 70, 73, 74, 76, 81, 82, 84, 88, 97, 98, 100, 104, 112, 131, 133, 134, 137, 138, 140, 145, 146, 148, 152, 161, 162, 164, 168, 176, 193, 194, 196, 200, 208, 224, 259, 261, 262, 265, 266, 268, 273, 274, 276, 280, 289, 290, 292, 296, 304, 321, 322, 324, 328, 336, 352, 385, 386, 388, 392, 400, 416, 448, 515, 517, 518, 521, 522, 524, 529, 530, 532, 536, 545, 546, 548, 552, 560, 577, 578, 580, 584, 592, 608, 641, 642, 644, 648, 656, 672, 704, 769, 770, 772, 776, 784, 800, 832, 896, 1027, 1029, 1030, 1033, 1034, 1036, 1041, 1042, 1044, 1048, 1057, 1058, 1060, 1064, 1072, 1089, 1090, 1092, 1096, 1104, 1120, 1153, 1154, 1156, 1160, 1168, 1184, 1216, 1281, 1282, 1284, 1288, 1296, 1312, 1344, 1408, 1537, 1538, 1540, 1544, 1552, 1568, 1600, 1664, 1792, 2051, 2053, 2054, 2057, 2058, 2060, 2065, 2066, 2068, 2072, 2081, 2082, 2084, 2088, 2096, 2113, 2114, 2116, 2120, 2128, 2144, 2177, 2178, 2180, 2184, 2192, 2208, 2240, 2305, 2306, 2308, 2312, 2320, 2336, 2368, 2432, 2561, 2562, 2564, 2568, 2576, 2592, 2624, 2688, 2816, 3073, 3074, 3076, 3080, 3088, 3104, 3136, 3200, 3328, 3584]
theorem triple_list : triples = (List.range 4096).filter (fun m => wt m 12 == 3) := by decide
def cls (m : Nat) : List Nat := (words.map (fun d => m ^^^ d)).filter (fun n => wt n 12 == 3)
def reps : List Nat := [7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 67, 69, 70, 73, 74, 76, 81, 82, 84, 88, 97, 98, 100, 104, 112, 131, 133, 134, 137, 138, 140, 145, 146, 148, 152, 161, 162, 164, 168, 176, 193, 194, 196, 200, 208, 224, 259, 261, 262, 265, 266, 268, 273, 274, 276, 280, 289, 290, 292, 296, 304, 321, 322, 324, 328, 336, 352, 385, 386, 388, 392, 400, 416, 448, 517, 518, 521, 522, 529, 530, 545, 546, 580, 584, 592, 608, 644, 648, 656, 672, 1027, 1036, 1044, 1064, 1072, 1089, 1154, 1216, 1792, 2072, 2084, 2114, 2177, 2816, 3328, 3584]
theorem rep_list : reps = triples.filter (fun m => (cls m).all (fun n => m <= n)) := by decide
def avoiding (m g : Nat) : Bool := (cls m).all (fun n => !bit n g)
def dual13 (d g : Nat) : Nat := if bit d g then d ||| (1 <<< 12) else d
def quartet (m g : Nat) : Nat := m ||| (1 <<< g)

theorem triple_count : triples.length = 220 := by decide
theorem class_count : reps.length = 116 := by decide
theorem class_distribution :
    (reps.filter (fun m => (cls m).length == 1)).length = 28 ∧
    (reps.filter (fun m => (cls m).length == 2)).length = 72 ∧
    (reps.filter (fun m => (cls m).length == 3)).length = 16 := by decide

theorem avoiding_count :
    (reps.filter (fun m => avoiding m 0)).length = 61 := by decide

-- In the duplicated 13-column code, adjoining g to an avoiding triple
-- gives exactly the quartets formed from the original minimum class,
-- and no representative of lower weight.
def quartet_ok (m g : Nat) : Bool :=
  if avoiding m g then
    words.all (fun d =>
      let n := quartet m g ^^^ dual13 d g
      if wt n 13 <= 4 then
        wt n 13 == 4 && !bit n 12 && bit n g &&
        (cls m).contains (n ^^^ (1 <<< g))
      else true) &&
    (cls m).all (fun n => words.any (fun d =>
       (quartet m g ^^^ dual13 d g) == quartet n g))
  else true
theorem minimum_quartet_classes :
    reps.all (fun m => quartet_ok m 0) = true := by decide

def low (d i : Nat) : Nat := if i == 0 || i == d then 0 else 1
def rep (d s : Nat) : Nat := ((List.range 4).find? (fun i => low d i == s)).getD 0
def g4pair (r d s k : Nat) : Nat × Nat :=
  let a := (r+1)%3
  let b := (r+2)%3
  let i := rep d s
  let j := rep d (1 ^^^ s ^^^ low d k)
  (((1 <<< (4*a+i)) ||| (1 <<< (4*a+(i^^^d))) ||| (1 <<< (4*r+k))),
   ((1 <<< (4*b+j)) ||| (1 <<< (4*b+(j^^^d))) ||| (1 <<< (4*r+(k^^^d)))))
def g4ok (r d s k : Nat) : Bool :=
  let (m,n) := g4pair r d s k
  m != n && (cls m).length == 2 && (cls m).contains n
theorem g4_minimum_classes :
    (List.range 3).all (fun r => [1,2,3].all (fun d =>
      [0,1].all (fun s => (List.range 4).all (g4ok r d s)))) = true := by decide


#print axioms minimum_quartet_classes
#print axioms g4_minimum_classes
end TwoDouble29
