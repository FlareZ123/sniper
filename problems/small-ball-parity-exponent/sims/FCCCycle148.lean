import Init
import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

/-- Scalar linear implications for squared Gram-Schmidt lengths. -/
theorem projection_bounds (A B C : Int)
    (hA : A ≤ 1000) (hC : C ≤ 1000)
    (hs : A+B+C ≥ 2000) (hab : 4*B ≥ 3*A)
    (hbc : 4*C ≥ 3*B) :
    7*B ≥ 3000 ∧ 37*C ≥ 18000 ∧ B+C > 1000 := by omega

theorem small_axis_third_projection (A B C : Int)
    (hA : 4*A ≤ 1000) (hB : B ≤ 1000)
    (hs : A+B+C ≥ 2000) :
    4*C+B ≥ 4000 := by omega

theorem rank_two_projection (A B : Int)
    (hs : A+B ≥ 1000) (hab : 4*B ≥ 3*A) :
    7*B ≥ 3000 := by omega

/-- If the sum of two positive integer squares is at most four, both
integers equal one. This is the two-lift restriction. -/
theorem double_lift_integers (m n : Nat)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (h : m*m+n*n ≤ 4) :
    m = 1 ∧ n = 1 := by
  constructor
  · by_cases he : m = 1
    · exact he
    have hm2 : 2 ≤ m := by omega
    have hs : 4 ≤ m*m := Nat.mul_le_mul hm2 hm2
    have ht : 1 ≤ n*n := Nat.mul_le_mul hn hn
    omega
  · by_cases he : n = 1
    · exact he
    have hn2 : 2 ≤ n := by omega
    have hs : 4 ≤ n*n := Nat.mul_le_mul hn2 hn2
    have ht : 1 ≤ m*m := Nat.mul_le_mul hm hm
    omega

/-- One root pair on each edge. The critical FCC mask is one or three
complete edges. No floating point or untrusted decision procedure. -/
def root (j : Nat) : Int × Int × Int :=
  if j = 0 then (1,-1,0) else
  if j = 1 then (1,1,0) else
  if j = 2 then (1,0,-1) else
  if j = 3 then (1,0,1) else
  if j = 4 then (0,1,-1) else (0,1,1)
def maskSum (m : Nat) : Int × Int × Int :=
  (List.range 6).foldl (fun (x,y,z) j =>
    if m.testBit j then
      let (a,b,c) := root j
      (x+a,y+b,z+c)
    else (x,y,z)) (0,0,0)
def criticalMask (m : Nat) : Bool :=
  let (x,y,z) := maskSum m
  let k := ((List.range 6).filter m.testBit).length
  k % 2 == 0 && x % 2 == 0 && y % 2 == 0 && z % 2 == 0 &&
    (x+y+z) % 4 == 2
theorem critical_masks :
    (List.range 64).filter criticalMask = [3,12,48,63] := by decide

/-- Integer labels for the five edge copies A,B1,B2,C1,C2. The normal
of the copy's anchor plane is 2,1,1,0,0, respectively. -/
def normal (i : Nat) : Nat := if i=0 then 2 else if i≤2 then 1 else 0
abbrev Word := Nat × Nat × Nat
abbrev Dec := Nat × List Word
def decomps : List Dec :=
  [(0,[(1,3,2),(2,4,2)]),
   (1,[(0,3,1),(2,4,2)]),
   (2,[(0,4,1),(1,3,2)]),
   (3,[(0,1,0),(2,4,2)]),
   (4,[(0,2,0),(1,3,2)])]
def used (d : Dec) : List Nat :=
  d.1 :: d.2.flatMap (fun (a,b,_) => [a,b])
def coversOnce (d : Dec) : Bool :=
  (List.range 5).all (fun i => (used d).count i == 1) &&
    (used d).length == 5
def validWord (w : Word) : Bool :=
  let (a,b,i) := w
  normal a != i && normal b != i && a != b
def aligned (w : Word) : Bool :=
  decomps.any (fun d => normal d.1 == w.2.2 && d.2.contains w)
theorem all_copies_anchor : decomps.map Prod.fst = [0,1,2,3,4] := by decide
theorem all_decomps_valid :
    decomps.all (fun d => coversOnce d && d.2.all validWord) = true := by decide
theorem every_word_aligned :
    decomps.all (fun d => d.2.all aligned) = true := by decide

#print axioms projection_bounds
#print axioms small_axis_third_projection
#print axioms rank_two_projection
#print axioms double_lift_integers
#print axioms critical_masks
#print axioms all_copies_anchor
#print axioms all_decomps_valid
#print axioms every_word_aligned
