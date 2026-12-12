import Init
import Std

namespace UniformNoise19

/-- The extra exponent in the disjoint-end two-step estimate. -/
theorem exponent_split (D j a s : Nat) (hD : D ≤ j) (hs : s ≤ a) :
    a + j - s = D + (j-D) + (a-s) := by omega

/-- In the large-private-part regime, the exponent pays for the denominator ratio. -/
theorem large_private_exponent (D j a s : Nat) (hD : D ≤ a) (hj : D ≤ j)
    (ha : s ≤ a) (hs : s ≤ j) :
    j-s ≤ (j-D)+(a-s) := by omega

/-- Relative denominator loss is bounded by an absolute-gap polynomial. -/
theorem ratio_numerator (a s : Nat) (hs : 1 ≤ s) (hsa : s ≤ a) :
    a ≤ s * (1 + (a-s)) := by
  have h := Nat.mul_le_mul_right (a-s) hs
  rw [Nat.one_mul] at h
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- The excess in the old edge is controlled by its excess width plus a. -/
theorem private_balance (D d k m a b x : Nat) (hd : d = D+x)
    (hk : k = m+a) (hb : d = m+b) (hD : D ≤ k) : b ≤ x+a := by omega

/-- High overlap m>k/3 implies a<2m. -/
theorem high_overlap (k m a : Nat) (h : k = m+a) (hm : k < 3*m) :
    a < 2*m := by omega

/-- Multiplicative bound used after cancellation in the a>=D regime. -/
theorem large_private_product (a b m x : Nat) (ha : a ≤ 2*m) (hb : b ≤ x+a) :
    a * (a+b) ≤ (2*m) * (4*m+x) := by
  apply Nat.mul_le_mul ha
  omega

/-- Multiplicative bound used in the a<D regime. -/
theorem small_private_product (D m a b x : Nat) (hm : D ≤ 3*m) (hb : b ≤ x+a) :
    D*D*(a+b) ≤ (3*m)*(3*m)*(2*a+x) := by
  apply Nat.mul_le_mul (Nat.mul_le_mul hm hm)
  omega

/-- Denominator ratio squared, without division or floating point. -/
theorem ratio_numerator_square (a s : Nat) (hs : 1 ≤ s) (hsa : s ≤ a) :
    a*a ≤ (s*(1+(a-s)))*(s*(1+(a-s))) := by
  exact Nat.mul_le_mul (ratio_numerator a s hs hsa) (ratio_numerator a s hs hsa)

/-- R bounds every actual distinct overlap; this keeps the exponents nonnegative. -/
theorem bounded_overlap_exponents (D k R m : Nat) (hD : D ≤ k) (hm : m ≤ R) (hR : R ≤ D) :
    k-m = (D-R)+(k-D)+(R-m) := by omega

/-- Small-q and high-overlap cancellation never needs a negative exponent. -/
theorem disjoint_end_exponent (D j a s : Nat) (hD : D ≤ j) (ha : s ≤ a) :
    D ≤ a+j-s := by omega

#print axioms exponent_split
#print axioms large_private_exponent
#print axioms ratio_numerator
#print axioms private_balance
#print axioms high_overlap
#print axioms large_private_product
#print axioms small_private_product
#print axioms ratio_numerator_square
#print axioms bounded_overlap_exponents
#print axioms disjoint_end_exponent

end UniformNoise19
