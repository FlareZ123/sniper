import Std
set_option autoImplicit false

-- Algebra of the limiting meridian block. All are polynomial identities.
def kn (A B x : Int) : Int := (A-B)*x^2+2*B*x+B

def jn (A B x : Int) : Int :=
  A^2*x^4-4*A*B*x^4+4*A*B*x^3+2*A*B*x^2+
  3*B^2*x^4-10*B^2*x^3-2*B^2*x^2+6*B^2*x+3*B^2

def defect (A B x : Int) : Int :=
  A^2*x^5+A*B*(-2*x^5+2*x^4+2*x^3)+
  B^2*(x^5-2*x^4-4*x^3+3*x+2)

def gain (A B x : Int) : Int :=
  A^2*x^6+3*A^2*x^5+2*A*B*x^6+6*A*B*x^5+
  4*B*(4*A-B)*x^4+8*A*B*x^3+4*B^2*x^3+
  20*B^2*x^2+20*B^2*x+8*B^2

theorem singular_schur_numerator (A B x : Int) :
  jn A B x+(x-1)*(kn A B x)^2 = defect A B x := by
  unfold jn kn defect
  grind

theorem singular_tip_gain (A B x : Int) :
  A*(A+2*B)*x^5*(x+1)^2-4*defect A B x = (x-1)*gain A B x := by
  unfold defect gain
  grind

theorem singular_gain_at_tip (A B : Int) :
  gain A B 1 = 4*(A+2*B)*(A+6*B) := by
  unfold gain
  grind

def ynum (A B x : Int) : Int := -(A*x^2+2*A*x+2*B)
def s1num (A B x : Int) : Int :=
  2*(A-B)*x^4+4*B*x^3+(8*B-5*A)*x^2-8*B*x-4*B

-- Clearing denominators from Y1=(G1+K)/(x^2-1).
theorem first_boundary_coefficient (A B x : Int) :
  (x^2-1)*ynum A B x = (-A*x^2*(x+1)+2*(A*x-B*x+B))*(x+1) := by
  unfold ynum
  grind

-- The remainder after the nonnegative far-field leading term.
theorem short_far_positive_leading (A B x : Int) :
  s1num A B x - 2*(A-B)*x^2*(x+1)^2 =
  (-4*A+8*B)*x^3+(10*B-7*A)*x^2-8*B*x-4*B := by
  unfold s1num
  grind

theorem boundary_derivative_recovery
    (z t a b d X Y Xt Yt TT TV VV R : Int)
    (hx : Xt=TT+TV) (hy : Yt=TV+VV)
    (hr : R=a*X-b*Y-d*(z*TT+t*VV)) :
    d*(z+t)*TV=R-a*X+b*Y+d*(z*Xt+t*Yt) := by grind

#print axioms singular_schur_numerator
#print axioms singular_tip_gain
#print axioms singular_gain_at_tip
#print axioms first_boundary_coefficient
#print axioms short_far_positive_leading
#print axioms boundary_derivative_recovery
