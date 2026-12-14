import Lean

-- Algebraic identities for the degree-one meridian obstruction.
set_option maxHeartbeats 800000

def Q (r h g u z : Rat) : Rat :=
  (r*r+h*h-g*g+2*r*u-2*h*z)^2+4*g*g*(z-h)^2

def G (r h g a u z : Rat) : Rat :=
  4*r*(2*h*h-a*a)+4*(r*r-h*h-g*g-a*a)*u-8*r*h*z

theorem tip_difference (r h g d : Rat) :
  Q r h g (-r) d - Q r h g (-r) (-d) =
    8*d*h*(r*r-h*h-g*g) := by
  unfold Q
  grind

theorem tip_zero_height (r g d : Rat)
    (hd : d*d = 1/4-r*r) :
  Q r 0 g (-r) d - g*g = (g*g-r*r)^2 := by
  unfold Q
  grind

theorem tip_balanced (r h g d : Rat)
    (hd : d*d = 1/4-r*r) (hb : h*h+g*g=r*r) :
  Q r h g (-r) d-g*g = (1-4*r*r)*h*h := by
  unfold Q
  grind

theorem quotient_zero_height (r g a u z : Rat)
    (hz : z*z=1/4-u*u) (ha : a*a=(g*g-r*r)^2) :
  Q r 0 g u z-4*a*a*(r+u)^2-(a*a+g*g) =
    (r+u)*G r 0 g a u z := by
  unfold Q G
  grind

theorem quotient_balanced (r h g a u z : Rat)
    (hz : z*z=1/4-u*u) (hb : h*h+g*g=r*r)
    (ha : a*a=(1-4*r*r)*h*h) :
  Q r h g u z-4*a*a*(r+u)^2-(a*a+g*g) =
    (r+u)*G r h g a u z := by
  unfold Q G
  grind

theorem discriminant_factor (q b r : Rat) :
  (q+b*b-r*r)^2-4*b*b*q =
    (q-(b+r)^2)*(q-(b-r)^2) := by
  grind

theorem discriminant_difference (b k N : Rat) :
  ((b+k)^2-N)-((b-k)^2-N)=4*b*k := by
  grind

#print axioms tip_difference
#print axioms tip_zero_height
#print axioms tip_balanced
#print axioms quotient_zero_height
#print axioms quotient_balanced
#print axioms discriminant_factor
#print axioms discriminant_difference
