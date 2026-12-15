import Std

set_option warningAsError true
set_option maxHeartbeats 1000000

namespace FrozenRowHinge119

def pos (x : Int) : Int := max x 0

theorem pos_sub_le (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) : pos (b-a) ≤ b := by
  unfold pos
  omega

theorem pos_sub_eq (a b : Int) (h : a ≤ b) : pos (b-a) = b-a := by
  unfold pos
  omega

-- The frozen coordinate of v-u is s-t <= 0. The remaining four
-- entries have nonnegative source entries and positive mass <= t.
theorem four_diff_bound (a b c d A B C D : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hD : 0 ≤ D)
    (hst : a+b+c+d ≤ A+B+C+D) :
    pos (a+b+c+d-(A+B+C+D)) + pos (A-a) + pos (B-b) +
      pos (C-c) + pos (D-d) ≤ A+B+C+D := by
  have h1 := pos_sub_le a A ha hA
  have h2 := pos_sub_le b B hb hB
  have h3 := pos_sub_le c C hc hC
  have h4 := pos_sub_le d D hd hD
  have hz : pos (a+b+c+d-(A+B+C+D)) = 0 := by
    unfold pos
    omega
  omega

theorem strict_comparable_diff (a b c d A B C D : Int)
    (ha : a ≤ A) (hb : b ≤ B) (hc : c ≤ C) (hd : d ≤ D)
    (hs : 0 < a+b+c+d) :
    pos (A-a) + pos (B-b) + pos (C-c) + pos (D-d) < A+B+C+D := by
  rw [pos_sub_eq a A ha, pos_sub_eq b B hb, pos_sub_eq c C hc, pos_sub_eq d D hd]
  omega

-- On the fixed-row simplex face the transfer target dominates x-e_j.
theorem transfer_monotone (x c : Int) (h : c ≤ x) : c ≤ x+1 := by omega

-- At an exit, all eligible integral thresholds are >= x_j.
theorem exit_threshold (x m : Int) (h : ¬ m ≤ x-1) : x ≤ m := by omega

-- A nonzero slope through zero is strictly positive on one side.
theorem hinge_endpoint (l t r p : Int) (hlt : l < t) (htr : t < r) (hp : p ≠ 0) :
    0 < p*(l-t) ∨ 0 < p*(r-t) := by
  rcases Int.lt_trichotomy p 0 with hn | hz | hh
  · left
    exact Int.mul_pos_of_neg_of_neg hn (by omega)
  · exact (hp hz).elim
  · right
    exact Int.mul_pos hh (by omega)

-- If the sum of absolute-coefficient inequalities is equality,
-- any positive leakage is impossible (finite-dimensional scalar core).
theorem leakage_zero (s t leak : Int) (h1 : s ≤ t-leak) (h2 : t ≤ s)
    (h3 : 0 ≤ leak) : leak = 0 := by omega

#print axioms pos_sub_le
#print axioms pos_sub_eq
#print axioms four_diff_bound
#print axioms strict_comparable_diff
#print axioms transfer_monotone
#print axioms exit_threshold
#print axioms hinge_endpoint
#print axioms leakage_zero

end FrozenRowHinge119
