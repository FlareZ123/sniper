import Std

namespace CantorRotation1

-- Two successive ternary output digits sharing the middle binary digit.
def plusAllowed (d e : Fin 3) : Prop :=
  (d.val = 0 ∧ e.val ≤ 1) ∨ d.val = 1 ∨ (d.val = 2 ∧ 1 ≤ e.val)

def minusAllowed (d e : Fin 3) : Prop :=
  (d.val = 0 ∧ 1 ≤ e.val) ∨ d.val = 1 ∨ (d.val = 2 ∧ e.val ≤ 1)

instance (d e : Fin 3) : Decidable (plusAllowed d e) := by unfold plusAllowed; infer_instance
instance (d e : Fin 3) : Decidable (minusAllowed d e) := by unfold minusAllowed; infer_instance

theorem plus_pairs : ∀ d e : Fin 3,
    (∃ a b c : Fin 2, d.val = a.val + b.val ∧ e.val = b.val + c.val) ↔
    plusAllowed d e := by decide

theorem minus_pairs : ∀ d e : Fin 3,
    (∃ a b c : Fin 2, d.val + a.val = 1 + b.val ∧ e.val + b.val = 1 + c.val) ↔
    minusAllowed d e := by decide

def carryScore (d e : Fin 3) : Nat :=
  (if d.val = 0 then 1 else 0) + (if e.val = 2 then 1 else 0)

def potential (c : Fin 2) : Nat := if c.val = 0 then 3 else 1

-- Bellman potential, multiplied by 12: each non-flip costs exactly 1/6.
theorem carry_identity : ∀ d e : Fin 3, ∀ c next : Fin 2,
    e.val + 3*c.val = d.val + 1 + next.val →
    3 * potential c = 4 * carryScore d e + potential next +
      (if c = next then 2 else 0) := by decide

-- The three equiprobable length-one ternary cells in each half interval.
def carryPairs (c next : Fin 2) : List (Fin 3 × Fin 3) :=
  ((List.finRange 3).flatMap fun d => (List.finRange 3).map fun e => (d,e)).filter
    fun p => p.2.val + 3*c.val == p.1.val + 1 + next.val

theorem carry_counts : ∀ c next : Fin 2,
    (carryPairs c next).length = if c = next then 2 else 1 := by decide

end CantorRotation1
