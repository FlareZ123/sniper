import Std

namespace ProjectionBins83

theorem triple_bin (a b c d e f : Nat)
    (h : a+b+c=d+e+f) (ha : a/5=d/5) (hb : b/5=e/5) (hc : c/5=f/5) :
    a+b+c ≤ min a d+min b e+min c f+4 := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> omega

theorem ten_bins (a b c : Nat) (h : a+b+c=12) :
    a/5+b/5+c/5 ≤ 2 := by omega

#print axioms triple_bin
#print axioms ten_bins
end ProjectionBins83
