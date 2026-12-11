import Std

namespace PermutonL2_69

-- The half-reservoir repair has at least one quarter of residual mass.
theorem residual_floor (r : Rat) (h : 1/2 <= r) : 1/4 <= r/2 := by
  grind

-- Scalar certificate without division: 0 <= t <= 1, r = 1 - t/2.
theorem residual_double (t r : Int) (ht0 : 0 <= t) (ht1 : t <= 2)
    (hr : r = 4-t) : 2 <= r ∧ r <= 4 := by omega

-- A balanced cut cannot carry a positive one-way flow.
theorem balanced_cut (out inn : Nat) (h : out = inn) (hz : inn = 0) : out = 0 := by omega

-- A perturbation whose negative part is bounded by the base remains positive.
theorem retain_positive (base neg pos scale : Nat) (h : neg <= base)
    (hs : 1 <= scale) : scale * base + pos >= neg := by
  have hh : base <= scale * base := by
    simpa using Nat.mul_le_mul_right base hs
  grind

end PermutonL2_69

namespace PermutonL2_69

-- If both row deficits are at most one, the numerator is at most one.
theorem product_cap (x y : Rat) (hx0 : 0 <= x) (hx1 : x <= 1)
    (hy0 : 0 <= y) (hy1 : y <= 1) : 0 <= x*y ∧ x*y <= 1 := by
  constructor
  · exact Rat.mul_nonneg hx0 hy0
  · have hxy : x*y <= 1*y := Rat.mul_le_mul_of_nonneg_right hx1 hy0
    simpa using Rat.le_trans hxy (show 1*y <= 1 by simpa using hy1)

-- The actual density bound after adding one half to a residual product.
theorem bounded_repair (x y m : Rat) (hx0 : 0 <= x) (hx1 : x <= 1)
    (hy0 : 0 <= y) (hy1 : y <= 1) (hm : 1/4 <= m) :
    1/2 + x*y/m <= 9/2 := by
  have h := product_cap x y hx0 hx1 hy0 hy1
  have hmpos : 0 < m := by grind
  have hmul : x*y <= 4*m := by grind
  have hd : x*y/m <= 4 := by
    by_cases hn : x*y/m <= 4
    · exact hn
    · have hl : 4 < x*y/m := by grind
      have hh := (Rat.lt_div_iff hmpos).mp hl
      grind
  grind

end PermutonL2_69

#print axioms PermutonL2_69.residual_floor
#print axioms PermutonL2_69.residual_double
#print axioms PermutonL2_69.balanced_cut
#print axioms PermutonL2_69.retain_positive
#print axioms PermutonL2_69.product_cap
#print axioms PermutonL2_69.bounded_repair
