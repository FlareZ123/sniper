import Std

-- Finite arithmetic used by conditional Haar union bounds.
theorem unionBudget15 (q : Rat) (l : List Rat)
    (h : ∀ a ∈ l, a ≤ q) : l.sum ≤ (l.length : Rat) * q := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha : a ≤ q := h a (by simp)
    have ht : ∀ b ∈ l, b ≤ q := by
      intro b hb
      exact h b (by simp [hb])
    have hs := ih ht
    simp only [List.sum_cons, List.length_cons]
    grind

theorem stepPositive15 (q : Rat) (m : Nat)
    (hm : (m : Rat) * q < 1) : 0 < 1 - (m : Rat) * q := by grind


theorem hunterFactor15 (q : Rat) (m : Nat) :
    1 - (m : Rat)*q + ((m : Rat)-1)*q*q =
      (1-q)*(1-((m : Rat)-1)*q) := by grind

#print axioms unionBudget15
#print axioms stepPositive15
#print axioms hunterFactor15

def peelingBudget15 (q : Rat) (l : List Nat) : Rat :=
  (l.map (fun (m : Nat) => 1 - (m : Rat) * q)).prod

theorem peelingPositive15 (q : Rat) (l : List Nat)
    (h : ∀ m ∈ l, (m : Rat) * q < 1) : 0 < peelingBudget15 q l := by
  induction l with
  | nil => change (0 : Rat) < 1; decide
  | cons m l ih =>
    have hm := stepPositive15 q m (h m (by simp))
    have ht : ∀ n ∈ l, (n : Rat) * q < 1 := by
      intro n hn
      exact h n (by simp [hn])
    have hp := ih ht
    change 0 < (1 - (m : Rat) * q) * peelingBudget15 q l
    exact Rat.mul_pos hm hp

#print axioms peelingPositive15
