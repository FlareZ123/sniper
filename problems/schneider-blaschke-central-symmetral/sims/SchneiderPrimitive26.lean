import Std

/-! Scalar arithmetic used in the degree-two primitive mixed-volume and
constant-relative-eigenvalue obstruction.  The geometric, valuation-theoretic
and elliptic arguments are proved separately in prose. -/
namespace SchneiderPrimitive26
open Std Lean.Grind
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem primitive_square (a b : R) :
    b + 2*a*(-a) + a^2 = b-a^2 := by grind

theorem positive_quartic (a b : R) (ha : 0 < a) (hb : a^2 <= b) : 0 < b := by
  have h := OrderedRing.mul_pos ha ha
  grind

theorem quartic_endpoint_bound (a b d : R) (ha : 0 < a) (hd : d=3*a)
    (hd1 : d<1) (haf : (1-a)*(b-a) <= 4*a^2) : b<d := by
  subst d
  by_cases h : b<3*a
  · exact h
  have h1 : 0 <= b-3*a := by grind
  have h2 : 0 <= 1-a := by grind
  have h3 := OrderedRing.mul_nonneg h1 h2
  have h4 : 0 < 1-3*a := by grind
  have h5 := OrderedRing.mul_pos ha h4
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem characteristic_eval (x y z d k c : R)
    (hs : x*y+x*z+y*z = -d)
    (hp : x*y*z = -k*(x+y+z)) (hc : c^2=k) :
    (c-x)*(c-y)*(c-z)=c*(k-d) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem characteristic_factor (x y z d c t : R)
    (hs : x*y+x*z+y*z = -d)
    (hp : x*y*z = -d*(x+y+z)) (hc : c^2=d) :
    (t-x)*(t-y)*(t-z)=(t-c)*(t+c)*(t-(x+y+z)) := by grind

theorem two_plane_product_obstruction (x y z a : R) (ha : 0<a)
    (hxy : x*y= -a) (hxz : x*z= -a) (hyz : y*z= -a) : False := by
  have hprod : (x*y*z)^2 = -(a*a*a) := by grind
  have hsq := OrderedRing.sq_nonneg (a := x*y*z)
  have h1 := OrderedRing.mul_pos ha ha
  have h2 := OrderedRing.mul_pos h1 ha
  rw [hprod] at hsq
  grind

theorem complex_ground_coefficient (a v q : R)
    (h : a-v^2+v*q<0) : a<v^2-v*q := by grind

theorem relative_support_bound (a p r v q : R)
    (_hp : 0 <= p) (hr : 0 <= r)
    (hv1 : -p <= v) (hv2 : v <= p)
    (hq1 : -(2*r) <= q) (hq2 : q <= 2*r)
    (hw : a < v^2-v*q) : a < p^2+2*r*p := by
  have hv := OrderedRing.mul_nonneg (a := p-v) (b := p+v) (by grind) (by grind)
  by_cases hvp : 0 <= v
  · have hh := OrderedRing.mul_nonneg (a := v) (b := q+2*r) hvp (by grind)
    have hp1 := OrderedRing.mul_nonneg (a := 2*r) (b := p-v) (by grind) (by grind)
    grind
  · have hh := OrderedRing.mul_nonneg (a := -v) (b := 2*r-q) (by grind) (by grind)
    have hp1 := OrderedRing.mul_nonneg (a := 2*r) (b := p+v) (by grind) (by grind)
    grind

end SchneiderPrimitive26

#print axioms SchneiderPrimitive26.primitive_square
#print axioms SchneiderPrimitive26.positive_quartic
#print axioms SchneiderPrimitive26.quartic_endpoint_bound
#print axioms SchneiderPrimitive26.characteristic_eval
#print axioms SchneiderPrimitive26.characteristic_factor
#print axioms SchneiderPrimitive26.two_plane_product_obstruction
#print axioms SchneiderPrimitive26.complex_ground_coefficient
#print axioms SchneiderPrimitive26.relative_support_bound
