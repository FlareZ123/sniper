import Std

/-! Scalar identities underlying the signed min-plus attraction theorem.
The trigonometric/hyperbolic Cauchy-Schwarz, probability recursion, and
continuous comparison arguments are proved in the companion manuscript. -/
namespace MinPlusAttraction73

def denPos (c d : Rat) := c+d-2*c*d
def denNeg (c d : Rat) := c+d+2*c*d

theorem pos_den (c d : Rat) : denPos c d = c*(1-d)+d*(1-c) := by
  unfold denPos
  grind

theorem neg_den (c d : Rat) : denNeg c d = c*(1+d)+d*(1+c) := by
  unfold denNeg
  grind

theorem pos_den_positive (c d : Rat) (hc : 0<c) (hd : 0<d)
    (hc1 : c<1) (hd1 : d<1) : 0<denPos c d := by
  rw [pos_den]
  have h1 : 0<c*(1-d) := Rat.mul_pos hc (by grind)
  have h2 : 0<d*(1-c) := Rat.mul_pos hd (by grind)
  grind

theorem neg_den_positive (c d : Rat) (hc : 0<c) (hd : 0<d) :
    0<denNeg c d := by
  rw [neg_den]
  have h1 : 0<c*(1+d) := Rat.mul_pos hc (by grind)
  have h2 : 0<d*(1+c) := Rat.mul_pos hd (by grind)
  grind

theorem pos_join_ratio (c d u : Rat) (h : denPos c d*u=c*(1-d)) :
    (1-c)*d*u = (1-d)*c*(1-u) := by
  unfold denPos at h
  grind

theorem neg_join_ratio (c d u : Rat) (h : denNeg c d*u=c*(1+d)) :
    (1+c*u)*d*u = c*(1-u)*(1+d*(1-u)) := by
  unfold denNeg at h
  grind

theorem pos_join_derivative (c d u : Rat) (h : denPos c d*u=c*(1-d)) :
    c*(1-u)*(1-d*(1-u)) = d*u*(1-c*u) := by
  unfold denPos at h
  grind

theorem neg_join_derivative (c d u : Rat) (h : denNeg c d*u=c*(1+d)) :
    c*(1-u)*(1+d*(1-u)) = d*u*(1+c*u) := by
  have h1 := neg_join_ratio c d u h
  grind

theorem pos_cauchy_factors (c d u : Rat) :
    (1-c*u)*(1-d*(1-u)) =
      (1-c)*(1-d)+c*d*u*(1-u)+(1-c)*d*u+(1-d)*c*(1-u) := by
  grind

theorem neg_cauchy_factors (c d u : Rat) :
    (1+c)*(1+d) = (1+c*u)*(1+d*(1-u))+
      c*d*u*(1-u)+(1+c*u)*d*u+c*(1-u)*(1+d*(1-u)) := by
  grind

theorem critical_join (t u : Rat) : t*(1-u)-(1-t)*u=t-u := by
  grind

theorem signed_time_composition (c d : Rat) :
    1-(1-c)*(1-d)=c+d-c*d := by grind

theorem reflected_mass_front (alpha e : Rat) :
    1-(alpha+(1-alpha)*e)=(1-alpha)*(1-e) := by grind

theorem lower_mask_finite (r R p : Rat) :
    (1-R)*r+R*(p*(2*r-r*r)+(1-p)*r*r)=r-R*(1-2*p)*r*(1-r) := by
  grind

theorem lower_mask_binary_split (r R p : Rat) :
    r-R*(1-2*p)*r*(1-r)=R*r*r+((1-R)*r+2*R*p*r*(1-r)) := by
  grind

theorem cauchy2_identity (x y z w : Rat) :
    (x*x+y*y)*(z*z+w*w)-(x*z+y*w)*(x*z+y*w) =
      (x*w-y*z)*(x*w-y*z) := by grind

theorem cauchy2 (x y z w : Rat) :
    (x*z+y*w)*(x*z+y*w) ≤ (x*x+y*y)*(z*z+w*w) := by
  have h := cauchy2_identity x y z w
  have hsq : 0 ≤ (x*w-y*z)*(x*w-y*z) := by
    have hor : 0 ≤ x*w-y*z ∨ x*w-y*z ≤ 0 := Rat.le_total
    rcases hor with hpos | hneg
    · exact Rat.mul_nonneg hpos hpos
    · have hnn : 0 ≤ -(x*w-y*z) := by grind
      have hs := Rat.mul_nonneg hnn hnn
      grind
  grind

theorem cauchy2_equal (x y z w : Rat) (h : x*w=y*z) :
    (x*z+y*w)*(x*z+y*w) = (x*x+y*y)*(z*z+w*w) := by
  have h1 := cauchy2_identity x y z w
  grind

#print axioms cauchy2_identity
#print axioms cauchy2
#print axioms cauchy2_equal
#print axioms pos_den
#print axioms neg_den
#print axioms pos_den_positive
#print axioms neg_den_positive
#print axioms pos_join_ratio
#print axioms neg_join_ratio
#print axioms pos_join_derivative
#print axioms neg_join_derivative
#print axioms pos_cauchy_factors
#print axioms neg_cauchy_factors
#print axioms critical_join
#print axioms signed_time_composition
#print axioms reflected_mass_front
#print axioms lower_mask_finite
#print axioms lower_mask_binary_split
end MinPlusAttraction73
