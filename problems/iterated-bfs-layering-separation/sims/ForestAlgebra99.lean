import Std

namespace ForestAlgebra99

theorem diagonal_identity (p q a b : Rat) :
    q*(1+p*a)*(1+p*b)-p*(1+q*a)*(1+q*b)=(q-p)*(1-p*q*a*b) := by
  grind

theorem diagonal_gap (p q a b : Rat) (h1 : p < q) (h2 : p*q*a*b < 1) :
    p*(1+q*a)*(1+q*b) < q*(1+p*a)*(1+p*b) := by
  apply (Rat.lt_iff_sub_pos _ _).mpr
  rw [diagonal_identity]
  exact Rat.mul_pos ((Rat.lt_iff_sub_pos p q).mp h1) ((Rat.lt_iff_sub_pos _ _).mp h2)

theorem monotone_identity (p q x y : Rat) :
    (1+p*x)*(1+q*y)-(1+p*y)*(1+q*x)=(q-p)*(y-x) := by
  grind

theorem monotone_ratio_cross (p q x y : Rat) (h1 : p < q) (h2 : x < y) :
    (1+p*y)*(1+q*x) < (1+p*x)*(1+q*y) := by
  apply (Rat.lt_iff_sub_pos _ _).mpr
  rw [monotone_identity]
  exact Rat.mul_pos ((Rat.lt_iff_sub_pos p q).mp h1) ((Rat.lt_iff_sub_pos _ _).mp h2)

#print axioms diagonal_gap
#print axioms monotone_ratio_cross
end ForestAlgebra99
