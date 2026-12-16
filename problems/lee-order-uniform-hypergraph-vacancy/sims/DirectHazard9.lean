import Std

namespace DirectHazard9

-- All quantities scaled by k to avoid divisions in the entropy identity.
-- N = population, Q = N p = mean alive at T, b = expected singletons,
-- T = stopping time, J = integral of (T-s) B(s).
-- After the time density changes, the following equality is exactly the
-- cancellation of the loss of b/k source edges against their late times.
theorem entropy_cancellation (k N Q b T J : Rat) :
    (N-Q-b)*k*T + (N-Q)+(k-1)*b -
      k*(N-(T+1)*Q-(b*T-J)) - k*J =
    k*N*T-N*(k-1)+(k-1)*Q+(k-1)*b-2*k*J := by
  grind

-- The cross-entropy singleton-set cost E and the log term ell remain
-- arbitrary real-valued inputs to the analytic argument.  This rational
-- algebraic kernel uses only ell >= p and nonnegative population terms.
theorem final_lower (k N p b T J E ell m F : Rat)
    (hk : 1 ≤ k) (hN : 0 ≤ N) (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hb : 0 ≤ b) (hm : k*m = N*(1-p)-b) (hl : p ≤ ell)
    (hF : k*F ≥ k*N*T-N*(k-1)+(k-1)*N*p+(k-1)*b-2*k*J-k*E+k*(m+b)*ell) :
    k*F ≥ k*N*T-N*(k-1)+k*N*p-N*p*p-2*k*J-k*E := by
  have hkb : 0 ≤ (k-1)*b := by apply Rat.mul_nonneg <;> grind
  have hmass : k*(m+b) = N*(1-p)+(k-1)*b := by grind
  have hn : 0 ≤ N*(1-p) := by apply Rat.mul_nonneg <;> grind
  have hmb : 0 ≤ k*(m+b) := by grind
  have hlp : 0 ≤ k*(m+b)*(ell-p) := by apply Rat.mul_nonneg <;> grind
  have hkp : 0 ≤ (k-1)*b*p := by apply Rat.mul_nonneg <;> grind
  have hex : k*(m+b)*ell = N*(1-p)*p+(k-1)*b*p+k*(m+b)*(ell-p) := by
    have he : k*(m+b)*p = (N*(1-p)+(k-1)*b)*p := by rw [hmass]
    calc
      k*(m+b)*ell = k*(m+b)*p+k*(m+b)*(ell-p) := by grind
      _ = _ := by rw [he]; grind
  have hre : (k-1)*N*p + N*(1-p)*p = k*N*p-N*p*p := by grind
  rw [hex] at hF
  have hF2 : k*F ≥ k*N*T-N*(k-1)+((k-1)*N*p+N*(1-p)*p)+(k-1)*b-2*k*J-k*E+(k-1)*b*p+k*(m+b)*(ell-p) := by
    grind
  rw [hre] at hF2
  grind

end DirectHazard9

#print axioms DirectHazard9.entropy_cancellation
#print axioms DirectHazard9.final_lower
