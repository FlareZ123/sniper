import Std

theorem row_pure : (16/45+2/45 : Rat)/2+(4/5)/4+(12/5)/4=1 := by grind
theorem row_pair : (16/45+2/45 : Rat)/6=1/15 := by grind
theorem rowpair_angular : (16/45 : Rat)*(1/6)*(2/3)*3+(2/45)*(1/6)*(1/3)*6=2/15 := by grind
theorem row4_angular2 : (16/45 : Rat)*(1/2)*(2/3)*3+(2/45)*(1/2)*(1/3)*6+(4/5)*(1/4)*(1/3)*4=2/3 := by grind
theorem row2_angular4 : (16/45 : Rat)*(1/2)*(2/3)*9+(2/45)*(1/2)*(1/3)*36+(4/5)*(1/4)*(1/3)*16=12/5 := by grind
theorem row2_angularpair : (16/45 : Rat)*(1/2)*(1/3)*9=8/15 := by grind
theorem angular_pure : (16/45 : Rat)*(2/3)*27+(2/45)*(1/3)*216+(4/5)*(1/3)*64+64*(1/3)=48 := by grind
theorem angular_pair : (16/45 : Rat)*(1/3)*27=16/5 := by grind

theorem sphere_pair_bound_identity (u v w : Rat) :
 (u*v+u*w+v*w)^2-3*u*v*w*(u+v+w)=((u*v-u*w)^2+(u*v-v*w)^2+(u*w-v*w)^2)/2 := by grind

theorem sphere_weights (c h : Rat) (_hc : 0<=c) (h1 : c<=1) (hh : -c<=h) (hh' : h<=c) :
 0<=1-c ∧ 0<=(c+h)/2 ∧ 0<=(c-h)/2 ∧ (1-c)+(c+h)/2+(c-h)/2=1 := by grind

#print axioms row_pure
#print axioms row_pair
#print axioms rowpair_angular
#print axioms row4_angular2
#print axioms row2_angular4
#print axioms row2_angularpair
#print axioms angular_pure
#print axioms angular_pair
#print axioms sphere_pair_bound_identity
#print axioms sphere_weights
