import EvenRepeated36

namespace TwoOddRepeated36
open EvenRepeated36

-- A common top block contains all products of the two primitive strata.
theorem common_top (P Q a b : Int) (hP : 9 ≤ P) (hQ : 25 ≤ Q)
    (ha : 2*P ≤ 3*a) (hb : 4*Q ≤ 5*b) : twiceTarget P Q ≤ a*b := by
  have h1 := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ b-3 by omega)
  have he : a*b = (a-2)*(b-3)+3*a+2*b-6 := by grind
  have h2 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ b-3 by omega) (show 0 ≤ a-2 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ a-2 by omega) (show 0 ≤ b-3 by omega)
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

-- If the top appearances are different blocks, each has the full
-- nontrivial conductor of the other axis, of cost at least 4 or 2.
theorem separate_tops (P Q a b u v : Int) (hP : 9 ≤ P) (hQ : 25 ≤ Q)
    (ha : 2*P ≤ 3*a) (hb : 4*Q ≤ 5*b) (hu : 4 ≤ u) (hv : 2 ≤ v) :
    twiceTarget P Q ≤ a*u+b*v := by
  have h1 := Int.mul_le_mul_of_nonneg_left hu (show 0 ≤ a by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hv (show 0 ≤ b by omega)
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

-- The difficult prime-three cofactor, with the mixed top of that
-- cofactor at the largest mixed conductor of the other axis.
theorem same_level_excess (H phi t : Int) (hH : 5 ≤ H) (hp : 4*H ≤ 5*phi)
    (ht : 6 ≤ t) : 2*(H-1) ≤ (phi-1)*t := by
  have h := Int.mul_le_mul_of_nonneg_left ht (show 0 ≤ phi-1 by omega)
  omega

-- When the cofactor's top block occurs strictly below the largest mixed
-- conductor, separate low-pair excesses may be added. If E is large,
-- even the first block alone suffices via the opposite CRT split.
theorem large_axis (E F H L : Int) (hE : 5*H ≤ E) (hL : 0 ≤ L)
    (hH : 5*L ≤ H) (hEF : 2*F ≤ E) :
    twiceTarget E F ≤ 2*(E-H)+F+1+2*(H-L-1) := by
  exact Int.le_trans (Int.min_le_right _ _) (by omega)

theorem smaller_axis (E F H L t v : Int) (hE : 5*H ≤ E) (hL : 0 ≤ L)
    (hH : 5*L ≤ H) (hEF : E < 2*F) (ht : 2*F ≤ 3*t) (hv : 3 ≤ v) :
    twiceTarget E F ≤ 2*(E-H)+F+1+2*(H-L-1)+v*t := by
  have h := Int.mul_le_mul_of_nonneg_right hv (show 0 ≤ t by omega)
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

-- Pure counting: two disjoint blocks using the same baseline group
-- require at least their sum less one, not their sum less two.
theorem overlap_excess (c d m : Int) (hm : 0 ≤ m) (hm' : m ≤ 1) :
    (c-1)+(d-1) ≤ c+d-m := by omega

#print axioms common_top
#print axioms separate_tops
#print axioms same_level_excess
#print axioms large_axis
#print axioms smaller_axis
#print axioms overlap_excess
end TwoOddRepeated36
