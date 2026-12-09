import Std

namespace SmoothPolar34

-- Pure arithmetic in the cap-volume estimate (a=(q-1)/2, b=(q+1)/2).
-- 3q^2 <= 2^(2q) for q>=2.
theorem square_exponential (n : Nat) : 3 * (n+2)^2 ≤ 2^(2*(n+2)) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hs : n+3 ≤ 2*(n+2) := by omega
    have hm : 3 * (n+3)^2 ≤ 3 * (2*(n+2))^2 :=
      Nat.mul_le_mul_left 3 (Nat.pow_le_pow_left hs 2)
    have hmul : 3 * (2*(n+2))^2 = 4 * (3*(n+2)^2) := by
      simp [Nat.mul_pow, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    have hpow : 2^(2*(n+1+2)) = 4 * 2^(2*(n+2)) := by
      have he : 2*(n+1+2) = 2+2*(n+2) := by omega
      rw [he, Nat.pow_add]
    exact calc
      3 * (n+1+2)^2 = 3 * (n+3)^2 := by congr 2 <;> omega
      _ ≤ 3 * (2*(n+2))^2 := hm
      _ = 4 * (3*(n+2)^2) := hmul
      _ ≤ 4 * 2^(2*(n+2)) := Nat.mul_le_mul_left 4 ih
      _ = 2^(2*(n+1+2)) := hpow.symm

theorem exponent_arithmetic (q : Nat) (hq : 2 ≤ q) :
    q+1 ≤ 3*(q-1) ∧ 2*(5*q-1) ≤ 18*(q-1) := by omega

-- Reciprocal radial difference: if both positive support values are >= r,
-- dividing their difference by their product is bounded by division by r^2.
theorem reciprocal_gap (r x y : Rat) (hr : 0 < r) (hx : r ≤ x) (hxy : x ≤ y) :
    (1/x - 1/y) * (r*r) ≤ y-x := by
  have hy : r ≤ y := Rat.le_trans hx hxy
  have hx0 : 0 < x := by grind
  have hy0 : 0 < y := by grind
  have hxy0 : 0 < x*y := Rat.mul_pos hx0 hy0
  have hh : r*r ≤ x*y := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hx (Rat.le_of_lt hr)) (Rat.mul_le_mul_of_nonneg_left hy (Rat.le_of_lt hx0))
  have hd : 0 ≤ y-x := (Rat.le_iff_sub_nonneg x y).mp hxy
  have he : (1/x - 1/y)*(x*y) = y-x := by
    grind [Rat.div_def, Rat.mul_inv_cancel, Rat.mul_comm, Rat.mul_assoc, Rat.sub_eq_add_neg, Rat.add_mul]
  apply Rat.le_of_mul_le_mul_right (c:=x*y) _ hxy0
  calc
    ((1/x-1/y)*(r*r))*(x*y) = ((1/x-1/y)*(x*y))*(r*r) := by grind [Rat.mul_comm, Rat.mul_assoc]
    _ = (y-x)*(r*r) := by rw [he]
    _ ≤ (y-x)*(x*y) := Rat.mul_le_mul_of_nonneg_left hh hd

-- Cross-multiplied q b^2/a <= 2^(2q).
theorem dimension_coefficient (q : Nat) (hq : 2 ≤ q) :
    q*(q+1)^2 ≤ 2*(q-1)*2^(2*q) := by
  have hq' : q = (q-2)+2 := by omega
  have hex : 3*q^2 ≤ 2^(2*q) := by
    have hh := square_exponential (q-2)
    simpa [← hq'] using hh
  have hsmall : 2*q+1 ≤ 2*q*q := by
    have hh := Nat.mul_le_mul_left (2*q) hq
    omega
  have hs : (q+1)^2 ≤ 3*q^2 := by
    have he : (q+1)^2 = q^2 + 2*q + 1 := by
      simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
      omega
    rw [he]
    have he' : 3*q^2 = q^2 + 2*q*q := by
      rw [Nat.pow_succ, Nat.pow_one, Nat.mul_assoc]
      omega
    rw [he']
    omega
  calc
    q*(q+1)^2 ≤ q*(3*q^2) := Nat.mul_le_mul_left q hs
    _ ≤ (2*(q-1))*(3*q^2) := Nat.mul_le_mul_right _ (by omega)
    _ ≤ 2*(q-1)*2^(2*q) := Nat.mul_le_mul_left _ hex

-- Norm-ball section: 2Rt-t^2 >= Rt for 0<=t<=R.
theorem cap_integrand (R t : Rat) (ht : 0 ≤ t) (htr : t ≤ R) : R*t ≤ 2*R*t-t*t := by
  have hh : 0 ≤ t*(R-t) := Rat.mul_nonneg ht ((Rat.le_iff_sub_nonneg t R).mp htr)
  grind [Rat.sub_eq_add_neg, Rat.mul_add, Rat.add_mul]

-- Relative progress transfer, cross-multiplied; no division-by-zero issues.
theorem polar_progress (r M h s hp sp : Rat)
    (h0 : 0 ≤ h) (s0 : 0 ≤ s)
    (hu : r*r*hp ≤ h) (hl : s ≤ M*M*sp) :
    r*r*s*hp ≤ M*M*sp*h := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hu s0
  have h2 := Rat.mul_le_mul_of_nonneg_right hl h0
  have h3 := Rat.le_trans h1 h2
  grind [Rat.mul_comm, Rat.mul_assoc]

#print axioms dimension_coefficient
#print axioms cap_integrand
#print axioms polar_progress
#print axioms square_exponential
#print axioms exponent_arithmetic
#print axioms reciprocal_gap
end SmoothPolar34
