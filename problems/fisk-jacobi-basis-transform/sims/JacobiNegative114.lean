import Std

namespace JacobiNegative114

-- The weighted negative-parameter part of rho^3 (log G)_{xt}.
theorem weighted_floor (A B M t : Rat) (hA : M<=A) (hB : M<=B)
    (ht1 : -1<=t) (ht2 : t<=1) : 2*M<=A*(1+t)+B*(1-t) := by
  have ha := Rat.mul_nonneg (show 0<=A-M by grind) (show 0<=1+t by grind)
  have hb := Rat.mul_nonneg (show 0<=B-M by grind) (show 0<=1-t by grind)
  grind

theorem leading_negative (A B M t z : Rat) (hA : M<=A) (hB : M<=B)
    (ht1 : -1<=t) (ht2 : t<=1) (hz : z<=2) (hm : 4<=M) :
    z-(A*(1+t)+B*(1-t))/2<= -M/2 := by
  have h := weighted_floor A B M t hA hB ht1 ht2
  grind

-- An off-diagonal entry cannot have full log-polynomial degree in both indices.
theorem degree_loss (i j : Nat) (h : i<j) : min i j < j := by omega

theorem leading_dominates (M L C err : Rat) (_hm : 0<M) (_hL : 0<L)
    (h : C<L*M) (herr : err<=C) : 0<L*M-err := by grind

#print axioms weighted_floor
#print axioms leading_negative
#print axioms degree_loss
#print axioms leading_dominates
end JacobiNegative114
