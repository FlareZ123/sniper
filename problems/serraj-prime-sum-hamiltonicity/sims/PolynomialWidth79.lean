import Std

namespace PolynomialWidth79

def d : Rat := 1 / 1000000

def eta : Rat := 1 / 10000

-- All exponents refer to powers of the same large parameter k.
theorem parameter_schedule :
    0 < d ∧
    5*d < 1/13 ∧
    14*d < 1/2 ∧
    198*15*d < 1/4 ∧
    6*d + 5*d + d < 14*d ∧
    2*d < 5*d/2 ∧
    4*(1+d)/5+d < 1 ∧
    2*d + d < 5*d ∧
    4*d < 5*d := by unfold d; decide +kernel

theorem resilience_margin : (0 : Rat) < 1/2 - 12*eta - 2*(1/5) := by unfold eta; decide +kernel

-- The eighth-power version of sqrt(p)/(p-1) <= p^(-1/8).
-- For p>=3, 3(p-1)>=2p and 256 p^3>=6561.
theorem attenuation (p : Nat) (hp : 3 ≤ p) : p^5 ≤ (p-1)^8 := by
  have h1 : 2*p ≤ 3*(p-1) := by omega
  have h2 : (2*p)^8 ≤ (3*(p-1))^8 := Nat.pow_le_pow_left h1 _
  have h3 : 27 ≤ p^3 := by
    exact Nat.pow_le_pow_left hp 3
  have h4 : 6561 ≤ 256*p^3 := by omega
  have h5 : 6561*p^5 ≤ (256*p^3)*p^5 := Nat.mul_le_mul_right _ h4
  have h6 : (256*p^3)*p^5 = (2*p)^8 := by
    rw [Nat.mul_assoc, ← Nat.pow_add]
    rw [Nat.mul_pow]
  have h7 : (3*(p-1))^8 = 6561*(p-1)^8 := by
    rw [Nat.mul_pow]
  rw [h6] at h5
  rw [h7] at h2
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans h5 h2) (by decide)

-- If the sum of the two cut densities is nearly 1, the complement
-- product differs from their product by exactly the deficit.
theorem complement_identity (a b : Rat) :
    (1-a)*(1-b) = a*b + (1-a-b) := by grind

-- The weighted Hall margin is strictly positive in the smaller-side
-- normalization, provided the larger side has density at least 1/2.
theorem weighted_cut_margin (a b : Rat) (ha : 0 ≤ a) (hb : 1/2 ≤ b) :
    (1/2 - 12*eta)*a*b - (1/5)*a ≥ (1/25)*a := by
  have h := Rat.mul_nonneg ha (show 0 ≤ b-1/2 by grind)
  unfold eta
  grind

#print axioms parameter_schedule
#print axioms resilience_margin
#print axioms attenuation
#print axioms complement_identity
#print axioms weighted_cut_margin
end PolynomialWidth79
