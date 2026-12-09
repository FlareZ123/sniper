import Std
namespace GroupedBiasTolerance107

-- b0=(2-r)b1, c-ratio s, s^2=r/(2-r): equal corner weights.
theorem equal_corner (b0 b1 r s : Rat) (h1 : b0=(2-r)*b1)
    (h2 : s*s*b0=r*b1) : b0*(1+s*s)=2*b1 := by grind

-- T=[s^2,-s;-s,1] has row mean mu0=-s*mu1.
theorem row_mean (b0 b1 s : Rat) :
    s*s*b0-s*b1 = -s*(b1-s*b0) := by grind

theorem square_root_loss (r a : Rat) (h : a*a=r*(2-r))
    (ha : 0 <= a) (ha1 : a <= 1) : 1-a <= (1-r)^2 := by
  have hp : 0 <= a*(1-a) := Rat.mul_nonneg ha (by grind)
  grind

def num (p q : Nat) := (2*q+p)*(2*q*q+p*p)
def den (q : Nat) := 4*q*q*q

-- Product (1+delta/2)(1+delta^2/2); equal worst-case biases.
theorem tolerances :
    11*num 1 20 ^ 3 <= 12*den 20 ^ 3 ∧
    19*num 7 50 ^ 3 <= 24*den 50 ^ 3 ∧
    15*num 3 50 ^ 2 <= 16*den 50 ^ 2 ∧
    11*num 3 20 <= 12*den 20 ∧
    11*num 2 25 ^ 2 <= 12*den 25 ^ 2 ∧
    19*num 9 25 <= 24*den 25 ∧
    19*num 1 5 ^ 2 <= 24*den 5 ^ 2 := by decide

#print axioms equal_corner
#print axioms row_mean
#print axioms square_root_loss
#print axioms tolerances
end GroupedBiasTolerance107
