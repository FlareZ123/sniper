import Std.Tactic

namespace PoleSparsity13

def truncSum (p : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => min p x + truncSum p xs

def countAbove (p : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if p < x then 1 else 0) + countAbove p xs

theorem minStep (p x : Nat) :
    min (p+1) x = min p x + (if p < x then 1 else 0) := by
  by_cases h : p < x
  · rw [Nat.min_eq_left (by omega : p+1 ≤ x), Nat.min_eq_left (by omega : p ≤ x)]
    simp [h]
  · have h' : x ≤ p := by omega
    rw [Nat.min_eq_right (by omega : x ≤ p+1), Nat.min_eq_right h']
    simp [h]

theorem truncStep (p : Nat) (xs : List Nat) :
    truncSum (p+1) xs = truncSum p xs + countAbove p xs := by
  induction xs with
  | nil => simp [truncSum, countAbove]
  | cons x xs ih =>
    simp only [truncSum, countAbove, ih]
    have h := minStep p x
    omega

def exponent (b : Int) (p : Nat) (xs : List Nat) : Int :=
  b + (p : Int) - (truncSum p xs : Int)

theorem exponentStep (b : Int) (p : Nat) (xs : List Nat) :
    exponent b (p+1) xs = exponent b p xs + 1 - (countAbove p xs : Int) := by
  unfold exponent
  rw [truncStep]
  omega

theorem overhang (b : Int) (p : Nat) (xs : List Nat)
    (h : 0 ≤ exponent b (p+1) xs) :
    (countAbove p xs : Int) ≤ exponent b p xs + 1 := by
  rw [exponentStep] at h
  omega

theorem nextTight (b : Int) (p : Nat) (xs : List Nat)
    (h : exponent b p xs = 1) :
    exponent b (p+1) xs = 0 ↔ countAbove p xs = 2 := by
  rw [exponentStep, h]
  omega

end PoleSparsity13

#print axioms PoleSparsity13.minStep
#print axioms PoleSparsity13.truncStep
#print axioms PoleSparsity13.exponentStep
#print axioms PoleSparsity13.overhang
#print axioms PoleSparsity13.nextTight
