import Std

namespace BoseBurtonC2_8

/-- The nonzero-frequency average in the first Fourier cut gives
    3*a <= 2*b in common-denominator units. If 3*b <= D then
    a*(4*D+b) <= D^2: the second cut never loses the bound t/m <= beta. -/
theorem cut_product_bound (a b D : Int) (_ha : 0 ≤ a) (hb : 0 ≤ b)
    (hD : 0 ≤ D) (h1 : 3*a ≤ 2*b) (h2 : 3*b ≤ D) :
    a*(4*D+b) ≤ D*D := by
  have h3 : 9*a ≤ 2*D := by omega
  have h4 : 3*(4*D+b) ≤ 13*D := by omega
  have h5 : 0 ≤ 3*(4*D+b) := by omega
  have h6 : 0 ≤ 2*D := by omega
  have h7 := Int.mul_le_mul_of_nonneg_right h3 h5
  have h8 := Int.mul_le_mul_of_nonneg_left h4 h6
  have hh : (9*a)*(3*(4*D+b)) ≤ (2*D)*(13*D) := Int.le_trans h7 h8
  have h9 : 27*(a*(4*D+b)) ≤ 26*(D*D) := by
    calc
      27*(a*(4*D+b)) = (9*a)*(3*(4*D+b)) := by grind
      _ ≤ (2*D)*(13*D) := hh
      _ = 26*(D*D) := by grind
  have h10 : 0 ≤ D*D := Int.mul_nonneg hD hD
  omega

/-- For a cut with density <= beta < 1/3, the decreasing branch of the
    quadratic 3*t*(m-2*t)/m^2 cannot contain a feasible t >= m/4.
    Integer scaling with common denominator D. -/
theorem exclude_large_branch (t b D : Int) (hD : 0 < D)
    (ht : 4*t ≥ D) (htb : t ≤ b) (hb : 3*b < D)
    (hdefect : 3*t*(D-2*t) ≤ b*D) : False := by
  have h1 : 0 ≤ b-t := by omega
  have h2 : 0 ≤ 2*(b+t)-D := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : 0 < b := by omega
  have h5 : 0 < 2*(D-3*b) := by omega
  have h6 := Int.mul_pos h4 h5
  grind

/-- On the small branch the quadratic is strictly increasing, in exactly
    the range needed for the near-flat cutoff. -/
theorem small_branch_strict (t a D : Int) (_ha : 0 ≤ a) (hat : a < t)
    (ht : 4*t ≤ D) : 3*a*(D-2*a) < 3*t*(D-2*t) := by
  have h1 : 0 < t-a := by omega
  have h2 : 0 < D-2*(t+a) := by omega
  have h3 := Int.mul_pos h1 h2
  grind

#print axioms cut_product_bound
#print axioms exclude_large_branch
#print axioms small_branch_strict

end BoseBurtonC2_8
