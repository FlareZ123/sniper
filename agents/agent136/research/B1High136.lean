import Lean

def rMax : Rat := 257/128
def rNear : Rat := 69/64

theorem one_low_margin : (1:Rat)/6-1/256>1/120 := by grind
theorem one_primitive_margin : (1:Rat)/6-1/1024-1/256>1/120 := by grind
theorem one_cap_margin : (256:Rat)/6-10/3>1/120 := by grind
theorem one_joint_margin : -(1:Rat)/6+1/(2*rMax)-(4+4/3+3/2)/256-4/(6*128^2)>1/120 := by unfold rMax; grind
theorem one_high_left : 256*(1-1/(9/8:Rat))/6-9/16-9/(8*256)>1/120 := by grind
theorem one_high_right : 256*(1-1/(8*rMax))/6-4*rMax-8*rMax/256>1/120 := by unfold rMax; grind
theorem one_high_s : (46:Rat)/54+1/6-9/16-9/(8*256)>1/120 := by grind
theorem one_high_near : (7:Rat)/96-9/(8*256)-1/384>1/120 := by grind
theorem one_middle_far : (19:Rat)/10*20/(6*rMax^2)-1/6-rMax/2-rMax/256>1/120 := by unfold rMax; grind
theorem one_middle_cap : 256*(4/3-rMax/2-(rMax-1)^2/6)-10/3>1/120 := by unfold rMax; grind
theorem one_middle_near : (3:Rat)/2-4*rNear/3-rNear/256>1/120 := by unfold rNear; grind
theorem one_middle_k1 : 2*((19:Rat)/10/(6*rNear^2)-3/(2*256))-rNear/256>1/120 := by unfold rNear; grind

theorem middle_polynomial (a b : Rat) :
    (1-3*(1+a)+3*(1+b))*(1+a)*(1+b)+4*(1+a)*a-(1+b)^3 =
      2*a+b+a^2+a*b-b^3-3*a*b*(a-b) := by grind

theorem cross_product_bound (a b : Rat) : 4*b*(a-b) ≤ a^2 := by
  by_cases h : 0 ≤ a-2*b
  · have hs := Rat.mul_nonneg h h
    grind
  · have hs := Rat.mul_nonneg (show 0 ≤ 2*b-a by grind) (show 0 ≤ 2*b-a by grind)
    grind

theorem weighted_square_identity (r : Rat) :
    (3*r^2+(r-2)^2)/4=r^2-r+1 := by grind

#print axioms one_low_margin
#print axioms one_primitive_margin
#print axioms one_cap_margin
#print axioms one_joint_margin
#print axioms one_high_left
#print axioms one_high_right
#print axioms one_high_s
#print axioms one_high_near
#print axioms one_middle_far
#print axioms one_middle_cap
#print axioms one_middle_near
#print axioms one_middle_k1
#print axioms middle_polynomial
#print axioms cross_product_bound
#print axioms weighted_square_identity
