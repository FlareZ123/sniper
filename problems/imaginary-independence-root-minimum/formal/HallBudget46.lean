import Std

namespace HallBudget46

-- A list of candidate threshold crossings with minimum costs and a Boolean
-- witness of which crossings occur. This is the scalar part of the proof.
def chosenCount : List (Nat × Bool) → Nat
  | [] => 0
  | (_, b) :: xs => (if b then 1 else 0) + chosenCount xs

def chosenCost : List (Nat × Bool) → Nat
  | [] => 0
  | (c, b) :: xs => (if b then c else 0) + chosenCost xs

def slack (t : Nat) : List (Nat × Bool) → Nat
  | [] => 0
  | (c, _) :: xs => (t - c) + slack t xs

theorem thresholdDual (t : Nat) (xs : List (Nat × Bool)) :
    t * chosenCount xs ≤ chosenCost xs + slack t xs := by
  induction xs with
  | nil => simp [chosenCount, chosenCost, slack]
  | cons p xs ih =>
    obtain ⟨c,b⟩ := p
    cases b <;> simp [chosenCount, chosenCost, slack, Nat.mul_add] <;> omega

theorem thresholdBudget (t B : Nat) (xs : List (Nat × Bool))
    (h : chosenCost xs ≤ B) :
    t * chosenCount xs ≤ B + slack t xs := by
  have h' := thresholdDual t xs
  omega

-- Each removed edge contributes at most C charges, one per parent subset
-- containing its same-shore endpoint. Lists are the finite edge rows.
def rowSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + rowSum xs

theorem sumBudget (C : Nat) (charges : List Nat)
    (h : ∀ a ∈ charges, a ≤ C) : rowSum charges ≤ charges.length * C := by
  induction charges with
  | nil => simp [rowSum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hxs : ∀ b ∈ xs, b ≤ C := by
      intro b hb
      exact h b (by simp [hb])
    have ht := ih hxs
    simp [rowSum, List.length_cons, Nat.add_mul]
    omega

theorem cardinalityCap (t B : Nat) (xs : List (Nat × Bool))
    (ht : 0 < t) (h : chosenCost xs ≤ B) :
    chosenCount xs ≤ (B + slack t xs) / t := by
  apply (Nat.le_div_iff_mul_le ht).2
  rw [Nat.mul_comm]
  exact thresholdBudget t B xs h

#print axioms thresholdDual
#print axioms thresholdBudget
#print axioms sumBudget
#print axioms cardinalityCap
end HallBudget46
