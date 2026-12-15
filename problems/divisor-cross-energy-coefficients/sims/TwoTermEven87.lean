import Std
namespace TwoTermEven87

-- The critical-value formula is strictly above one for n>1 and t>0.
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

-- Its square is strictly increasing with t: cross multiplication exposes
-- (t2^2-t1^2)*(1-1/n^2) > 0.
theorem critical_ratio_cross (n t1 t2 : Rat) (hn : 1 < n)
    (ht1 : 0 < t1) (ht : t1 < t2) :
    (1+t1*t1)*(1+t2*t2/(n*n)) < (1+t2*t2)*(1+t1*t1/(n*n)) := by
  have hn0 : 0 < n := by grind
  have hnn : 0 < n*n := Rat.mul_pos hn0 hn0
  have hmul : n < n*n := by simpa using Rat.mul_lt_mul_of_pos_left hn hn0
  have hnn1 : 1 < n*n := by grind
  have ht2 : 0 < t2 := by grind
  have hsquare : t1*t1 < t2*t2 := by
    have h1 : t1*t1 < t1*t2 := Rat.mul_lt_mul_of_pos_left ht ht1
    have h2 : t1*t2 < t2*t2 := by
      simpa [Rat.mul_comm] using Rat.mul_lt_mul_of_pos_left ht ht2
    exact Trans.trans h1 h2
  have hfrac : 1/(n*n) < 1 := (Rat.div_lt_iff hnn).2 (by simpa using hnn1)
  have hcoeff : 0 < 1 - 1/(n*n) := by grind
  have hprod : 0 < (t2*t2-t1*t1)*(1-1/(n*n)) := by
    apply Rat.mul_pos
    · grind
    · exact hcoeff
  have heq : (1+t2*t2)*(1+t1*t1/(n*n)) - (1+t1*t1)*(1+t2*t2/(n*n)) =
      (t2*t2-t1*t1)*(1-1/(n*n)) := by grind
  grind

-- The two boundary-slice inequalities average to the four-corner cap.
theorem four_corner_cap (alpha beta gamma : Rat)
    (h1 : gamma <= 3*(1+alpha)-beta)
    (h2 : gamma <= beta+3*(1-alpha)) : gamma <= 3 := by
  grind

#print axioms four_corner_cap
#print axioms critical_ratio_gt_one
#print axioms critical_ratio_cross
end TwoTermEven87
