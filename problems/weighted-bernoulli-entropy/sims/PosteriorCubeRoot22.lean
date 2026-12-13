import Std.Tactic
set_option maxHeartbeats 0
namespace PosteriorCubeRoot22

-- Constants for the pointwise high-posterior charge and diagonal reserve.
theorem high_diagonal : (13/17-1/16:Rat)^2 > 4/9 := by decide +kernel
theorem square_root_reserve : (11/12:Rat)*(13/17-1/16)^2>4/9 := by decide +kernel
theorem high_count_cost : (2:Rat)/(13/17)<3 := by decide +kernel
theorem high_low_cost : 2*(15/13:Rat)<3 := by decide +kernel
theorem eps_cost : 2/(8/3:Rat)+1/16<1 := by decide +kernel
theorem ordinary_charge : (3+3+2:Rat)*16=128 := by decide +kernel
theorem cube_gate : (128:Rat)/576=2/9 := by decide +kernel
theorem inverse_log_bound : (4:Rat)/(7/8)<5 := by decide +kernel
theorem inverse_q_bound : (16/15:Rat)^2<2 := by decide +kernel
-- Coarse polynomial prefactors for the exponentially small errors.
theorem first_prefactor : (6+18*16+18:Rat)<330 := by decide +kernel
theorem first_error : (330:Rat)*3=990 := by decide +kernel
theorem second_error : (2:Rat)*9*9*17=2754 := by decide +kernel
theorem final_error : 990*(3/8:Rat)^9+2754*(3/8:Rat)^11<1 := by decide +kernel
theorem final_error_stronger : 990*(3/8:Rat)^9+2754*(3/8:Rat)^11<1/4 := by decide +kernel
-- x>1 follows from the failure of the square-root gate.
theorem x_min : (1/9:Rat)/(1/16)>1 := by decide +kernel
end PosteriorCubeRoot22
