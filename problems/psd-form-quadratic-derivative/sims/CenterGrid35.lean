import Std

def c (a : Rat) : Rat := (a+2)/3

theorem central_fourth_increment (a : Rat) :
  3*(c a-1)=a-1 := by
  unfold c
  grind

theorem central_sixth_increment (a : Rat) :
  (3/5 : Rat)*((c a)^2-1)+(a-1)*(10-a)/15=a-1 := by
  unfold c
  grind

theorem central_residual_nonnegative (a : Rat) (h1 : 1<=a) (h10 : a<=10) :
  0<=(a-1)*(10-a)/15 := by
  have h : 0<=(a-1)*(10-a) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem centered_reserve_pure (r : Rat) :
  (240-18*r)/3 + 32*r/2 + (240-18*r)*2/3 + 2*r = 240 := by grind

theorem centered_reserve_ordered (r : Rat) :
  (240-18*r) + 32*r*3 + (240-18*r)*6 + 2*r*15 = 1680 := by grind

theorem centered_reserve_triple (r : Rat) :
  32*r*(9/2) + (240-18*r)*18 + 2*r*90 = 4320 := by grind

theorem centered_reserve_nonnegative (r : Rat) (hr : 0<=r) (hmax : r<=40/3) :
  0<=240-18*r ∧ 0<=32*r := by grind

theorem centered_cost : (16*16/(16+40/3) : Rat) = 96/11 := by grind

#print axioms central_fourth_increment
#print axioms central_sixth_increment
#print axioms central_residual_nonnegative
#print axioms centered_reserve_pure
#print axioms centered_reserve_ordered
#print axioms centered_reserve_triple
#print axioms centered_reserve_nonnegative
#print axioms centered_cost
