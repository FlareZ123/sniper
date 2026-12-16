import Std

/-! Exact rational algebra underlying the asymmetric binary sixth-moment
certificate. Real cone duality, Hilbert's theorem and compactness arguments
are proved or cited in the companion manuscript. -/
namespace AsymmetricFrameAgent36

-- The degree-3 Hankel quadratic form of the binary sixth moment.
def hankel (d e k x y z u : Rat) : Rat :=
  d*x^2 + 2*k*x*y + 2*x*z + y^2 + 2*y*u + z^2 + 2*k*z*u + e*u^2

theorem hankel_square (k a b x y z u : Rat) :
  hankel (1+k^2+a) (1+k^2+b) k x y z u =
    (y+k*x+u)^2 + (z+x+k*u)^2 + a*x^2-4*k*x*u+b*u^2 := by
  unfold hankel
  grind

theorem rem_square (a b k x u : Rat) :
  a*(a*x^2-4*k*x*u+b*u^2) = (a*x-2*k*u)^2 + (a*b-4*k^2)*u^2 := by grind

theorem rank_one_square (t a b x y z u : Rat) :
  hankel (1+(t*a*b)^2+2*t*b^2) (1+(t*a*b)^2+2*t*a^2)
    (t*a*b) x y z u =
    (y+t*a*b*x+u)^2 + (z+x+t*a*b*u)^2 + 2*t*(b*x-a*u)^2 := by
  unfold hankel
  grind

private theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  rw [show x^2=x*x by grind]
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem rank_one_psd (t a b x y z u : Rat) (ht : 0 ≤ t) :
  0 ≤ hankel (1+(t*a*b)^2+2*t*b^2) (1+(t*a*b)^2+2*t*a^2)
    (t*a*b) x y z u := by
  rw [rank_one_square]
  have h1 := sq_nonneg (y+t*a*b*x+u)
  have h2 := sq_nonneg (z+x+t*a*b*u)
  have h3 := Rat.mul_nonneg (show 0 ≤ 2*t by grind) (sq_nonneg (b*x-a*u))
  grind

-- In the projection-complement construction the residual 2x2 determinant
-- follows from the Cauchy-Schwarz bound on an off-diagonal entry.
theorem complement_determinant (t a b h : Rat) (hh : h^2 ≤ a*b) :
  4*t^2*h^2 ≤ (2*t*a)*(2*t*b) := by
  have hn := Rat.mul_nonneg (show 0 ≤ 4*t^2 by have := sq_nonneg t; grind)
    (show 0 ≤ a*b-h^2 by grind)
  grind

-- The diagonal residual after summing all asymmetric pair certificates,
-- including cancellation of odd powers via the frame relation.
theorem rank_budget (r k t w alpha : Rat) :
  15*(w-alpha) - (r-w+(t^2-6*t)*(1-w)+2*t*(k-1+w)) =
  (t-4)^2*w-r-t^2+(8-2*k)*t-15*alpha := by grind

theorem codimension_budget (r k w alpha : Rat) :
  15*(w-alpha) - (r-w+((4-k)^2-6*(4-k))*(1-w)+2*(4-k)*(k-1+w)) =
  k^2*w+(4-k)^2-r-15*alpha := by grind

theorem one_relation_budget (r w alpha : Rat) :
  15*(w-alpha) - (r-w+(3^2-6*3)*(1-w)+2*3*w) =
  w+9-r-15*alpha := by grind

theorem ternary_residual (w : Rat) :
  15*(w-2/5) - (3-w+(3^2-6*3)*(1-w)+2*3*w) = w := by grind

-- Spectral-coherence version; L is an upper bound on weighted row sums.
theorem coherence_budget (r t w alpha L : Rat) :
  15*(w-alpha) - (r-w+(t^2-6*t)*(1-w)+2*t*L*w) =
  9-r-(t-3)^2-15*alpha+((t-3)^2+7-2*t*L)*w := by grind

-- Number of affine equations for the normalized ternary catalecticant slice.
theorem rank_five_impossible (r : Nat) (hr : 5 ≤ r) : 12 < r*(r+1)/2 := by
  have h1 : 25 ≤ r*r := Nat.mul_le_mul hr hr
  have h2 : r*(r+1) = r*r+r := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- Refined additive block criterion and its universal nine-dimensional case.
theorem refined_cost (m n1 n2 t : Rat) (h : m=n1+2*n2+3*t) :
  n1/16+n2/8+t/3 = (3*m+7*t)/48 := by grind

theorem nine_dimension (m t : Rat) (hm : m ≤ 9) (ht : 3*t ≤ m) :
  3*m+7*t ≤ 48 := by grind

theorem fixed_multiplier_capacity : (3:Rat)+15*(2/5)=9 := by grind

#print axioms hankel_square
#print axioms rem_square
#print axioms rank_one_square
#print axioms rank_one_psd
#print axioms complement_determinant
#print axioms rank_budget
#print axioms codimension_budget
#print axioms one_relation_budget
#print axioms ternary_residual
#print axioms coherence_budget
#print axioms rank_five_impossible
#print axioms refined_cost
#print axioms nine_dimension
#print axioms fixed_multiplier_capacity
end AsymmetricFrameAgent36
