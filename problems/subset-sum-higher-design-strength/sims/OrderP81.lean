import Std

-- Scalar identities used in the averaged and order-p layer arguments.
theorem unit_triangle_poly (p s r : Int) :
  (p*s+r)*(p*s+r+1) - (p*s*(s-1)+2*s*(r+1)) =
  p*(p-1)*s*s + 2*(p-1)*(r+1)*s + r*(r+1) := by grind

theorem r_zero_factor (p s : Int) :
  p*(p-1)*s*s+2*(p-1)*s = (p-1)*s*(p*s+2) := by grind

theorem r_pminus2_factor (p s : Int) :
  p*(p-1)*s*s+2*(p-1)*(p-1)*s+(p-2)*(p-1) =
  (p-1)*(s+1)*(p*(s+1)-2) := by grind

theorem r_pminus1_factor (p s : Int) :
  p*(p-1)*s*s+2*(p-1)*p*s+(p-1)*p = p*(p-1)*(s+1)*(s+1) := by grind

theorem residue_carry_sum (p s z A0 A1 A2 : Int)
  (h1 : A0+A1+A2=p-1) (h2 : 2*(A0-A2)=2*z-(p-1)) :
  A0*(s+2)*(s+1)+A1*(s+1)*s+A2*s*(s-1) =
  (p-1)*s*s + 2*s*z+2*A0 := by grind

theorem raw_zero_fiber (p s r delta A0 : Int) :
  (p-1)*s*s+2*s*(r+delta)+2*A0 + s*(s-1)+2*s*(1-delta) =
  p*s*s + s*(2*r+1)+2*A0 := by grind

theorem residue_modp_identity (r s : Int) :
  (-2 : Int)*(r*(r+1)*(-1-s)+(-2-r)*(-1-r)*s) =
  -2*(r+1)*(2*s-r) := by grind

theorem margin_169 : (169 : Nat)^4*26 > 27*20*3628800 := by decide

theorem margin_1331 : (1331 : Nat)^3*26 > 27*14*362880 := by decide

theorem margin_243 : (243 : Nat)^5*26 > 27*9*1024*3628800 := by decide

#print axioms unit_triangle_poly
#print axioms r_zero_factor
#print axioms r_pminus2_factor
#print axioms r_pminus1_factor
#print axioms residue_carry_sum
#print axioms raw_zero_fiber
#print axioms residue_modp_identity
#print axioms margin_169
#print axioms margin_1331
#print axioms margin_243
