import Std

set_option maxHeartbeats 1000000

namespace CorankLocal86

/-- The nonnegative finite geometric sum. -/
def geom (t : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => 1+t*geom t n

theorem geom_nn {t : Rat} (ht : 0 ≤ t) (n : Nat) : 0 ≤ geom t n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    rw [geom]
    have hp := Rat.mul_nonneg ht ih
    grind

theorem geom_le {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1) (n : Nat) : (1-t)*geom t n ≤ 1 := by
  induction n with
  | zero => simp [geom]; decide
  | succ n ih =>
    rw [geom]
    have h := Rat.mul_le_mul_of_nonneg_left ih ht
    grind

theorem geom_eighth {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/8) (n : Nat) : geom t n ≤ 8/7 := by
  have h := geom_le ht (by grind) n
  have hn := geom_nn ht n
  have hp := Rat.mul_le_mul_of_nonneg_right (show (7/8:Rat) ≤ 1-t by grind) hn
  grind

/-- Weighted finite sum of (j+4)t^(j-1), j=1,...,n. The recurrence
    adds the geometric sum when each coefficient is shifted by one. -/
def weighted (t : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => 5+t*(weighted t n+geom t n)

theorem geom_sixteenth {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/16) (n : Nat) : geom t n ≤ 16/15 := by
  have h := geom_le ht (by grind) n
  have hn := geom_nn ht n
  have hp := Rat.mul_le_mul_of_nonneg_right (show (15/16:Rat) ≤ 1-t by grind) hn
  grind

theorem weighted_nn {t : Rat} (ht : 0 ≤ t) (n : Nat) : 0 ≤ weighted t n := by
  induction n with
  | zero => simp [weighted]
  | succ n ih =>
    rw [weighted]
    have h := Rat.mul_nonneg ht (Rat.add_nonneg ih (geom_nn ht n))
    grind

theorem weighted_sixteenth {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/16) (n : Nat) :
    weighted t n ≤ 1216/225 := by
  induction n with
  | zero => simp [weighted]; grind
  | succ n ih =>
    rw [weighted]
    have hg := geom_sixteenth ht h1 n
    have hnn := Rat.add_nonneg (weighted_nn ht n) (geom_nn ht n)
    have hp := Rat.mul_le_mul_of_nonneg_right h1 hnn
    grind

/-- Exact constants for the local degree-sensitive list estimate. -/
theorem local_constant80 {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/8) (n : Nat) :
    64*geom t n ≤ 80 := by
  have h := geom_eighth ht h1 n
  grind

theorem local_constant90 {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/16) (n : Nat) :
    16*weighted t n ≤ 90 := by
  have h := weighted_sixteenth ht h1 n
  grind

/-- Nonvanishing deletion-ratio estimate with arbitrarily many named colors
    but at most f forbidden names per vertex. (3+j)t^j is majorized by
    t*(j+4)t^(j-1). -/
theorem deletion_half {t : Rat} (ht : 0 ≤ t) (h1 : t ≤ 1/16) (n : Nat) :
    t*weighted t n ≤ 1/2 := by
  have h := weighted_sixteenth ht h1 n
  have hn := weighted_nn ht n
  have hp := Rat.mul_le_mul_of_nonneg_right h1 hn
  grind

inductive Kind where
  | common
  | onlyY
  | other
  deriving DecidableEq

structure LocalVertex where
  kind : Kind
  excess : Nat

/-- Each changed vertex costs at most twice its residual graph degree.
    A common neighbor has residual degree excess; a y-only neighbor has
    residual degree excess+1. -/
def weightedEdit (v : LocalVertex) : Nat :=
  match v.kind with
  | .common => 2*v.excess
  | .onlyY => 2*(v.excess+1)
  | .other => 0

def yCount (vs : List LocalVertex) : Nat :=
  (vs.filter fun v => decide (v.kind = .onlyY)).length

def excessSum (vs : List LocalVertex) : Nat := (vs.map LocalVertex.excess).sum
def editSum (vs : List LocalVertex) : Nat := (vs.map weightedEdit).sum

theorem weighted_budget (vs : List LocalVertex) : editSum vs ≤ 2*(excessSum vs+yCount vs) := by
  induction vs with
  | nil => simp [editSum, excessSum, yCount]
  | cons v vs ih =>
    cases v with
    | mk kind ex =>
      cases kind <;> simp [editSum, excessSum, yCount, weightedEdit] at * <;> omega

theorem defect_budget (vs : List LocalVertex) (ell a : Nat)
    (h : a+excessSum vs+yCount vs ≤ 2*ell) : editSum vs ≤ 4*ell := by
  have hw := weighted_budget vs
  omega

#print axioms geom_eighth
#print axioms weighted_sixteenth
#print axioms local_constant80
#print axioms local_constant90
#print axioms deletion_half
#print axioms weighted_budget
#print axioms defect_budget

end CorankLocal86
