import Std

/- The planar rational curve x=1/Q, y=Y/(70 Q). Its derivative
Wronskian is 1. This file checks the symbolic numerator identity;
the determinant common-factor rule and derivative reduction are proved in the manuscript. -/
def Q (t : Rat) : Rat := t^2-1
def Y (t : Rat) : Rat := -t^7+7*t^5-35*t^3-35*t
def Yd (t : Rat) : Rat := -7*t^6+35*t^4-105*t^2-35
def Ydd (t : Rat) : Rat := -42*t^5+140*t^3-210*t

theorem numerator (t : Rat) : 2*Yd t-2*t*Ydd t=70*(Q t)^3 := by
  unfold Yd Ydd Q
  grind

theorem constant_after_scaling (t : Rat) (h : Q t ≠ 0) :
  (2*Yd t-2*t*Ydd t)/(70*(Q t)^3)=1 := by
  rw [numerator]
  grind

theorem actual_poles : Q 1=0 ∧ Q (-1)=0 ∧ Y 1 = -64 ∧ Y (-1)=64 := by
  unfold Q Y
  grind

#print axioms numerator
#print axioms constant_after_scaling
#print axioms actual_poles
