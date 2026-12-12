import Std

-- Algebra at an ancestor of a distinguished unit gap.
theorem ancestor_affine (s f A x : Int) :
    (1 + (s-1)*f)*A+(1-x)*f = A+((s-1)*A+1-x)*f := by
  grind

-- Multiplying the mixed-derivative ratios by a positive ancestor constant.
theorem ratio_four (G Q c : Int) (hG : 1 <= G) (hQ : Q <= 2*G)
    (hc : 1 <= c) : 1+c*(G+Q) <= 4*c*G := by
  have h : 0 <= c*(2*G-Q) := Int.mul_nonneg (by omega) (by omega)
  have h' : 0 <= (c-1)*G := Int.mul_nonneg (by omega) (by omega)
  grind

-- The exact middle interval lies simultaneously in the decreasing A-tail
-- and in the increasing G-prefix.
theorem middle_indices (a b R n : Int) (hb : b >= R-a-1)
    (hn1 : a+1 <= n) (hn2 : n <= R) : R-b <= n ∧ n-a-1 <= b := by
  omega

theorem middle_difference (A A' G G' : Int) (ha : A' <= A)
    (hg : G <= G') : A'-G' <= A-G := by omega

-- The shift disappears from every fixed coefficient when the gap is inflated.
theorem shifted_coefficient (a n : Nat) (h : n <= a) : n < a+1 := by omega

#print axioms ancestor_affine
#print axioms ratio_four
#print axioms middle_indices
#print axioms middle_difference
#print axioms shifted_coefficient
