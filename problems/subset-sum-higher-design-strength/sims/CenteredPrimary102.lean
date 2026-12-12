import Std
namespace CenteredPrimary102

-- The zero-order coefficient is nonzero at the aligned last digit
-- when the cofactor m is odd.
theorem endpoint_factor (m l : Int) :
    (m-1)*(m-2)-l*(3*m-4-2*l) = (m-l-1)*(m-2-2*l) := by grind

theorem odd_gap (m l h : Int) (hm : m = 2*h+1) : m-2-2*l ≠ 0 := by omega

-- Uniform quantitative base for the order-p domination.
theorem quantitative_base (p : Nat) (hp : 5 <= p) :
    161280 < 243*p^5 := by
  have h := Nat.pow_le_pow_left hp 5
  omega

theorem scaling_margin (p d s L : Nat) (hp : 5 <= p)
    (hd : 3 <= d) (hs : p <= s) (hL : p <= L) :
    161280*p^2 < d^5*s^4*L^3 := by
  have h1 := Nat.pow_le_pow_left hd 5
  have h2 := Nat.pow_le_pow_left hs 4
  have h3 := Nat.pow_le_pow_left hL 3
  have h4 := Nat.mul_le_mul (Nat.mul_le_mul h1 h2) h3
  have h5 := Nat.mul_lt_mul_of_pos_right (quantitative_base p hp)
      (Nat.pow_pos (show 0 < p by omega) : 0 < p^2)
  calc
    161280*p^2 < 243*p^5*p^2 := h5
    _ = 3^5*p^4*p^3 := by grind
    _ <= d^5*s^4*L^3 := h4

-- One more order-p factor is smaller than the available margin.
theorem second_scale (m p : Nat) (hm : p <= m) (hm2 : 2 <= m) :
    p < m^2 := by
  have h := Nat.mul_le_mul_left m hm2
  grind

-- A digit smaller than D cannot switch from -1 to 0.
theorem small_digit (d p a : Int) (hd : p < d)
    (ha : 0 <= a ∧ a < p) (h : a = d-1 ∨ -p+a = -1) : a = p-1 := by omega

-- Simplified split indices; both sides of the retained binomial term
-- are at least seven when p>=5 and D>=3.
theorem retained_index (d L Ldivp : Int) (hd : 3 <= d)
    (hL : 4 <= L-Ldivp) : 7 <= (d-1)*(L-Ldivp)-1 := by
  have h := Int.mul_le_mul_of_nonneg_right (show 2 <= d-1 by omega) (show 0 <= L-Ldivp by omega)
  omega

#print axioms endpoint_factor
#print axioms odd_gap
#print axioms quantitative_base
#print axioms scaling_margin
#print axioms second_scale
#print axioms small_digit
#print axioms retained_index
end CenteredPrimary102
