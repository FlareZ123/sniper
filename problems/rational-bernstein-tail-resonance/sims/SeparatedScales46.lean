import Std

namespace SeparatedScales46

-- The elementary finite recurrence behind geometric peak compression.
-- It uses no real-power axioms or limits.
theorem nearPeak (a : Nat → Rat) (e : Rat)
    (ha : ∀ j, 0 ≤ a j) (he : 0 ≤ e) (he1 : e ≤ 1)
    (hstep : ∀ j, (1-e)*a j ≤ a (j+1)) (j : Nat) :
    (1-(j : Rat)*e)*a 0 ≤ a j := by
  induction j with
  | zero => simp <;> grind
  | succ j ih =>
    have he2 : 0 ≤ 1-e := by grind
    have H := Rat.mul_le_mul_of_nonneg_left ih he2
    have H' := hstep j
    have hje : 0 ≤ (j : Rat)*e*e :=
      Rat.mul_nonneg (Rat.mul_nonneg (Rat.natCast_nonneg (a := j)) he) he
    have h0 := ha 0
    have hprod := Rat.mul_nonneg hje h0
    rw [Rat.natCast_add]
    grind

theorem halfPeak (a : Nat → Rat) (e : Rat)
    (ha : ∀ j, 0 ≤ a j) (he : 0 ≤ e) (he1 : e ≤ 1)
    (hstep : ∀ j, (1-e)*a j ≤ a (j+1))
    (j : Nat) (hj : 2*(j : Rat)*e ≤ 1) : a 0/2 ≤ a j := by
  have h := nearPeak a e ha he he1 hstep j
  have hp := Rat.mul_nonneg (show 0 ≤ 1/2-(j : Rat)*e by grind) (ha 0)
  grind

-- Absorption of an off-diagonal error with coefficient at most one half.
theorem absorbHalf (a b e : Rat) (ha : 0 ≤ a)
    (he : e ≤ 1/2) (h : a ≤ b + e*a) : a ≤ 2*b := by
  have hh := Rat.mul_le_mul_of_nonneg_right he ha
  grind

-- Threshold splitting for the two observation families.
theorem splitThreshold (h b e a c : Rat) (hc : 0 ≤ c)
    (hh : h ≤ c*(b+e)) (ht : 2*c*a < h) : a < b ∨ a < e := by
  by_cases hb : a < b
  · exact Or.inl hb
  · apply Or.inr
    by_cases he : a < e
    · exact he
    · have hsum : b+e ≤ 2*a := by grind [Rat.not_lt]
      have H' := Rat.mul_le_mul_of_nonneg_left hsum hc
      grind

-- A threshold union bound for finite multisets. Multiplicities are retained.
def countAbove (xs : List ι) (f : ι → Rat) (a : Rat) : Nat :=
  (xs.filter (fun x => a < f x)).length

theorem thresholdUnion (xs : List ι) (h b e : ι → Rat) (a c : Rat)
    (hc : 0 ≤ c) (hh : ∀ x ∈ xs, h x ≤ c*(b x+e x)) :
    countAbove xs h (2*c*a) ≤ countAbove xs b a + countAbove xs e a := by
  induction xs with
  | nil => simp [countAbove]
  | cons x xs ih =>
    have H := ih (fun y hy => hh y (by simp [hy]))
    have hx := hh x (by simp)
    by_cases h1 : 2*c*a < h x
    · have h2 := splitThreshold (h x) (b x) (e x) a c hc hx h1
      rcases h2 with h2 | h2
      · by_cases h3 : a < e x <;> simp [countAbove, h1, h2, h3] at * <;> omega
      · by_cases h3 : a < b x <;> simp [countAbove, h1, h2, h3] at * <;> omega
    · by_cases h2 : a < b x <;> by_cases h3 : a < e x <;>
        simp [countAbove, h1, h2, h3] at * <;> omega

#print axioms nearPeak
#print axioms halfPeak
#print axioms absorbHalf
#print axioms splitThreshold
#print axioms thresholdUnion
end SeparatedScales46
