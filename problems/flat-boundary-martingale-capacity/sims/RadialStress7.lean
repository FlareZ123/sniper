import Std

namespace RadialStress7

-- The elementary radial reserve inequality after multiplying by 1-u.
theorem radialReserve (u r : Rat) (hu : 0 ≤ u) (hr : r ≤ 1) :
    r - u ≤ r * (1 - u) := by
  have h : 0 ≤ u * (1-r) := Rat.mul_nonneg hu (by grind)
  grind

-- Pointwise completed square with no divisions: multiply by H^3.
theorem clearedSquare (D L H W lam U J : Rat) (h : H = W + lam) :
    D^2*H^2 - 2*D*L*H + 2*L^2 + U*H^2 - J*H + 2*D*H^3 + W*H^3 =
    (D*H-L+H^2)^2 + L^2 - lam*H^3 + 2*L*H^2 + U*H^2 - J*H := by
  grind

-- Scalar factor from a boundary rank-one derivative, tr((a n^T)^2).
theorem rankOneTrace2 (a b c d : Rat) :
    (a*c)^2 + 2*(a*d)*(b*c) + (b*d)^2 = (a*c+b*d)^2 := by grind

theorem rankOneTrace2Nonneg (a b c d : Rat) :
    0 ≤ (a*c)^2 + 2*(a*d)*(b*c) + (b*d)^2 := by
  rw [rankOneTrace2]
  by_cases h : 0 ≤ a*c+b*d
  · have hh := Rat.mul_nonneg h h
    grind
  · have hneg : 0 ≤ -(a*c+b*d) := by grind
    have hh := Rat.mul_nonneg hneg hneg
    grind

-- Spherical centroid coefficient after clearing n^2 (n+2)^2 (n+4).
theorem centroidNumerator (n : Rat) :
    18*n*(n+3)*(n+4) - 90*n*(n+2) - 6*n*(n+2)*(n+4)
      - 15*n^2*(n+2) + 6*n*(n+4)*(2*n+1) - 3*n*(n+2)*(n+4)
      = 6*n*(n-1)*(n+2) := by grind

theorem centroidPositive (n : Rat) (hn : 1 < n) :
    0 < 6*n*(n-1)*(n+2) := by
  have h0 : 0 < n := by grind
  have h1 : 0 < n-1 := by grind
  have h2 : 0 < n+2 := by grind
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide) h0) h1) h2

#print axioms radialReserve
#print axioms clearedSquare
#print axioms rankOneTrace2
#print axioms rankOneTrace2Nonneg
#print axioms centroidNumerator
#print axioms centroidPositive

end RadialStress7
