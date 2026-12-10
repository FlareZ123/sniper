import Lean

/-! Discrete arithmetic gates for the three-prime-power primitive-cross-zero
obstruction. Positive definiteness, cyclic Fourier restriction and subgroup
reconstruction are proved in the accompanying manuscript, not formalized here. -/
namespace CrossZeroRook8

set_option maxHeartbeats 0

/-- An additive rectangle with a distinguished diagonal digit at least two
and binary off-origin entries is exactly a rook rectangle. -/
theorem rook_rectangle (h x y z : Int)
    (hh : 2 ≤ h) (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1)
    (hz : 0 ≤ z ∧ z ≤ 1) (he : z = x+y-h) :
    h=2 ∧ x=1 ∧ y=1 ∧ z=0 := by omega

/-- A binary additive rectangle cannot vary in both directions. -/
theorem binary_additive_rectangle (a b c d : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1)
    (hc : 0 ≤ c ∧ c ≤ 1) (hd : 0 ≤ d ∧ d ≤ 1)
    (h : a+d=b+c) : a=b ∨ a=c := by omega

/-- Parseval with all nontrivial Fourier magnitudes at most one leaves only
singletons and complements of singletons among proper nonempty subsets. -/
theorem subset_size (m k : Int) (hm : 3 ≤ m) (hk : 0 < k ∧ k < m)
    (h : k*(m-k) ≤ m-1) : k=1 ∨ k=m-1 := by
  by_cases h1 : k=1
  · exact Or.inl h1
  by_cases h2 : k=m-1
  · exact Or.inr h2
  have h3 : 2 ≤ k := by omega
  have h4 : 2 ≤ m-k := by omega
  have hp := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ m-k-2 by omega)
  grind

/-- A common nonzero multiple of distinct prime powers cannot obey both
four-times-power gap bounds when one power is at least five. -/
theorem gap_exclusion (p q z : Int) (hp : 0 < p) (hq : 5 ≤ q)
    (hlo : -4*p ≤ p*q*z) (hhi : p*q*z ≤ 4*p) : z=0 := by
  by_cases hz : 0 < z
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega) (Int.mul_nonneg (by omega : 0 ≤ p) (by omega : 0 ≤ q))
    have h2 := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ p by omega)
    grind
  · by_cases hz' : z=0
    · exact hz'
    have h1 := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (Int.mul_nonneg (by omega : 0 ≤ p) (by omega : 0 ≤ q))
    have h2 := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ p by omega)
    grind

/-- The layer-sign-theta row identity would force u to divide v squared. -/
theorem sign_theta_divisibility (u v : Int)
    (h : (u+v)*(2*u+v)=2*u*v*(u+1)) : u ∣ v*v := by
  refine ⟨2*u*v-2*u-v, ?_⟩
  grind

/-- The layer-sign-eta row identity forces v=2u. -/
theorem sign_eta_contradiction (u v : Int) (hv : 1 < v)
    (h : 2*u+v=v*(2*u-v+2)) : v=2*u := by
  have h0 : (v-1)*(2*u-v)=0 := by grind
  rcases Int.mul_eq_zero.mp h0 with h1 | h2 <;> omega

/-- In a nontrivial saturated-layer graph the row identity excludes -1. -/
theorem minus_one_saturation (n k l : Int) (hkl : l < k)
    (h : (k+1)*(k-l)=2*n*(k-l)) : k+1=2*n := by
  have h0 : (k+1-2*n)*(k-l)=0 := by grind
  rcases Int.mul_eq_zero.mp h0 with h1 | h2 <;> omega

#print axioms rook_rectangle
#print axioms binary_additive_rectangle
#print axioms subset_size
#print axioms gap_exclusion
#print axioms sign_theta_divisibility
#print axioms sign_eta_contradiction
#print axioms minus_one_saturation
end CrossZeroRook8
