import Lean

/- The positivity kernel in the three-category, rank-two, threshold-one
   denominator estimate. This file formalizes only the polynomial kernel,
   not the probabilistic reductions or the full TP2 theorem. -/
theorem three_category_r1_polynomial_kernel
    (t x : Nat) (ht : 4 ≤ t) :
    0 ≤ (8 : Int) * ((t : Int) - 3) +
      4 * (t : Int) * ((t : Int) - 3) * (x : Int) +
      2 * (t : Int) * ((t : Int) + 3) * (x : Int)^2 +
      4 * (t : Int) * ((t : Int) - 1) * (x : Int)^3 := by
  have ht0 : 0 ≤ (t : Int) := Int.natCast_nonneg t
  have hx : 0 ≤ (x : Int) := Int.natCast_nonneg x
  have ht3 : 0 ≤ (t : Int) - 3 := by omega
  have ht1 : 0 ≤ (t : Int) - 1 := by omega
  have htplus : 0 ≤ (t : Int) + 3 := by omega
  have h8 : 0 ≤ (8 : Int) * ((t : Int) - 3) :=
    Int.mul_nonneg (by decide) ht3
  have h4 : 0 ≤ 4 * (t : Int) * ((t : Int) - 3) * (x : Int) := by
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    · decide
    · exact ht0
    · exact ht3
    · exact hx
  have h2 : 0 ≤ 2 * (t : Int) * ((t : Int) + 3) * (x : Int)^2 := by
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    · decide
    · exact ht0
    · exact htplus
    · exact Int.pow_nonneg hx
  have hlast : 0 ≤ 4 * (t : Int) * ((t : Int) - 1) * (x : Int)^3 := by
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    · decide
    · exact ht0
    · exact ht1
    · exact Int.pow_nonneg hx
  exact Int.add_nonneg (Int.add_nonneg (Int.add_nonneg h8 h4) h2) hlast
