import Std

-- A recurrence of order m propagates a zero block of length m.
theorem zero_prefix_propagates (m : Nat) (f : Nat → Int) (_hm : 0 < m)
    (step : ∀ n, (∀ j, j < m → f (n+j) = 0) → f (n+m) = 0)
    (pre : ∀ j, j < m → f j = 0) : ∀ n, f n = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < m
    · exact pre n hn
    · have hnm : n-m+m=n := by omega
      have hz := step (n-m) (by intro j hj; exact ih (n-m+j) (by omega))
      simpa [hnm] using hz

-- An integer in the two-sided pure-band bound lies in the cubic zero set.
theorem flat_cubic (e : Int) (hl : -1 ≤ e) (hu : e ≤ 1) : e*e*e-e=0 := by
  have h : e = -1 ∨ e=0 ∨ e=1 := by omega
  rcases h with h | h | h <;> simp [h]

theorem cubic_flat (e : Int) (h : e*e*e-e=0) : -1 ≤ e ∧ e ≤ 1 := by
  have h1 : e*(e-1)*(e+1)=0 := by grind
  rcases Int.mul_eq_zero.mp h1 with h2 | h2
  · rcases Int.mul_eq_zero.mp h2 with h3 | h3 <;> omega
  · omega

-- Constant coordinate makes the polynomial genuinely homogeneous cubic.
theorem homogeneous_cubic (e c : Int) (h : c=1) : e*e*e-e*c*c=e*e*e-e := by simp [h]

-- If both displayed pure gaps are nonnegative then the auxiliary value is flat.
theorem pure_bands (e t : Int) (ht : 1 ≤ t) (hupper : 0 ≤ 1-e)
    (hlower : 0 ≤ 1+t*e) : -1 ≤ e ∧ e ≤ 1 := by
  constructor
  · by_cases hn : -1 ≤ e
    · exact hn
    · exfalso
      have he : e ≤ -2 := by omega
      have hp : t*e ≤ t*(-2) := Int.mul_le_mul_of_nonneg_left he (by omega)
      omega
  · omega

-- Number of consecutive zeros in the reciprocal-extension argument.
theorem reciprocal_block_length (m d n : Nat) (hd : 1 ≤ d)
    (h : m ≤ 2*n+d-1) : m ≤ n+(d-1)+n := by omega

#print axioms zero_prefix_propagates
#print axioms flat_cubic
#print axioms cubic_flat
#print axioms homogeneous_cubic
#print axioms pure_bands
#print axioms reciprocal_block_length
