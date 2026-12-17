import Std

/-! Exact local signed-mask code and an unbounded product bound.
The graph-separator and regularity transfers in the accompanying manuscript
are analytic. This file checks the combinatorial projection count literally. -/
namespace SeparatorPlaneCount98

-- The three nonzero linear forms on two bits.
def value (x m : Nat) : Nat :=
  if m = 0 then x % 2
  else if m = 1 then (x / 2) % 2
  else (x % 2 + (x / 2) % 2) % 2

def choices (c : Fin 64) : List Nat :=
  (List.range 4).filter fun x =>
    (List.range 3).all fun m => c.val.testBit (2*m + value x m)

def doubled (c : Fin 64) : Nat :=
  ((List.range 3).filter fun m => c.val.testBit (2*m) && c.val.testBit (2*m+1)).length

def exponent (c : Fin 64) : Nat := doubled c - 1

-- Literal 64-code local certificates; decide uses kernel reduction.
theorem localBound : ∀ c : Fin 64, (choices c).length ≤ 2 ^ exponent c := by decide
theorem localBudget : ∀ c : Fin 64, 3 * exponent c ≤ 2 * doubled c := by decide

def rows : List (Fin 64) → List (List Nat)
  | [] => [[]]
  | c :: cs => (choices c).flatMap fun x => (rows cs).map fun xs => x :: xs

def sumDoubled : List (Fin 64) → Nat
  | [] => 0
  | c :: cs => doubled c + sumDoubled cs

def sumExponent : List (Fin 64) → Nat
  | [] => 0
  | c :: cs => exponent c + sumExponent cs

theorem flatMapConstLength {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → β) :
    (xs.flatMap fun x => ys.map (f x)).length = xs.length * ys.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem rowsLengthCons (c : Fin 64) (cs : List (Fin 64)) :
    (rows (c :: cs)).length = (choices c).length * (rows cs).length := by
  simp only [rows]
  induction (choices c) with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem globalPower (cs : List (Fin 64)) :
    (rows cs).length ≤ 2 ^ sumExponent cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    rw [rowsLengthCons, sumExponent, Nat.pow_add]
    exact Nat.mul_le_mul (localBound c) ih

theorem globalBudget (cs : List (Fin 64)) :
    3 * sumExponent cs ≤ 2 * sumDoubled cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    simp only [sumExponent, sumDoubled, Nat.mul_add]
    exact Nat.add_le_add (localBudget c) ih

/-- The actual enumerated product of allowed row restrictions has cardinality
at most 2^floor(2h/3), for ANY number of planes and total doubled budget h. -/
theorem globalRowBound (cs : List (Fin 64)) (h : Nat)
    (hb : sumDoubled cs ≤ h) : (rows cs).length ≤ 2 ^ (2*h/3) := by
  have hbudget := globalBudget cs
  have hexp : sumExponent cs ≤ 2*h/3 := by omega
  exact Nat.le_trans (globalPower cs) (Nat.pow_le_pow_right (by decide) hexp)

#print axioms localBound
#print axioms localBudget
#print axioms rowsLengthCons
#print axioms globalRowBound

end SeparatorPlaneCount98
