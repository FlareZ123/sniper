import Std

namespace ExactMixed910Agent5

-- A changed suffix prefix pair is within k*a of the total R.
theorem suffix_offset (k a l j z : Int)
    (hk : 0 < k) (hl : l ≤ a) (hj : 1 ≤ j ∧ j ≤ l)
    (hz : 1 < z ∧ z < k) :
    0 < k*(l-j)+z-1 ∧ k*(l-j)+z < k*a := by
  have h1 : 0 ≤ k*(l-j) := Int.mul_nonneg (by omega) (by omega)
  have h2 : k*(l-j+1) ≤ k*a := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  rw [Int.mul_add,Int.mul_one] at h2
  omega

-- Nonzero integer cross-product of two leading rational coefficients.
theorem bounded_denominator_gap (a k C q r x A B : Int)
    (ha : 0 < a) (hk : 0 < k) (hC : 0 < C)
    (hq : 0 < q ∧ q ≤ C) (hr : 0 < r ∧ r ≤ 2*k*C)
    (hx : 4*a*k*C*C < x) (hneq : 1 ≤ A*r-B*q) :
    2*a*q*r < x*(A*r-B*q) := by
  have hqr : q*r ≤ C*(2*k*C) := by
    have h1 := Int.mul_le_mul_of_nonneg_right hq.2 (by omega : 0 ≤ r)
    have h2 := Int.mul_le_mul_of_nonneg_left hr.2 (by omega : 0 ≤ C)
    calc q*r ≤ C*r := h1
         _ ≤ C*(2*k*C) := h2
  have h3 := Int.mul_le_mul_of_nonneg_left hqr (by omega : 0 ≤ 2*a)
  have hxpos : 0 ≤ x := by
    have : 0 ≤ 4*a*k*C*C := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)) (by omega)) (by omega)
    omega
  have h4 := Int.mul_le_mul_of_nonneg_left hneq hxpos
  rw [Int.mul_one] at h4
  grind

-- Capacity at total imbalance divisible by eight cannot mark v_2=1.
theorem cap8_valuation_one_excluded (u s z : Int)
    (hs : 0 ≤ s ∧ s ≤ 1) (hz : z=8*u-s) (he : 2 ∣ z) : 4 ∣ z := by
  rcases he with ⟨v,hv⟩
  have hzero : s=0 := by omega
  exact ⟨2*u,by omega⟩

-- If the cap parameter is 7 and there is no capacity deficit,
-- none of the valuation-(b-1) candidates j*3^(b-1), j=1,2,4,5,
-- with 3^(b-1)=6 mod 7 can occur.
theorem cap7_residue_excluded (j t u : Int)
    (hj : j=1 ∨ j=2 ∨ j=4 ∨ j=5)
    (h : j*(7*t+6)=7*u) : False := by
  rcases hj with h1|h2|h4|h5 <;> subst j <;> omega

#print axioms suffix_offset
#print axioms bounded_denominator_gap
#print axioms cap8_valuation_one_excluded
#print axioms cap7_residue_excluded
end ExactMixed910Agent5
