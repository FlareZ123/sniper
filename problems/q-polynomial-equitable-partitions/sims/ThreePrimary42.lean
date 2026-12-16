import Std

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ThreePrimary42

abbrev Part := List Nat
abbrev Pair := Nat × Nat

def partitions : List Part :=
  [[0,0,0,0],[0,0,0,1],[0,0,1,0],[0,0,1,1],[0,0,1,2],
   [0,1,0,0],[0,1,0,1],[0,1,0,2],[0,1,1,0],[0,1,1,1],
   [0,1,1,2],[0,1,2,0],[0,1,2,1],[0,1,2,2],[0,1,2,3]]

def samePair (p : Part) (a b : Pair) : Bool :=
  let x := p[a.1]!
  let y := p[a.2]!
  let u := p[b.1]!
  let v := p[b.2]!
  (x == u && y == v) || (x == v && y == u)

def refines (p q : Part) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    p[i]! != p[j]! || q[i]! == q[j]!

def low : List Pair := [(0,0),(0,1),(0,2),(1,1),(1,2)]
def edge : List Pair := [(1,1),(1,2),(1,3),(2,2),(2,3)]

-- A=(unit,unit,low) and B=(low,low,unit) have pair (0,1).
-- U=(unit,unit,unit) has pair (1,2). X,Y are the two other
-- upper corners, C,D the corresponding lower corners.
def admissible (p q r : Part) : Bool :=
  r[0]! == r[2]! && r[0]! != r[1]! &&
  (r[3]! == r[0]! || r[3]! == r[1]!) &&
  !(refines p q) && !(refines q p) && !(refines r p) && !(refines r q) &&
  !(refines p r && refines q r) &&
  edge.any (fun x => edge.any (fun y =>
    samePair p (0,1) x && samePair p y (1,2) &&
    samePair q (0,1) y && samePair q x (1,2) &&
    low.any (fun c => samePair r c x && samePair q c (0,1)) &&
    low.any (fun d => samePair r d y && samePair p d (0,1))))

def pattern (p q r : Part) : Bool :=
  p == [0,0,0,1] &&
   (((q == [0,0,1,0] || q == [0,0,1,1]) &&
     (r == [0,1,0,0] || r == [0,1,0,1])) ||
    (q == [0,1,0,0] && r == [0,1,0,1]) ||
    (q == [0,1,0,1] && r == [0,1,0,0]))

def check (p : Part) : Bool := partitions.all fun q => partitions.all fun r =>
  !(admissible p q r) || pattern p q r || pattern q p r

-- All 15 canonical partitions of four labels. Splitting the outer
-- loop keeps kernel reduction bounded; no native_decide is used.
theorem cube01 : check [0,0,0,0] = true := by decide
theorem cube02 : check [0,0,0,1] = true := by decide
theorem cube03 : check [0,0,1,0] = true := by decide
theorem cube04 : check [0,0,1,1] = true := by decide
theorem cube05 : check [0,0,1,2] = true := by decide
theorem cube06 : check [0,1,0,0] = true := by decide
theorem cube07 : check [0,1,0,1] = true := by decide
theorem cube08 : check [0,1,0,2] = true := by decide
theorem cube09 : check [0,1,1,0] = true := by decide
theorem cube10 : check [0,1,1,1] = true := by decide
theorem cube11 : check [0,1,1,2] = true := by decide
theorem cube12 : check [0,1,2,0] = true := by decide
theorem cube13 : check [0,1,2,1] = true := by decide
theorem cube14 : check [0,1,2,2] = true := by decide
theorem cube15 : check [0,1,2,3] = true := by decide

theorem all_cube : partitions.all check = true := by
  simp [partitions, cube01, cube02, cube03, cube04, cube05,
    cube06, cube07, cube08, cube09, cube10, cube11, cube12, cube13, cube14, cube15]

#print axioms all_cube

end ThreePrimary42
