import Std

namespace RatioZeroCore74

/-- Cross-multiplied form of the binomial adjacent-ratio estimate used in
Agent 137's half-density ratio-to-zero sharpening. -/
theorem cross_product_ratio_bound (G l a b : Nat)
    (h : a * G ≤ b * l) :
    a * (G - l) ≤ (b - a) * (l + 1) := by
  have h1 : a * (G - l) = a * G - a * l := Nat.mul_sub_left_distrib a G l
  have h2 : a * G - a * l ≤ b * l - a * l := Nat.sub_le_sub_right h (a * l)
  have h3 : b * l - a * l = (b - a) * l := (Nat.sub_mul b a l).symm
  have h4 : (b - a) * l ≤ (b - a) * (l + 1) :=
    Nat.mul_le_mul_left (b - a) (Nat.le_succ l)
  omega

#print axioms cross_product_ratio_bound
end RatioZeroCore74
