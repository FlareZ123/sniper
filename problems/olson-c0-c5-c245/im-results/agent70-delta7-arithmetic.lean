import Std

namespace Agent70Delta7Arithmetic

-- The integer-ceiling step used in the AP-branch threshold improvement.
theorem average_strictly_over_53 (delta : Nat) (h : 8 <= delta) :
    5 * 53 < 258 + delta := by omega

theorem integer_max_from_mean (k total maxValue : Nat)
    (hk : 0 < k) (hmean : 53 * k < total)
    (hmax : total <= k * maxValue) :
    54 <= maxValue := by
  by_contra h
  have hmv : maxValue <= 53 := by omega
  have hmul := Nat.mul_le_mul_left k hmv
  omega

theorem delta_seven_total (delta : Nat) (h : delta = 7) :
    258 + delta = 265 := by omega

-- In C_49, d_i in 7C_49 implies ord(g_i) <= 35 and hence ell_i <= 33.
-- If u is the number of unit d_i, the contrary bound ell_i <= 41 on
-- unit directions would make the total at most 41u + 33(6-u) <= 246.
theorem residue_class_length (ell : Nat) (h : 42 <= ell) :
    8 <= (ell + 1) / 5 := by omega

theorem divisible_residue_class_length (ell q : Nat)
    (h : 42 <= ell) (hq : ell + 1 = 5 * q) :
    9 <= q := by omega

theorem six_nonunit_lengths_too_small : 6 * 33 < 250 := by omega

theorem all_unit_lengths_at_most_41_is_too_small
    (u : Nat) (hu : u <= 6) :
    41 * u + 33 * (6 - u) <= 246 := by omega

-- The nontrivial-stabilizer case in the C_49 progression argument:
-- r>=1 projected APs and s=k-r<=k-1 APs inside the order-7 subgroup
-- contribute at most (7+r-2)+7s = 5+k+6s < 49+k-1 for k<=7.
theorem proper_stabilizer_numeric_bound (k s : Nat)
    (hk : k <= 7) (hk0 : 0 < k) (hs : s < k) :
    5 + k + 6 * s < 48 + k := by omega

#print axioms average_strictly_over_53
#print axioms integer_max_from_mean
#print axioms delta_seven_total
#print axioms six_nonunit_lengths_too_small
#print axioms all_unit_lengths_at_most_41_is_too_small
#print axioms proper_stabilizer_numeric_bound

end Agent70Delta7Arithmetic
