import Std
namespace ConeJoin117
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem cross_denominator (a b : Nat) :
  11 * ((a+4)*(b+5)) + 20 <= 20*((a+3)*(b+4)) := by
  grind

theorem cross_product (a b : Nat) : 20 <= (a+4)*(b+5) := by
  grind

theorem large_cut_constants : (20:Rat)*(11/20)^4>5/4 := by decide +kernel

theorem smallest_cut_constants : ((7:Rat)/6)*(3/2)^3>5/4 := by decide +kernel

theorem upperU (t : Rat) (h0 : 0<=t) (h1 : t<=1/4) :
    t*(1-2*t)+(1/3-t)^2<=5/36 := by
  have h : 0 <= (t-1/6)^2 := by
    rcases (Rat.le_total : 0 <= t-1/6 ∨ t-1/6 <= 0) with hp | hn
    · exact Rat.pow_nonneg hp
    · have hneg : 0 <= -(t-1/6) := by grind
      have hs : 0 <= (-(t-1/6))^2 := Rat.pow_nonneg hneg
      have heq : (-(t-1/6))^2 = (t-1/6)^2 := by grind
      rwa [heq] at hs
  have heq : t*(1-2*t)+(1/3-t)^2 + (t-1/6)^2 = 5/36 := by grind
  grind

#print axioms cross_denominator
#print axioms cross_product
#print axioms large_cut_constants
#print axioms smallest_cut_constants
#print axioms upperU
end ConeJoin117
