import Std

def k3 (c a s e2 e3 : Rat) : Rat := c*(s^4-4*s^2*e2)+a*s*e3

theorem triple_sparse_path (c a t : Rat) :
  k3 c a (2+t) (1+2*t) t = (-16*c+2*a)*t+(-12*c+a)*t^2+c*t^4 := by
  unfold k3
  grind

theorem triple_value (c a : Rat) : k3 c a 3 3 1 = -27*c+3*a := by
  unfold k3
  grind

theorem triple_rigidity (c a : Rat) (hc : 0<=c) (hd : -16*c+2*a=0)
    (h : 0<=k3 c a 3 3 1) : c=0 := by
  rw [triple_value] at h
  grind

theorem zero_pair_coefficients (a b : Rat) (ha : 0<=a) (hb : 0<=b) (hz : a+b=0) : a=0 ∧ b=0 := by
  grind

theorem pair_binomial_coefficient (a b : Rat) :
  (a+b)^6+(a-b)^6=2*a^6+30*a^4*b^2+30*a^2*b^4+2*b^6 := by
  grind

#print axioms triple_sparse_path
#print axioms triple_value
#print axioms triple_rigidity
#print axioms zero_pair_coefficients
#print axioms pair_binomial_coefficient
