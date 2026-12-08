import Std

def f (a k : Int) := k * (a*k-1) * (1+(a-1)*(k-1))
def r6 (a : Int) := 1+a+a^2+a^3+a^4+a^5
def r7 (a : Int) := r6 a+a^6

theorem lower_positive (a : Int) : f a (a+1) - r6 a = -2*(a+1)*(a^2-a+1) := by
  simp [f,r6]
  grind

theorem upper_positive (a : Int) : f a (a+2) - r6 a = (a-1)*(3*a^3+5*a^2+2*a+1) := by
  simp [f,r6]
  grind

theorem lower_negative (a : Int) : f a a - r6 a = -(a+1)*(3*a^3-3*a^2+2*a+1) := by
  simp [f,r6]
  grind

theorem k_three (a : Int) : 27*r7 a = (3*a^2-3*a+1)*(9*a^4+18*a^3+24*a^2+27*a+28)+(84*a-1) := by
  simp [r7,r6]
  grind

theorem k_minus_two (a : Int) : 32*r6 a = (2*a+1)*(16*a^4+8*a^3+12*a^2+10*a+11)+21 := by
  simp [r6]
  grind

#print axioms lower_positive
#print axioms upper_positive
#print axioms lower_negative
#print axioms k_three
#print axioms k_minus_two
