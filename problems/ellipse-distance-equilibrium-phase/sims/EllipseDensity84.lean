import Std

set_option maxHeartbeats 4000000

namespace EllipseDensity84

-- Origin cancellation in the angular second derivative of the prepositive
-- cumulative: the regular odd kernel contributes zero, and the cusp contributes
-- a^2/4 times F(0)=1/2.
theorem origin_coefficient (A : Rat) :
    (3*A-4)/16-(A-1)/4 = -A/16 := by grind

theorem origin_cancellation (A : Rat) :
    2*((3*A-4)/16-(A-1)/4)+(A/4)*(1/2)=0 := by grind

-- The total derivative of b(x,x) is b_x+b_y; this is the exact coefficient
-- of F in the third derivative after differentiating the diagonal cusp.
theorem cusp_third (bx byy : Rat) :
    2*(3*bx+byy)=2*(2*bx+(bx+byy)) := by grind

-- D=c d/dx: expansion of D^3 from D^2=c^2 P''+c c' P'.
theorem angular_third (c cp cpp p1 p2 p3 : Rat) :
    c*(2*c*cp*p2+c^2*p3+(cp^2+c*cpp)*p1+c*cp*p2) =
      c^3*p3+3*c^2*cp*p2+c*(cp^2+c*cpp)*p1 := by grind

-- The denominator of the near-minor multiplier is
-- D(x)=A+(4-2A)x^2+A x^4.  Its first and second derivatives are negative
-- on x in [0,1/7], except for the first derivative at zero.
theorem minor_first_identity (A x : Rat) :
    2*(4-2*A)*x+4*A*x^3=4*x*(2-A*(1-x^2)) := by grind

theorem minor_second_identity (A x : Rat) :
    2*(4-2*A)+12*A*x^2=8-4*A*(1-3*x^2) := by grind

theorem minor_first_sign (A X : Rat) (hA : 6<=A) (hX : 0<=X ∧ X<=1/49) :
    2-A*(1-X)<0 := by
  have h : 0 <= (A-6)*(1-X) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem minor_second_sign (A X : Rat) (hA : 6<=A) (hX : 0<=X ∧ X<=1/49) :
    8-4*A*(1-3*X)<0 := by
  have h : 0 <= (A-6)*(1-3*X) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- The elementary trigonometric bounds cos(theta)>=1-theta^2/2 and
-- sin(theta)<=theta, theta<=4/7, give this rational margin for W_xx.
theorem minor_weight_margin (x s c : Rat) (hx : 0<=x ∧ x<=1/7)
    (hs : 0<=s ∧ s<=4/7) (hc : 41/49<=c) :
    37/49<=c-x*s := by
  have h : 0 <= (1/7-x)*s := Rat.mul_nonneg (by grind) hs.1
  grind

-- Multiplying two nonnegative, nondecreasing convex factors preserves
-- strict curvature if the second factor has positive second derivative.
theorem product_convex (m m1 m2 f f1 f2 : Rat)
    (hm : 0<m) (hm1 : 0<=m1) (hm2 : 0<=m2)
    (hf : 0<=f) (hf1 : 0<=f1) (hf2 : 0<f2) :
    0<m2*f+2*m1*f1+m*f2 := by
  have h0 := Rat.mul_nonneg hm2 hf
  have h1 := Rat.mul_nonneg hm1 hf1
  have h2 := Rat.mul_pos hm hf2
  grind

theorem angular_convex (c cp p1 p2 : Rat)
    (hc : 0<c) (hcp : 0<=cp) (h1 : 0<=p1) (h2 : 0<p2) :
    0<c^2*p2+c*cp*p1 := by
  have h0 := Rat.mul_pos (Rat.mul_pos hc hc) h2
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0<=c) hcp) h1
  grind

-- Parameter coverage, using only exact rationals.
theorem branch_overlap : (264 : Rat)/2048=528/4096 := by grind

theorem bridge_containment :
    (83 : Rat)^2*606 <= 32^2*4096 ∧
    179^2*528 >= (64 : Rat)^2*4096 := by grind

theorem threshold_covered :
    (260011967505960 : Rat)^2*606 > (100000000000000 : Rat)^2*4096 := by grind

#print axioms origin_coefficient
#print axioms origin_cancellation
#print axioms cusp_third
#print axioms angular_third
#print axioms minor_first_identity
#print axioms minor_second_identity
#print axioms minor_first_sign
#print axioms minor_second_sign
#print axioms minor_weight_margin
#print axioms product_convex
#print axioms angular_convex
#print axioms branch_overlap
#print axioms bridge_containment
#print axioms threshold_covered

end EllipseDensity84
