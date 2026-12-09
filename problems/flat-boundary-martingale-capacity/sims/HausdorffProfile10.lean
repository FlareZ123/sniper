import Std
set_option maxHeartbeats 1500000

theorem cap_energy_identity (t : Rat) :
    (1-t)^4 + 4*t*(1-t)^2 = (1-t*t)^2 := by grind

theorem two_slope_join (a b s : Rat)
    (ha : a*a=2) (hb : (b-a)*(b-a)=2*a*s) :
    (a-s)*a = b*a + 1-b*b/2 := by grind

theorem two_slope_tail (b r : Rat) :
    1+r*r/2-(b*r+1-b*b/2)=(r-b)*(r-b)/2 := by grind

theorem first_branch_linear (a r s : Rat) (ha : a*a=2) :
    let v := 1-a*r+r*r/2
    let dv := r-a
    (v+s*r)^2+(a-s)*r*(dv+s)^2
    = v^2+a*r*dv^2+2*s*a*r*dv
        +s*s*(r*r+a*r-2*r*dv)-s*s*s*r := by
  dsimp
  grind

theorem cap_integral_numerator (d : Rat) :
    (d+2)*(d+4)-2*d*(d+4)+d*(d+2)=8 := by grind

theorem lower_lip_integral_numerator (d : Rat) :
    (d+1)*(d+2)-2*d*(d+2)+d*(d+1)=2 := by grind

theorem first_variation_numerator (d : Rat) :
    (d+1)-(d+2)=-1 := by grind

theorem normalization_order (d : Rat) (hd : 0<d) :
    2+d > 2+d/2 := by grind

theorem far_contact_weight (r H v : Rat) (hH : -1<=H) (hv : v<=1) :
    r*r/2-2 <= H+r*r/2-v := by grind

#print axioms cap_energy_identity
#print axioms two_slope_join
#print axioms two_slope_tail
#print axioms first_branch_linear
#print axioms cap_integral_numerator
#print axioms lower_lip_integral_numerator
#print axioms first_variation_numerator
#print axioms normalization_order
#print axioms far_contact_weight
