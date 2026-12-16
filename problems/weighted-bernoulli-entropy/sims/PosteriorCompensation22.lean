import Std.Tactic
set_option maxHeartbeats 0
namespace PosteriorCompensation22
theorem high_high_square (p q d : Rat) :
  4*p^2 - (4*p*q*d-q^2*d^2) = (q*d-2*p)^2 := by grind
theorem high_low_square (p q d b : Rat) :
  4*p^2*b^2 - (4*p*b*q*d-q^2*d^2) = (q*d-2*p*b)^2 := by grind
theorem threshold (p q : Rat) (h : p+q=1) :
  (1-3*p)+(1+p)=2*q := by grind
theorem threshold_gap (p : Rat) :
  (1+p)-(1-3*p)=4*p := by grind
theorem endpoint_constant : 4*(1/9:Rat) < (13/17-1/16)^2 := by decide +kernel
theorem conditional_count : (15:Rat)+8/(15/16) < 24 := by decide +kernel
theorem high_count : (32:Rat)*(13/17)>24 := by decide +kernel
theorem diag_margin : ((13/17:Rat)*16-1)^2 > 126 := by decide +kernel
theorem total_cost : (4/17:Rat)*32+720/13+37 < 100 := by decide +kernel
theorem cost_identity (h : Rat) :
    2*(h-1)+2*(15/13)*(24-(13/17)*h)+2*(13/16)*24 =
      (4/17)*h+720/13+37 := by grind
theorem e_constant : (3/4:Rat)+1/16=13/16 := by decide +kernel
theorem threshold_exact : (1-3*(1/16:Rat))/(1+1/16)=13/17 := by decide +kernel
theorem ratio_exact : (1-1/16:Rat)/(1-3*(1/16:Rat))=15/13 := by decide +kernel
end PosteriorCompensation22
