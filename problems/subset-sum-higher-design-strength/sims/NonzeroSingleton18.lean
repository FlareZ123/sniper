import Std
namespace NonzeroSingleton18
set_option maxHeartbeats 0

-- The exact multiplicative ratios of the binomial quotient at alternating indices.
theorem odd_to_even_factor (M b : Int) :
  (2*M-1-(2*b+1))*(b+1) = (2*b+2)*(M-1-b) := by grind
theorem even_to_odd_increases (M b : Int) (h : 2*b+1 ≤ M-1) :
  2*b+1 < 2*M-1-2*b := by omega
theorem nonzero_slope (D Q a z : Int) (ha : 0 < a ∧ a < D)
    (cancel : D ∣ Q*a → D ∣ a) : D*z-Q*a ≠ 0 := by
  intro h
  have hdiv : D ∣ Q*a := ⟨z, by omega⟩
  have := Int.le_of_dvd ha.1 (cancel hdiv)
  omega
theorem residual_variance_lower (D a : Int) (hD : 5 ≤ D)
    (ha : a=1 ∨ a=2) : D*(D-1) ≤ (D+1)*a*(D-a) := by
  rcases ha with h|h <;> subst a
  · have H : 0 ≤ D-1 := by omega
    grind
  · have H : 0 ≤ (D-4)*(D+1) := Int.mul_nonneg (by omega) (by omega)
    grind
theorem large_quadratic_gap (Q : Int) (hQ : 3 ≤ Q) : 2*Q+2 < 3*Q^2 := by
  have h : 0 ≤ Q*(Q-3) := Int.mul_nonneg (by omega) (by omega)
  grind

-- In the order-three socle case the clipped affine residue contrast is a
-- nonzero multiple of three. Its residue mod D excludes zero.
theorem clipped_contrast (D Q a Qf P z c : Int)
    (hQ : Q=P*Qf) (hP : 3 ∣ P) (hc : 3 ∣ c)
    (ha : 0 < a ∧ a < D) (cancel : D ∣ Q*a → D ∣ a) :
    ∃ n : Int, P*(D*z-Qf*a)+D*c=3*n ∧ n≠0 := by
  obtain ⟨s,hs⟩ := hP
  obtain ⟨t,ht⟩ := hc
  refine ⟨s*(D*z-Qf*a)+D*t, ?_, ?_⟩
  · grind
  · intro hn
    have H : Q*a=D*(P*z+c) := by grind
    have hdiv : D ∣ Q*a := ⟨P*z+c,H⟩
    have := Int.le_of_dvd ha.1 (cancel hdiv)
    omega

#print axioms odd_to_even_factor
#print axioms even_to_odd_increases
#print axioms nonzero_slope
#print axioms residual_variance_lower
#print axioms large_quadratic_gap
#print axioms clipped_contrast
end NonzeroSingleton18
