import Std.Tactic
set_option maxHeartbeats 0
namespace PosteriorTypes22
-- High posterior probability envelope and charge constants.
theorem threshold : (13/17:Rat)>3/4 := by decide +kernel
theorem mgf_base : (2:Rat)^4*(1/16)^3=(1/4:Rat)^4 := by decide +kernel
theorem mgf_prefactor : 4*(1/4:Rat)=1 := by decide +kernel
theorem high_sqrt_step (m : Nat) (hm : 1 <= m) : m+1<=2*m := by omega
theorem high_fourth_step : (4/3:Rat)^2<2 := by decide +kernel
theorem high_high_cost : (2:Rat)*4=8 := by decide +kernel
theorem epsilon_log_constant : 2*2/(8/3:Rat)+1/15<2 := by decide +kernel
theorem covariance_coefficient : 2+(2:Rat)/16<3 := by decide +kernel
theorem regular_charge : (3:Rat)*8*2*2=96 := by decide +kernel
theorem simple_charge : (6:Rat)^2*2<9^2 := by decide +kernel
theorem atypical_charge : (3:Rat)^4*4*2<6^4 := by decide +kernel
theorem cutoff_small : (9:Rat)*16=144 := by decide +kernel
theorem cutoff_large : (18:Rat)*16/2=144 := by decide +kernel
theorem log_lower : 4*(2/3:Rat)=8/3 := by decide +kernel
theorem total_pair : (36:Rat)+144=180 := by decide +kernel
theorem final_cost : (2:Rat)*180+1=361 := by decide +kernel
theorem endpoint_gate : (15/16:Rat)-361/500>1/5 := by decide +kernel
-- Repeated multiplicities bound, independent of total length.
theorem multiplicity_step : (17/16:Rat)^4<2 := by decide +kernel
theorem multiplicity_base : (16:Nat)^4=2^16 := by decide +kernel
theorem refined_simple : (3*16:Rat)^2*2<68^2 := by decide +kernel
theorem refined_regular : (18:Rat)*(8/3)=48 := by decide +kernel
theorem refined_pair : (86:Rat)*4+48*2=440 := by decide +kernel
theorem refined_cost : (2*440:Rat)/4+32/256<221 := by decide +kernel
theorem repeated_gate : (221:Rat)/1024< (15/16)/2 := by decide +kernel
end PosteriorTypes22
