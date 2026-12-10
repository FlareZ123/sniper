import Std

/-!
Arithmetic certificate for the unreviewed rank-5, ten-element U_{5,6}-free
matroid bound recorded in u56-rank5-n10-agent69.md.

The combinatorial proof is in that note. This file checks the integer
incidence sums, the lower bounds on the number of 5-circuits in the
one- and two-4-circuit cases, the large-q cases, and the comparison
70^(5/4) < 203 used to translate the basis bound into the conjectured
real-valued bound. It does not formalize the matroid-theoretic reductions.
-/

namespace U56Rank5N10

theorem paving_pair_sum : 15 * 27 + 30 * 33 = 1395 := by decide

theorem q2_t0_pair_sum : 1 * 21 + 28 * 27 + 16 * 33 = 1305 := by decide

theorem q2_t1_pair_sum : 3 * 21 + 24 * 27 + 18 * 33 = 1305 := by decide

theorem q2_t2_pair_sum : 6 * 27 + 18 * 27 + 21 * 33 = 1341 := by decide

theorem q1_circuit_lower : 1395 ≤ 30 * 47 := by decide

theorem q2_t0_circuit_lower : 1305 ≤ 30 * 44 := by decide

theorem q2_t2_circuit_lower : 1341 ≤ 30 * 45 := by decide

theorem paving_design_count (k : Nat) (hk : 8 ≤ k) : 50 ≤ 42 + k := by
  calc
    50 = 42 + 8 := by decide
    _ ≤ 42 + k := Nat.add_le_add_left hk 42

theorem three_or_more_four_flats (q : Nat) (hq : 3 ≤ q) :
    51 ≤ 42 + 3 * q := by
  have hmul : 9 ≤ 3 * q := Nat.mul_le_mul_left 3 hq
  calc
    51 = 42 + 9 := by decide
    _ ≤ 42 + 3 * q := Nat.add_le_add_left hmul 42

theorem many_four_flats (q : Nat) (hq : 15 ≤ q) : 50 ≤ 6 * q := by
  have hmul : 6 * 15 ≤ 6 * q := Nat.mul_le_mul_left 6 hq
  calc
    50 ≤ 90 := by decide
    _ = 6 * 15 := by decide
    _ ≤ 6 * q := hmul

theorem conjectured_threshold : 70 ^ 5 < 203 ^ 4 := by decide

theorem averaging_ratio : 202 * 126 = 101 * 252 := by decide

end U56Rank5N10
