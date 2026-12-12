import Std.Tactic

-- Algebraic certificates for the sharp equal-weight threshold 5/27.
-- Real and complex analytic arguments are in the accompanying manuscript.

def h (l w : Int) := w^3 - w^2 + l*w + l^2

theorem critical_cubic_scaled (w : Int) :
  729*w^3 - 729*w^2 + 135*w + 25 = (9*w-5)^2*(9*w+1) := by grind

theorem branch_identity (l w : Int) :
  (w*w-w)*(w*w-l*l) + l*(w*w+l)*(w+l) = (w+l)*h l w := by
  unfold h
  grind

def disc4 (b c d e : Int) : Int :=
  256*e^3 - 192*b*d*e^2 - 128*c^2*e^2 + 144*c*d^2*e - 27*d^4 +
  144*b^2*c*e^2 - 6*b^2*d^2*e - 80*b*c^2*d*e + 18*b*c*d^3 +
  16*c^4*e - 4*c^3*d^2 - 27*b^4*e^2 + 18*b^3*c*d*e - 4*b^3*d^3 -
  4*b^2*c^3*e + b^2*c^2*d^2

def q (l : Int) : Int :=
  229*l^9 + 7060*l^8 + 74752*l^7 + 329768*l^6 + 661862*l^5 +
  553604*l^4 + 67040*l^3 - 75248*l^2 + 20053*l - 2048

theorem quartic_discriminant (l : Int) :
  disc4 (8+6*l) (24+29*l+8*l^2) (32+41*l+14*l^2+l^3) (16+12*l+l^2) = l^3*q l := by
  unfold disc4 q
  grind

def qhom (a b : Int) : Int :=
  229*a^9 + 7060*a^8*b + 74752*a^7*b^2 + 329768*a^6*b^3 +
  661862*a^5*b^4 + 553604*a^4*b^5 + 67040*a^3*b^6 - 75248*a^2*b^7 +
  20053*a*b^8 - 2048*b^9

theorem quartic_mobius (u : Int) :
  qhom (4*u) (25*(1+u)) =
  -203420577572524*u^9 - 9507636293436000*u^8 - 61659401064770000*u^7 -
  192169854710500000*u^6 - 361916425903125000*u^5 - 445617904062500000*u^4 -
  363938925781250000*u^3 - 190683398437500000*u^2 - 58073120117187500*u -
  7812500000000000 := by
  unfold qhom
  grind

def ap (u : Int) := 3*u^8 + 2*u^6 + 2*u^4 + 3*u^2
def bp (u : Int) := 2*u^9 + 3*u^7 + 3*u^5 + 3*u^3 + 2*u
def cp (u : Int) := u^10+1
def dp (u : Int) := u^9+u^7+u^5+u^3+u

theorem sine_numerator (c u : Int) :
  4*c^3*u^2*(1-u^8) - (1-c*u)^2*(c*u^2+c+u) +
  u^8*(u-c)^2*(c*u^2+c+u) =
  (1-u^2)*(ap u*c^3+bp u*c^2-cp u*c-dp u) := by
  unfold ap bp cp dp
  grind

def anchor (u : Int) := 2197*ap u + 3380*bp u - 5200*cp u - 8000*dp u

theorem anchor_expanded (u : Int) : anchor u =
  -5200*u^10 - 1240*u^9 + 6591*u^8 + 2140*u^7 + 4394*u^6 + 2140*u^5 +
  4394*u^4 + 2140*u^3 + 6591*u^2 - 1240*u - 5200 := by
  unfold anchor ap bp cp dp
  grind

def Q (y : Int) := -5200*y^5-1240*y^4+32591*y^3+7100*y^2-41379*y-4620

theorem anchor_reciprocal (u : Int) :
  anchor u = -5200*(u*u+1)^5 - 1240*u*(u*u+1)^4 +
  32591*u^2*(u*u+1)^3 + 7100*u^3*(u*u+1)^2 - 41379*u^4*(u*u+1) - 4620*u^5 := by
  rw [anchor_expanded]
  grind

theorem Q_shift (z : Int) :
  Q (z+2) = 15510-77567*z-243114*z^2-185329*z^3-53240*z^4-5200*z^5 := by
  unfold Q
  grind

theorem Q_positive_endpoint :
  15510*(70:Int)^5-77567*9*70^4-243114*9^2*70^3-185329*9^3*70^2-
  53240*9^4*70-5200*9^5 = 1864995397500 := by decide

#print axioms critical_cubic_scaled
#print axioms branch_identity
#print axioms quartic_discriminant
#print axioms quartic_mobius
#print axioms sine_numerator
#print axioms anchor_expanded
#print axioms anchor_reciprocal
#print axioms Q_shift
#print axioms Q_positive_endpoint
