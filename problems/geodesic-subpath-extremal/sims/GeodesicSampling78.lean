import Std

-- Elementary weighted summation lemma, abstracting the exact integer
-- averaging over induced samples. All quantities are natural numbers.
def total : List Nat → Nat
  | [] => 0
  | a :: as => a + total as

theorem total_le_length_mul (xs : List Nat) (m : Nat)
    (h : ∀ a ∈ xs, a ≤ m) : total xs ≤ xs.length * m := by
  induction xs with
  | nil => simp [total]
  | cons a as ih =>
    have ha : a ≤ m := h a (by simp)
    have has : ∀ z ∈ as, z ≤ m := by
      intro z hz
      exact h z (by simp [hz])
    have hb := ih has
    simp only [total, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem weighted_average_bound (sampleScores : List Nat)
    (m globalScore den : Nat) (hden : 0 < den)
    (hn : 0 < sampleScores.length)
    (hcap : ∀ x ∈ sampleScores, x ≤ m)
    (hcount : sampleScores.length * (den * globalScore) ≤ total sampleScores) :
    den * globalScore ≤ m := by
  have h := Nat.le_trans hcount (total_le_length_mul sampleScores m hcap)
  exact Nat.le_of_mul_le_mul_left h hn

-- In the actual count, the common denominator is multiplied into the
-- per-sample cap; strict comparison with the target suffices.
theorem exclude_target (sampleScores : List Nat)
    (m globalScore den target : Nat) (hden : 0 < den)
    (hn : 0 < sampleScores.length)
    (hcap : ∀ x ∈ sampleScores, x ≤ m)
    (hcount : sampleScores.length * (den * globalScore) ≤ total sampleScores)
    (hm : m < den * target) : globalScore < target := by
  have h := weighted_average_bound sampleScores m globalScore den hden hn hcap hcount
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt h hm)

#print axioms total_le_length_mul
#print axioms weighted_average_bound
#print axioms exclude_target
