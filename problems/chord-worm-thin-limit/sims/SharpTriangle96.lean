import Std

namespace SharpTriangle96

theorem square_bound (s x l : Rat) :
    4*l*(l*x^2-s*x)+s^2=(2*l*x-s)^2 := by grind

theorem numerator_state (a b x y d e u v h z n t : Rat)
    (hz : z=4*a*(1-b)-1) (hh : h=a-b)
    (hn : n=(1-2*b)*x+(2*a-1)*y) (ht : t=(1-2*b)*d+(2*a-1)*e) :
    144*h*z*(2/3:Rat)-9*z^2-144*n^2-32*z*t-8*(u*x+v*y) =
      96*(a-b)*(4*a*(1-b)-1)-9*(4*a*(1-b)-1)^2
      -144*((1-2*b)*x+(2*a-1)*y)^2
      -32*(4*a*(1-b)-1)*((1-2*b)*d+(2*a-1)*e)-8*(u*x+v*y) := by
  subst_vars
  grind

theorem active_gap (p r : Rat) :
    (2/3:Rat)*(2-p-r) - (1/4+(p+r)*(1-p-r))
      - (8/9)*(1-p)*(1-r) =
    (7/9)*(p+r-1/2)^2 + (2/9)*(p-r)^2 := by grind

theorem local_barycenters (a b p r z : Rat) (hd : z=4*a*(1-b)-1)
    (hp : z*p=z-2+4*b) (hr : z*r=1-4*a*b) :
    z*(2*a*(1-p)-(1+r))=0 ∧ z*(2*(1-b)*(1-r)-(1+p))=0 := by
  constructor <;> grind

theorem balanced_second_moment (s : Rat) :
    s*(1-s)^2+(1-s)*s^2=s*(1-s) := by grind

theorem bernstein_mid (u m v : Rat) :
    (u+2*(2*m-(u+v)/2)+v)/4=m := by grind

theorem sharp_dimensions :
    (3/2:Rat)*(2/3)/2=1/2 ∧
    (2/3:Rat)/(3/2)=4/9 ∧
    (2:Rat)*(4/9)=8/9 := by decide +kernel

#print axioms square_bound
#print axioms numerator_state
#print axioms active_gap
#print axioms local_barycenters
#print axioms balanced_second_moment
#print axioms bernstein_mid
#print axioms sharp_dimensions

end SharpTriangle96
