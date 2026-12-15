import Std
namespace TwoTermEven87

-- The critical-value formula reduces strict positivity to this exact
-- rational inequality: (1+t^2)/(1+t^2/n^2) > 1 for n>1, t>0.
theorem critical_ratio_gt_one (n t : Rat) (hn : 1 < n) (ht : 0 < t) :
    1 + t*t/(n*n) < 1 + t*t := by
  have hnn : 0 < n*n := by positivity
  have hnn1 : 1 < n*n := by nlinarith
  have htt : 0 < t*t := by positivity
  have hdiv : t*t/(n*n) < t*t := by
    rw [div_lt_iff₀ hnn]
    nlinarith
  linarith

#print axioms critical_ratio_gt_one
end TwoTermEven87
