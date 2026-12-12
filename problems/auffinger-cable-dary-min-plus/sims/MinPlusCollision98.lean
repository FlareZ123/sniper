import Std

namespace MinPlusCollision98

inductive Shape where
  | leaf : Shape
  | join : Shape → Shape → Shape
  deriving Repr

def leafCount : Shape → Nat
  | .leaf => 1
  | .join l r => leafCount l + leafCount r

/-- Integer probability weights. At each internal node, SUM receives
weight a and MIN weight b-a; the final denominator is b^(leaves-1).
The recurrence convolves independent child mass distributions. -/
def indices : Nat → List Nat
  | 0 => []
  | n+1 => 0 :: (indices n).map Nat.succ

def indexed : Nat → List Nat → List (Nat × Nat)
  | _, [] => []
  | i, x::xs => (i,x) :: indexed (i+1) xs

def coeff (a b k : Nat) (l r : List Nat) : Nat :=
  ((indexed 0 l).map fun (i,x) =>
    ((indexed 0 r).map fun (j,y) =>
      (if i+j=k then a*x*y else 0) + (if min i j=k then (b-a)*x*y else 0)).sum).sum

def merge (a b : Nat) (l r : List Nat) : List Nat :=
  (indices (l.length+r.length-1)).map fun k => coeff a b k l r

def dist (a b : Nat) : Shape → List Nat
  | .leaf => [0,1]
  | .join l r => merge a b (dist a b l) (dist a b r)

def moment (v : List Nat) : Nat := ((indexed 0 v).map fun (i,x) => i*x).sum

def total (v : List Nat) : Nat := v.sum

def h1 : Shape := .leaf
def h2 : Shape := .join h1 h1
def h3 : Shape := .join h1 h2
def h4 : Shape := .join h2 h2
def h5 : Shape := .join h2 h3
def h6 : Shape := .join h2 h4
def h7 : Shape := .join h3 h4
def h8 : Shape := .join h4 h4

/-- The packed complete tree has root split 8+13, with 13=5+8.
The alternative has split 8+13, with 13=6+7. -/
def packed21 : Shape := .join h8 (.join h5 h8)
def alternative21 : Shape := .join h8 (.join h6 h7)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem same_leaf_count : leafCount packed21 = 21 ∧ leafCount alternative21 = 21 := by decide

theorem exact_denominators : total (dist 9 10 packed21) = 10^20 ∧
    total (dist 9 10 alternative21) = 10^20 := by decide

theorem exact_weighted_means : moment (dist 9 10 packed21) = 1617942466107465689926 ∧
    moment (dist 9 10 alternative21) = 1618092820638959495833 := by decide

theorem strict_counterexample : moment (dist 9 10 packed21) < moment (dist 9 10 alternative21) := by
  rcases exact_weighted_means with ⟨h1,h2⟩
  rw [h1,h2] <;> decide

theorem exact_gap : moment (dist 9 10 alternative21) - moment (dist 9 10 packed21) = 150354531493805907 := by
  rcases exact_weighted_means with ⟨h1,h2⟩
  rw [h1,h2] <;> decide

#print axioms same_leaf_count
#print axioms exact_denominators
#print axioms exact_weighted_means
#print axioms strict_counterexample
#print axioms exact_gap

end MinPlusCollision98
