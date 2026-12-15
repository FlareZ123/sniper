import Std
namespace MixedCoreCapacityAgent132

/-- If every middle positive-a factor contains a b, then a tuple with at
least r+3 factors cannot have a trimmed core with at most r internal b's. -/
theorem no_core_from_many_factors
    (rank n firstB middleB lastB lead trail : Nat)
    (hn : rank + 3 ≤ n) (hmiddle : n - 2 ≤ middleB)
    (hlead : lead ≤ firstB) (htrail : trail ≤ lastB) :
    ¬ firstB + middleB + lastB ≤ rank + lead + trail := by
  omega

theorem no_rank_two_core_from_five_factors
    (n firstB middleB lastB lead trail : Nat)
    (hn : 5 ≤ n) (hmiddle : n - 2 ≤ middleB)
    (hlead : lead ≤ firstB) (htrail : trail ≤ lastB) :
    ¬ firstB + middleB + lastB ≤ 2 + lead + trail := by
  exact no_core_from_many_factors 2 n firstB middleB lastB lead trail hn hmiddle hlead htrail

theorem no_rank_three_core_from_six_factors
    (n firstB middleB lastB lead trail : Nat)
    (hn : 6 ≤ n) (hmiddle : n - 2 ≤ middleB)
    (hlead : lead ≤ firstB) (htrail : trail ≤ lastB) :
    ¬ firstB + middleB + lastB ≤ 3 + lead + trail := by
  exact no_core_from_many_factors 3 n firstB middleB lastB lead trail hn hmiddle hlead htrail

#print axioms no_core_from_many_factors
#print axioms no_rank_two_core_from_five_factors
#print axioms no_rank_three_core_from_six_factors
end MixedCoreCapacityAgent132
