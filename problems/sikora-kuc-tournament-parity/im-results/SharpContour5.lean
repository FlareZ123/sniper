import Std
namespace SharpContour5

/-- The tangent-line bound on the scalar exponential is the entire
    algebraic content of the sharpened numerical-range minimization. -/
theorem tangent_join (L w E e : Rat) (hE : 1 + L - w <= E) (he : 0 <= e) :
    e*L <= e*(w-1+E) := by
  have h : L <= w-1+E := by grind
  exact Rat.mul_le_mul_of_nonneg_left h he

/-- The radial logarithm loss exceeds the endpoint entropy loss
    by one epsilon in the improved contour. -/
theorem sharp_exponent (D e L a b : Rat) (hL : L=2*D+4)
    (ha : a <= (3-L)*e) (hb : b <= 2*D*e) : a+b <= -e := by
  have hsum : (3-L)*e + 2*D*e = -e := by grind
  grind

/-- A lower bound at the minimal count remains valid at every larger
    coefficient index. Here A and B are negative log probabilities. -/
theorem larger_index (D A B : Rat) (hD : 0<=D) (hAB : A<=B) :
    D*A<=D*B := Rat.mul_le_mul_of_nonneg_left hAB hD

/-- Exact normalization of the entropy scale in the fair-region theorem. -/
theorem entropy_scale (l a n d u : Rat) (hn : 0<n)
    (h : d*n = l*u-a) : d = (l*u-a)/n := by
  have hn0 : n ≠ 0 := by grind
  rw [← h, Rat.mul_div_cancel hn0]

#print axioms tangent_join
#print axioms sharp_exponent
#print axioms larger_index
#print axioms entropy_scale
end SharpContour5
