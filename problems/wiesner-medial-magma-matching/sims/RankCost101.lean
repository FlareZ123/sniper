import Std

namespace RankCost101

-- Homogeneous polynomial identity underlying f(x)=sqrt(2)*(1-sqrt(x))_+.
-- Here a,b represent square-root ranks in units of t.
theorem square_root_kernel_identity (t a b : Int) :
  2 * ((t-a)*(t-b)) - (t*t-a*a-b*b) = (t-a-b)*(t-a-b) := by
  simp only [Int.sub_mul, Int.mul_sub]
  rw [Int.mul_comm a t, Int.mul_comm b t, Int.mul_comm b a]
  omega

-- The nonnegative slack gives the pointwise rank inequality.
theorem square_root_kernel_majorant (t a b : Int) :
  t*t-a*a-b*b <= 2 * ((t-a)*(t-b)) := by
  have h := square_root_kernel_identity t a b
  have hs : 0 <= (t-a-b)*(t-a-b) := by by_cases h : 0 <= t-a-b; exact Int.mul_nonneg h h; exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  omega

-- The rational auxiliary coefficient squared is 2/27 rather than 16/243.
theorem coefficient_improvement : 16 * 27 < 2 * 243 := by decide

-- (5/2 - 5/3)^2 * (8/75) = 2/27.
theorem nonuniform_cutoff : 25 * 8 * 27 = 2 * 36 * 75 := by decide

-- (5/2 - 2)^2 * (8/27) = 2/27.
theorem uniform_cutoff : 8 * 27 = 2 * 4 * 27 := by decide

-- The strip bound 4*e/3 + 4*e^2 + 2*e^4 at e=1/12.
theorem strip_constant : 1441 = 1152 + 288 + 1 := by decide

-- e^2 (1 - 9Q/2) = 863 / 331776.
theorem positive_slack_coefficient :
    331776 * (2 * 10368 - 9 * 1441) = 863 * 144 * 2 * 10368 := by decide

-- Multiplying the additive coefficient by 3/2 yields the relative gain.
theorem strict_gain :
    3 * 221184 = 2 * 331776 ∧ 221184 < 222047 := by decide

#print axioms square_root_kernel_identity
#print axioms square_root_kernel_majorant
#print axioms coefficient_improvement
#print axioms nonuniform_cutoff
#print axioms uniform_cutoff
#print axioms strip_constant
#print axioms positive_slack_coefficient
#print axioms strict_gain
end RankCost101
