import Std

namespace PhaseTorus12

/-- The polar log-derivative expression of the Laguerre form. All scalars
are exact rationals in this algebraic companion; analytic arguments are in
phase-torus-cosine-detection-agent12.md. -/
theorem laguerre_polar (u v up vp c s : Rat) (h : c*c+s*s=1) :
  (u*c-v*s)*(u*c-v*s) - c*((u*u-v*v+up)*c-(2*u*v+vp)*s) =
  v*v-up*c*c+vp*c*s := by
  grind

/-- Endpoint modulus-square identity: if q=g'/g=u+iv, the two squared
moduli of 1+i q and 1-i q differ by -4v. -/
theorem endpoint_square (u v : Rat) :
  ((1-v)*(1-v)+u*u)-((1+v)*(1+v)+u*u) = -4*v := by
  grind

/-- Exact determinant evaluation for Q(c,s)=A c^2+B cs+C s^2. -/
theorem determinant_test (A B C : Rat) :
  A*(2*C)*(2*C)+B*(2*C)*(-B)+C*(-B)*(-B) = C*(4*A*C-B*B) := by
  grind

/-- A positive semidefinite form with a positive last diagonal entry
has nonnegative determinant. -/
theorem determinant_nonnegative (A B C : Rat) (hc : 0<C)
    (h : forall c s : Rat, 0 <= A*c*c+B*c*s+C*s*s) : B*B <= 4*A*C := by
  have hq := h (2*C) (-B)
  rw [determinant_test] at hq
  have he : C*(4*A*C-B*B) = C*(4*A*C)-C*(B*B) := by grind
  rw [he] at hq
  have hm : C*(B*B) <= C*(4*A*C) := by grind
  exact Rat.le_of_mul_le_mul_left hm hc

/-- Zero last diagonal entry forces the mixed coefficient to vanish. -/
theorem zero_diagonal (A B : Rat)
    (h : forall c s : Rat, 0 <= A*c*c+B*c*s) : B=0 := by
  by_cases hb : B=0
  · exact hb
  have hq := h 1 (-(A+1)/B)
  have he : (-(A+1)/B)*B = -(A+1) := Rat.div_mul_cancel hb
  have hh : A*1*1+B*1*(-(A+1)/B) = -1 := by grind
  rw [hh] at hq
  grind

/-- Difference of squared heights used to rule out identically equal
moduli of two nonidentical shifts. -/
theorem shifted_height_difference (y d : Rat) :
  (y+d)*(y+d)-(y-d)*(y-d)=4*y*d := by
  grind

/-- Constant endpoint comparison is the same sign as the imaginary
logarithmic derivative. -/
theorem endpoint_order (u v : Rat) (hv : v<0) :
  (1+v)*(1+v)+u*u < (1-v)*(1-v)+u*u := by
  have h := endpoint_square u v
  grind

#print axioms laguerre_polar
#print axioms endpoint_square
#print axioms determinant_test
#print axioms determinant_nonnegative
#print axioms zero_diagonal
#print axioms shifted_height_difference
#print axioms endpoint_order

end PhaseTorus12
