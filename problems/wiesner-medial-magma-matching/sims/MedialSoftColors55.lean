import Std

namespace MedialSoftColors55

def b : Rat := 11/400
def eps : Rat := 3/4000
def theta : Rat := 9/10
def A : Rat := 7/5
def p0 : Rat := 1-2*b
def w0 : Rat := 1-A*(1-p0)
def margin : Rat := p0-1-2*b+w0^2/2 - 4*p0^4/theta^2*(1-b-p0^2)

theorem parameter_ranges : 0 < eps ∧ eps < b^2 ∧ 0 < b ∧ b < 1/2 ∧ 0 < theta ∧ theta < 1 ∧ 0 < p0 ∧ 0 < w0 := by decide +kernel

theorem quadratic_tangent_margin : theta^2 * A^2 <= 4*(A-1) := by decide +kernel

theorem cubic_tangent_margin : theta^2 <= 27/32 := by decide +kernel

theorem image_derivative_margin : theta^2 <= 2*p0^4 ∧ 1 <= 6*p0^2-4-2*b := by decide +kernel

theorem scalar_derivative_margin : 0 < 3*p0^2-2-b ∧ 6 <= 1+A*w0+8*p0^3/theta^2*(3*p0^2-2-b) ∧ -3/2+6/theta^2-9 < 0 := by decide +kernel

theorem contradiction_margin : 0 < margin := by decide +kernel

-- Half-popularity weighting. On the lower-degree branch phi=d/h.
theorem soft_color_loss (h d phi C B : Rat)
    (hphi1 : phi<=1)
    (hrel : h*phi=d) (hC : C=h*d-B) (hB : 0<=B) :
    (1-phi)*C<=d*(h-d) := by
  have hp := Rat.mul_nonneg (show 0<=1-phi by grind) hB
  have he : (1-phi)*C+(1-phi)*B=d*(h-d) := by grind
  grind

-- The exact cancellation identity: subtract the same soft shortage in
-- the color-degree square bound and the weighted covered-cell lower bound.
theorem soft_shortage_cancel (h d phi : Rat) (hrel : h*phi=d) :
    (1-phi)*d^2=phi*d*(h-d) := by grind

-- Weighted remaining-color pair budget for a single row containing z.
-- If k>=2, x is k minus the distinguished color weight (at most one).
theorem weighted_row_square (k x Q : Rat)
    (hk : 2<=k) (hx : k-1<=x) (hQ : Q<=x) :
    (k-2)^2<=x^2-Q := by
  have h1 := Rat.mul_nonneg (show 0<=x-(k-1) by grind) (show 0<=x+k-2 by grind)
  have h2 : (k-2)^2<=(k-1)*(k-2) := by
    have H := Rat.mul_nonneg (show 0<=k-2 by grind) (show 0<=(k-1)-(k-2) by grind)
    grind
  grind

-- For K=2 colors, the weighted pair-covering polynomial dominates either
-- individual color weight and remains bounded by one.
theorem cover_two (x y : Rat) (hx : 0<=x) (hy : 0<=y) (hx1 : x<=1) (hy1 : y<=1) :
    x<=x+y-x*y ∧ y<=x+y-x*y ∧ x+y-x*y<=1 := by
  have h1 := Rat.mul_nonneg hy (show 0<=1-x by grind)
  have h2 := Rat.mul_nonneg hx (show 0<=1-y by grind)
  have h3 := Rat.mul_nonneg (show 0<=1-x by grind) (show 0<=1-y by grind)
  grind

-- For row weights in [0,1], lost product weight is at most the sum of
-- the two endpoint deficits.
theorem endpoint_deficit (u v : Rat) (hu : u<=1) (hv : v<=1) :
    1-u*v<=(1-u)+(1-v) := by
  have h := Rat.mul_nonneg (show 0<=1-u by grind) (show 0<=1-v by grind)
  grind

theorem quadratic_tangent (x : Rat) :
    theta^2*(1-A+A*x)<=x^2 := by
  have hsq := Rat.mul_nonneg (show 0<= (x-theta^2*A/2)^2 by
    by_cases h : 0<=x-theta^2*A/2
    · have H := Rat.mul_nonneg h h
      grind
    · have H := Rat.mul_nonneg (show 0<=-(x-theta^2*A/2) by grind) (show 0<=-(x-theta^2*A/2) by grind)
      grind) (show 0<=(1:Rat) by decide)
  have hc : 0 <= theta^2*(A-1)-theta^4*A^2/4 := by decide +kernel
  grind

theorem cubic_tangent (x : Rat) (hx : 0<=x) :
    (27/32:Rat)*(2*x-1)<=x^3 := by
  have hsq : 0<=(x-3/4)^2 := by
    by_cases h : 0<=x-3/4
    · have H := Rat.mul_nonneg h h
      grind
    · have H := Rat.mul_nonneg (show 0<=-(x-3/4) by grind) (show 0<=-(x-3/4) by grind)
      grind
  have h := Rat.mul_nonneg hsq (show 0<=x+3/2 by grind)
  grind

#print axioms parameter_ranges
#print axioms quadratic_tangent_margin
#print axioms cubic_tangent_margin
#print axioms image_derivative_margin
#print axioms scalar_derivative_margin
#print axioms contradiction_margin
#print axioms soft_color_loss
#print axioms soft_shortage_cancel
#print axioms weighted_row_square
#print axioms cover_two
#print axioms endpoint_deficit
#print axioms quadratic_tangent
#print axioms cubic_tangent

end MedialSoftColors55
