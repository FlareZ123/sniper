import Std

namespace OneZTail60

-- The integer gates used in the analytic proof; not a formalization of the graph.
theorem top_diagonal_impossible (a b : Int) (ha : -16 ≤ a ∧ a ≤ 16)
    (hb : -16 ≤ b ∧ b ≤ 16) : 3 * (a-b) ≠ 105 := by omega

theorem first_ab_negative_tail (a b : Int) (ha : a ≤ 32)
    (h : a-b=35) : b ≤ -3 := by omega

theorem mixed5_gap (a : Int) (h : -16 ≤ a ∧ a ≤ 16) : a ≠ 21 := by omega

theorem four_drop_window (m power : Nat) (hm : 1 ≤ m)
    (hp : 81 ≤ power) : 48 < m*power := by
  have h : power ≤ m*power := by simpa using Nat.mul_le_mul_right power hm
  omega

theorem last_ac_digit (a x y : Int) (h : a=x+y)
    (hy : -16 ≤ y ∧ y ≤ 16) (hs : (a ≤ 0 ∧ 0 ≤ x) ∨ (0 ≤ a ∧ x ≤ 0)) :
    -16 ≤ a ∧ a ≤ 16 := by omega

theorem ab_slab_aa_impossible (z y : Int) (hy : y ≤ 16)
    (hz : -9 ≤ z) (h : y-z=30) : False := by omega

theorem ab_slab_ab_exact (z x n : Int) (hx : x ≤ 16)
    (hz : -6 ≤ z) (h : x-z=21) (hd : z=3*n) : z = -6 := by omega

theorem unsafe_factor_count (p q m : Nat) (hp : 11 ≤ p) (hq : 11 ≤ q)
    (hm : m ≤ 32) : ¬ (p*q ≤ m) := by
  have h1 : 121 ≤ p*q := Nat.mul_le_mul hp hq
  omega

end OneZTail60

#print axioms OneZTail60.top_diagonal_impossible
#print axioms OneZTail60.first_ab_negative_tail
#print axioms OneZTail60.mixed5_gap
#print axioms OneZTail60.four_drop_window
#print axioms OneZTail60.last_ac_digit
#print axioms OneZTail60.ab_slab_aa_impossible
#print axioms OneZTail60.ab_slab_ab_exact
#print axioms OneZTail60.unsafe_factor_count
