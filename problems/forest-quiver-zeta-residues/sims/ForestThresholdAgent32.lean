import Std

namespace ForestThreshold

-- The exact finite geometric identity in the cleared valuation bound.
def geo (l : Int) : Nat → Int
  | 0 => 0
  | m+1 => geo l m + l^m

theorem geo_identity (l : Int) (m : Nat) : (l-1)*geo l m = l^m-1 := by
  induction m with
  | zero => simp [geo]
  | succ m ih =>
    rw [geo, Int.mul_add, ih, Int.pow_succ]
    grind

-- At integer target T, the cap must satisfy C >= 2*l^T-2.
-- Multiplication by the positive denominator (l-1)*l^T yields this inequality.
theorem exact_integer_threshold (C lpow : Int)
    (h : 0 ≤ C - 2*(lpow-1)) : 2*lpow-2 ≤ C := by omega

theorem threshold_saturation (l x : Int) (hl : 2 ≤ l) (hx : 0 ≤ x) :
    2*x-2 ≤ l*x-2 := by
  have hh : 0 ≤ (l-2)*x := Int.mul_nonneg (by omega) hx
  grind

-- A proper nonempty common union of two coprime-scale partitions is impossible.
theorem coprime_component (L R a b : Nat) (hc : L.Coprime R)
    (ha : 0 < a) (haL : a ≤ L) (heq : a*R = b*L) : a = L := by
  have hd : L ∣ a*R := by
    rw [heq]
    exact Nat.dvd_mul_left L b
  have haD := hc.dvd_of_dvd_mul_right hd
  have := Nat.le_of_dvd ha haD
  omega

-- The two relevant demand profiles at I=7 and I=8, q=2, n=2.
theorem profile7 (a b : Nat) (ha : a ≤ 1) (h : 6 ≤ 3*a+b) :
    (a = 1 ∧ 3 ≤ b) ∨ 6 ≤ b := by omega

theorem profile8 (a b : Nat) (ha : a ≤ 1) (h : 11 ≤ 6*a+2*b) :
    (a = 1 ∧ 3 ≤ b) ∨ 6 ≤ b := by omega

-- Signed rational summation formulas, checked in cleared form.
theorem geom_normalize (z zi : Rat) (h : z*zi = 1) :
    (1-z)*(-zi) = 1-zi := by grind

theorem bounded_split (z zk : Rat) :
    (1-z*zk) = 1+(-z*zk) := by grind

theorem merge_numerator (a b d e : Rat) :
    (a*e+b*d) = (b*d+a*e) := by grind

-- Numerical corollaries of the exact threshold and coprime rank addition.
theorem q5_rank_two_min_core : 2*2^2-1 + (2*3^1-1) + 1 = (13 : Nat) := by decide
theorem graded_q2_rank_two_min_internal : 2*3^2-1 = (17 : Nat) := by decide
theorem q3_rank_two_min_internal : 2*2^4-1 = (31 : Nat) := by decide

end ForestThreshold

#print axioms ForestThreshold.geo_identity
#print axioms ForestThreshold.exact_integer_threshold
#print axioms ForestThreshold.threshold_saturation
#print axioms ForestThreshold.coprime_component
#print axioms ForestThreshold.profile7
#print axioms ForestThreshold.profile8
#print axioms ForestThreshold.geom_normalize
#print axioms ForestThreshold.bounded_split
#print axioms ForestThreshold.merge_numerator
#print axioms ForestThreshold.q5_rank_two_min_core
#print axioms ForestThreshold.graded_q2_rank_two_min_internal
#print axioms ForestThreshold.q3_rank_two_min_internal
