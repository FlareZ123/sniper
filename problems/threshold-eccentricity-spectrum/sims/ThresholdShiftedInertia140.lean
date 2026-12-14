import Lean

/-! Core-only exact integer arithmetic for the all-order tridiagonal
    pivot recurrence in shifted-inertia-agent140.md. No matrix spectral
    theorem is claimed formalized in this file. -/
namespace ThresholdShiftedInertia140

def sign (s : Bool) : Int := if s then 1 else -1

def nextSize (s s' : Bool) (a b : Nat) : Nat :=
  if s == s' then 2*a-b else 2*a+b

theorem nextSize_gt (s s' : Bool) (a b : Nat) (hab : b < a) :
  a < nextSize s s' a b := by
  cases s <;> cases s' <;> simp [nextSize] <;> omega

theorem nextSize_pos (s s' : Bool) (a b : Nat) (hab : b < a) :
  0 < nextSize s s' a b := by
  have h := nextSize_gt s s' a b hab
  omega

theorem cleared_pivot_step (s s' : Bool) (a b : Nat) (hab : b < a) :
  -2 * sign s' * (a : Int) + sign s * (b : Int) =
   -(sign s') * (nextSize s s' a b : Int) := by
  cases s <;> cases s' <;> simp [sign, nextSize] <;> omega

def walk : List Bool → Bool → Nat → Nat → Nat × Nat
  | [], _, a, b => (a,b)
  | s'::xs, s, a, b =>
      let a' := nextSize s s' a b
      walk xs s' a' a

theorem walk_growth (xs : List Bool) (s : Bool) (a b : Nat)
    (hab : b < a) : (walk xs s a b).2 < (walk xs s a b).1 := by
  induction xs generalizing s a b with
  | nil => exact hab
  | cons h t ih =>
      simp only [walk]
      apply ih
      exact nextSize_gt s h a b hab

theorem initial_growth (xs : List Bool) (s : Bool) :
  (walk xs s 2 1).2 < (walk xs s 2 1).1 := by
  apply walk_growth
  omega

#print axioms nextSize_gt
#print axioms cleared_pivot_step
#print axioms walk_growth
#print axioms initial_growth
end ThresholdShiftedInertia140
