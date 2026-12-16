import Std.Tactic
set_option warningAsError true

-- Cross multiplication of neighboring separated odd-block lines.
theorem neighboring_lines (m n : Int) :
    (m+3)*(n-m-2)*(m+2) - (m+1)*(n-m)*(m+4) =
      2*(n-((m+3)^2-3)) := by grind

-- Exact enlargement numerator bound for one incomparable in the core:
-- multiply the two Bernoulli-variance bounds by the nonnegative coefficients.
theorem one_incomparable_coefficients (m n : Int) :
    (n+2)+(n-m-1)*(m+2)=(m+3)*(n-m) := by grind

-- The even comparable block with a genuine cross is strictly dominated by
-- the preceding odd block (same coefficient, one extra unit).
theorem even_cross_domination (m n : Int) (hm : 0 < m) :
    m*(n-m) < m*(n-m+1) := by grind

-- Endpoint interpolation: for a common positive denominator, an affine
-- inequality at both ends remains true on the intervening segment.
theorem affine_segment (a b c d l r k : Int)
    (hl : l <= k) (hr : k <= r) (hne : l < r)
    (h1 : a*l+b <= c*l+d) (h2 : a*r+b <= c*r+d) :
    a*k+b <= c*k+d := by
  have p := Int.mul_nonneg (show 0 <= r-k by omega) (show 0 <= (c*l+d)-(a*l+b) by omega)
  have q := Int.mul_nonneg (show 0 <= k-l by omega) (show 0 <= (c*r+d)-(a*r+b) by omega)
  have h : 0 <= (r-l)*((c*k+d)-(a*k+b)) := by grind
  by_cases hc : a*k+b <= c*k+d
  · exact hc
  · have hneg : (c*k+d)-(a*k+b) < 0 := by omega
    have hh := Int.mul_pos_of_neg_of_neg (show l-r<0 by omega) hneg
    grind

#print axioms neighboring_lines
#print axioms one_incomparable_coefficients
#print axioms even_cross_domination
#print axioms affine_segment
