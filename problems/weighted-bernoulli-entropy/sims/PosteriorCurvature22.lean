import Std.Tactic
set_option maxHeartbeats 0
namespace PosteriorCurvature22
theorem covariance_table (a b d : Rat) :
  ((1-a)*(1-b)+d)+(a*(1-b)-d) = 1-b ∧
  ((1-a)*b-d)+(a*b+d) = b ∧
  ((1-a)*(1-b)+d)+((1-a)*b-d)=1-a ∧
  (a*(1-b)-d)+(a*b+d)=a := by constructor <;> (try constructor) <;> grind
theorem positive_bregman_rational (u v : Rat) :
  u*(2*(u-v))-(u-v)*(u+v)=(u-v)^2 := by grind
theorem posterior_condition (p q r : Rat) (hs : r*(q+2*p) <= q) :
  2*p*r <= q*(1-r) := by grind
theorem posterior_ratio (p q a b : Rat) (h : p+q=1) :
    q*(q*a+p*b)-(1+p)*p*b = q^2*a-2*p^2*b := by grind
theorem quarter_order6 : (1/3:Rat)+5/19 <= 3/5 := by decide +kernel
theorem quarter_order3 : (1/3:Rat)+2/8 <= 3/5 := by decide +kernel
theorem quarter_order2 : (1/3:Rat)+1/4 <= 3/5 := by decide +kernel
theorem eighth_order6 : (1/7:Rat)+5/8 <= 7/9 := by decide +kernel
theorem eighth_order3 : (1/7:Rat)+2/4 <= 7/9 := by decide +kernel
theorem eighth_order2 : (1/7:Rat)+1/2 <= 7/9 := by decide +kernel
theorem sixteenth_order6 : (1/15:Rat)+5/7 <= 15/17 := by decide +kernel
theorem sixteenth_order3 : (1/15:Rat)+2/3 <= 15/17 := by decide +kernel
theorem sixteenth_order2 : (1/15:Rat)+1/2 <= 15/17 := by decide +kernel
end PosteriorCurvature22
