import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace OuyangNine
-- Near-period scalar consequences. These are the literal layer lower sums.
def layers (p d t : Nat) : Nat := ((List.range t).map fun i => min p (1 + (i/7)*(d-1))).sum

theorem saturation13 : layers 29 27 13 = 13*13 := by decide
theorem saturation14 : layers 29 27 14 = 14*14 := by decide
theorem obstruction15 : layers 31 27 15 > 15*15 := by decide
theorem large19 : layers 257 19 29 > 29*29 := by decide
theorem large21 : layers 257 21 22 > 22*22 := by decide
theorem large23 : layers 257 23 16 > 16*16 := by decide
theorem large25 : layers 257 25 15 > 15*15 := by decide

theorem missing_step_gap (p k t : Nat) (hp : p ≤ 31) (hk : k = 13) (h : 2*k+t ≤ p) : k-t ≥ 8 := by omega

theorem near_clique_budget : 14*13/2 - 12*(14-7) = 7 := by decide

def pop (w n : Nat) := ((List.range n).filter fun i => w.testBit i).length

def rowBad (w n d : Nat) := ((List.range n).map fun i =>
  ((List.range n).filter fun j => w.testBit i && w.testBit j && decide (i+d<j)).length).sum

-- A lower bound from ordered positions in one row.
def g (k width : Nat) : Nat := (k-width)*(k-width+1)/2

theorem type1_three_rows : ∀ a : Fin 9, ∀ b : Fin 10, ∀ c : Fin 9,
  a.val > 0 → c.val > 0 → a.val+b.val+c.val=13 →
  8 ≤ a.val*c.val + g a.val 5 + g b.val 5 + g c.val 5 := by decide

-- y=0 row columns 0..8; y=1 row columns 0..7, both with origin -4.
-- Cross adjacency requires -4 <= (j-i) <= 3.
def cross1 (w v : Nat) : Nat := ((List.range 9).map fun i =>
  ((List.range 8).filter fun j => w.testBit i && v.testBit j && decide (i+3<j ∨ j+4<i)).length).sum

theorem cross1_full : cross1 511 255 = 20 := by decide

theorem cross1_degree_left : ∀ i : Fin 9,
  ((List.range 8).filter fun j => decide (i.val+3<j ∨ j+4<i.val)).length ≤ 4 := by decide

theorem cross1_degree_right : ∀ j : Fin 8,
  ((List.range 9).filter fun i => decide (i+3<j.val ∨ j.val+4<i)).length ≤ 4 := by decide

theorem type1_two_rows : ∀ a : Fin 10, ∀ b : Fin 9,
  a.val+b.val=13 → 8 ≤ g a.val 5 + g b.val 5 + (20-4*(17-a.val-b.val)) := by decide

-- Five columns with horizontal adjacency distance <=2. The exact universal
-- pairwise minimum depends only on the two population counts.
def cross2 (w v : Nat) : Nat := ((List.range 5).map fun i =>
  ((List.range 5).filter fun j => w.testBit i && v.testBit j && decide (i+2<j ∨ j+2<i)).length).sum

-- Explicit table (row sizes 0..5). This deliberately uses the exact values.
def table (a b : Nat) : Nat :=
  if a=5 ∧ b=5 then 6 else
  if (a=5 ∧ b=4) ∨ (a=4 ∧ b=5) then 4 else
  if (a=5 ∧ b=3) ∨ (a=3 ∧ b=5) ∨ (a=4 ∧ b=4) then 2 else
  if (a=5 ∧ b=2) ∨ (a=2 ∧ b=5) ∨ (a=4 ∧ b=3) ∨ (a=3 ∧ b=4) then 1 else 0

theorem type2_cross : ∀ w : Fin 32, ∀ v : Fin 32,
  table (pop w.val 5) (pop v.val 5) ≤ cross2 w.val v.val := by decide

def profileBound (a b c d e : Nat) : Nat :=
  g a 3 + g b 3 + g c 3 + g d 3 + g e 3 +
  table a b + table a c + a*d + a*e + table b c + table b d + b*e + table c d + table c e + table d e

theorem type2_profiles : ∀ a : Fin 6, ∀ b : Fin 6, ∀ c : Fin 6, ∀ d : Fin 6, ∀ e : Fin 6,
  a.val+b.val+c.val+d.val+e.val=13 → 12 ≤ profileBound a.val b.val c.val d.val e.val := by decide

#print axioms saturation13
#print axioms saturation14
#print axioms obstruction15
#print axioms large19
#print axioms large21
#print axioms large23
#print axioms large25
#print axioms missing_step_gap
#print axioms near_clique_budget
#print axioms type1_three_rows
#print axioms cross1_full
#print axioms cross1_degree_left
#print axioms cross1_degree_right
#print axioms type1_two_rows
#print axioms type2_cross
#print axioms type2_profiles
end OuyangNine
