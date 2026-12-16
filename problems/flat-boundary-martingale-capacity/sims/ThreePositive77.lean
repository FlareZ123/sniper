import Std
set_option maxHeartbeats 0
namespace ThreePositive77
def Q (a b c : Rat) := a*b+a*c+b*c-2*a*b*c
def P (a b c : Rat) := 3*a^2*b*c-2*a^2*b-2*a^2*c+a^2-4*a*b*c+2*a*b+2*a*c+b*c
def P0 (a b c : Rat) := a^2*b^2*c^2-2*a^2*b^2*c+a^2*b^2-2*a^2*b*c^2+a^2*b*c+a^2*c^2-2*a*b^2*c^2+a*b^2*c+a*b*c^2+b^2*c^2
def R (a h : Rat) := 1-a+a*h
def Cnum (a b c h : Rat) := P a b c*(b*R c h+c*R b h)+P b a c*(a*R c h+c*R a h)-P c a b*(a*R b h+b*R a h)
def ang (a b c h x y z : Rat) :=
  2*P a b c*b*R c h*(x-2*y)+2*P b a c*a*R c h*(y-2*x)-Cnum a b c h*z +
  2*P a b c*c*R b h*(x-2*z)+2*P c a b*a*R b h*(z-2*x)-Cnum a c b h*y +
  2*P b a c*c*R a h*(y-2*z)+2*P c a b*b*R a h*(z-2*y)-Cnum b c a h*x
theorem high_stress (a b c h x y : Rat) :
  (2*(P0 a b c-a*b*c*Q a b c)+6*(2*a*b*c*Q a b c-P0 a b c)*h-12*a*b*c*Q a b c*h^2) +
    ang a b c h x y (1-x-y) =
  -12*Q a b c*(x*a*R b h*R c h+y*b*R a h*R c h+(1-x-y)*c*R a h*R b h) := by
  unfold ang Cnum P0 P Q R
  grind
theorem low_weights (a b c : Rat) :
    P a b c - Q a b c * (1-a) = a*(1-(1-a)*(1-b)*(1-c)) := by
  unfold P Q
  grind
theorem odds_pair_gap (x y z : Rat) :
    (x*y+x*z+y*z)^2+(x*y+x*z+y*z)*(x*y*z)-(x+y+z)*(x*y*z) =
      x^2*y^2+x^2*z^2+y^2*z^2+x*y*z*(x+y+z+x*y+x*z+y*z) := by grind
theorem weight_order (a b c : Rat) :
  P a b c-P b a c = (a-b)*(a*(1-b)*(1-c)+b*(1-a)*(1-c)+c*(1-a)*(1-b)) := by
  unfold P
  grind
#print axioms high_stress
#print axioms low_weights
#print axioms odds_pair_gap
#print axioms weight_order
end ThreePositive77
