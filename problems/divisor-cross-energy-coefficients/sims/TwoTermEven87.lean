import Std
namespace TwoTermEven87

-- The critical-value formula reduces strict positivity to this exact
-- rational inequality: (1+t^2)/(1+t^2/n^2) > 1 for n>1, t>0.
theorem critical_ratio_gt_one (n t : Rat) (hn : 1 < n) (ht : 0 < t) :
    1 + t*t/(n*n) < 1 + t*t := by
  have hn0 : 0 < n := by grind
  have hnn : 0 < n*n := Rat.mul_pos hn0 hn0
  have htt : 0 < t*t := Rat.mul_pos ht ht
  have hnn1 : 1 < n*n := by
    have hmul : n < n*n := by
      simpa using Rat.mul_lt_mul_of_pos_left hn hn0
    grind
  have hdiv : t*t/(n*n) < t*t := by
    apply (Rat.div_lt_iff hnn).2
    simpa using Rat.mul_lt_mul_of_pos_left hnn1 htt
  grind

#print axioms critical_ratio_gt_one
end TwoTermEven87
