import Std.Tactic
set_option maxHeartbeats 0
namespace C6Complete22

-- The prior high/low posterior test uses T=(1-3p)/(1+p).
-- For odds t<=1/3 and a perfectly correlated pair within a coset,
-- posterior <=t/(2+t)<=1/7<1/5<=T.
theorem coset_positive_constant : (1/3 : Rat)/(2+1/3)=1/7 := by decide +kernel
theorem threshold_constant : (1-3*(1/4:Rat))/(1+1/4)=1/5 := by decide +kernel
theorem posterior_margin : (1/7:Rat)<1/5 := by decide +kernel
theorem odds_posterior (t r : Rat) (h : r*(2+t) <= t) :
  2*r <= t*(1-r) := by grind

-- Bounds for the sparse order-two subgroup.
theorem s0 : 1-2*(1/16:Rat)=7/8 := by decide +kernel
theorem u0 : 1-3*(1/16:Rat)*(15/16)=211/256 := by decide +kernel
theorem q_p_min : (1/16:Rat)*(3/4)=3/64 := by decide +kernel
theorem square_root_bound : (3/64:Rat)*5^2>1 := by decide +kernel
theorem second_score_bound :
  2*2*(2-1) <= (3*2/2 : Rat)^2 ∧
  2*3*(3-1) <= (3*3/2 : Rat)^2 ∧
  2*4*(4-1) <= (3*4/2 : Rat)^2 := by decide +kernel
theorem coefficient_bound : (3/2:Rat)*(3/2)*(64/3)=48 := by decide +kernel
theorem rate_step : (30/29:Rat)*(7/8)^2<1 := by decide +kernel
theorem ratio_decreasing_margin : (12:Rat)/(7/16)<114 := by decide +kernel
theorem sparse_margin :
  20*29*(7/8:Rat)^57+48*(7/8:Rat)^58 < (1-(7/8:Rat)^58)*(211/256:Rat)^4 := by decide +kernel
theorem sparse_compare :
  2 < (2/3:Rat)*2^2 ∧ 3 < (2/3:Rat)*3^2 ∧ 4 < (2/3:Rat)*4^2 := by decide +kernel

-- Counts and fixed-point certificate constants.
theorem interval_count : (512/4:Nat)-(512/16)=96 := by decide +kernel
theorem profile_count : (35*34*33*32:Nat)/24=52360 := by decide +kernel
theorem covered_count : (52313+33+14:Nat)=52360 := by decide +kernel
theorem checked_inequalities : (96:Nat)*(52313*30+32*12+6)=150698880 := by decide +kernel
-- C2 has one nonzero label and one nonzero subgroup shift;
-- C3 has 32 nonempty length-31 profiles and two nonzero subgroup shifts.
end C6Complete22
