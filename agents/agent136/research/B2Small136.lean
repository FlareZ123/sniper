import Lean

def z0 : Rat := 56/57
def e0 : Rat := ((57/56)^2-1)/2

theorem d1_left : (108:Rat)/125*(1/6-10/(3*256))>1/30 := by grind
theorem d1_right : -(1:Rat)/6+(24/25)*(1/2-1/150-10/(3*256))>1/30 := by grind
theorem d2_low : (1:Rat)/3>1/30 := by grind
theorem d2_ge_two_high : (19:Rat)/30-1/3-17/128>1/30 := by grind
theorem d2_zero : (4:Rat)/3-9/8-17/128>1/30 := by grind
theorem d2_ge_five : (3:Rat)/4+9/10-4/3-17/128>1/30 := by grind
theorem d2_small_hi : (2*z0+1/2)/6+z0-4/3-e0>1/30 := by unfold z0 e0; grind
theorem d2_small_lo : 2*z0/6-1/4+(11*z0-10)/3-e0>1/30 := by unfold z0 e0; grind

theorem critical_center_num (q : Rat) : 3*q^2-(q+1)*(q-1)=2*q^2+1 := by grind
theorem critical_mean_slope (k q : Rat) (h : q=k+1) :
    k*k+k-2=k*q-2 := by grind
theorem critical_low_slope_num (q : Rat) (hq : 128 ≤ q) :
    3*q*(q-1)-6-2*(q+2)*(q-1)>0 := by
  have hp := Rat.mul_nonneg (show 0 ≤ q-128 by grind) (show 0 ≤ q-128 by grind)
  grind

#print axioms d1_left
#print axioms d1_right
#print axioms d2_low
#print axioms d2_ge_two_high
#print axioms d2_zero
#print axioms d2_ge_five
#print axioms d2_small_hi
#print axioms d2_small_lo
#print axioms critical_center_num
#print axioms critical_mean_slope
#print axioms critical_low_slope_num
