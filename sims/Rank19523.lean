import Std

/-!
Exact arithmetic audit of the two proposed k=5 local candidates and the
first members of two high-dyadic Lucas families.
The rank in A109 is ord_ell(alpha/beta), not ord_ell(2).
All finite modular claims below are checked by Lean's kernel computation.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Candidate (d, ell) = (7, 23): its actual ratio rank is 11.
theorem sqrt_minus7_mod_23 : 4 * 4 % 23 = 16 := by decide
theorem alpha7_mod_23 : (1 + 4) * 12 % 23 = 14 := by decide
theorem beta7_mod_23 : (23 + 1 - 4) * 12 % 23 = 10 := by decide
theorem beta7_inverse_mod_23 : 10 * 7 % 23 = 1 := by decide
theorem ratio7_mod_23 : 14 * 7 % 23 = 6 := by decide
theorem ratio7_pow_11 : 6 ^ 11 % 23 = 1 := by decide
theorem ratio7_nontrivial : 6 % 23 != 1 := by decide

-- Candidate (d, ell) = (23, 8191): ord_ell(2)=13, but the required
-- rank ord_ell(alpha/beta) is 195.
theorem sqrt_minus23_mod_8191 : 2839 * 2839 % 8191 = 8168 := by decide
theorem inverse_two_mod_8191 : 2 * 4096 % 8191 = 1 := by decide
theorem alpha23_mod_8191 : (3 + 2839) * 4096 % 8191 = 1421 := by decide
theorem beta23_mod_8191 : (8191 + 3 - 2839) * 4096 % 8191 = 6773 := by decide
theorem beta23_inverse_mod_8191 : 6773 * 5297 % 8191 = 1 := by decide
theorem ratio23_mod_8191 : 1421 * 5297 % 8191 = 7699 := by decide
theorem ratio23_pow_195 : 7699 ^ 195 % 8191 = 1 := by decide
theorem ratio23_pow_65 : 7699 ^ 65 % 8191 != 1 := by decide
theorem ratio23_pow_39 : 7699 ^ 39 % 8191 != 1 := by decide
theorem ratio23_pow_15 : 7699 ^ 15 % 8191 != 1 := by decide

theorem ratio23_no_smaller_power :
    ∀ k ∈ List.range 194, 7699 ^ (k + 1) % 8191 != 1 := by decide

theorem two_pow_13_mod_8191 : 2 ^ 13 % 8191 = 1 := by decide
theorem two_not_one_mod_8191 : 2 % 8191 != 1 := by decide

theorem no_small_divisor_8191 :
    ∀ k ∈ List.range 89, 8191 % (k + 2) != 0 := by decide

def lucas23 : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => 3 * lucas23 (n + 1) - 8 * lucas23 n

theorem lucas23_195_exact :
    lucas23 195 = 2719381978052926963524512355202701408566351053355221299636922429939568225563552146574081 := by decide

theorem lucas23_195_divisible : lucas23 195 % 8191 = 0 := by decide
theorem lucas23_195_not_divisible_by_square :
    lucas23 195 % (8191 * 8191) != 0 := by decide

-- First d=23 high-dyadic member: n=13*2^2=52, ell=467.
theorem lucas23_52_exact :
    lucas23 52 = 89810418246516820681899 := by decide

theorem lucas23_52_divisible : lucas23 52 % 467 = 0 := by decide
theorem lucas23_52_not_divisible_by_square :
    lucas23 52 % (467 * 467) != 0 := by decide

theorem lucas23_52_no_earlier_occurrence :
    ∀ k ∈ List.range 51, lucas23 (k + 1) % 467 != 0 := by decide

theorem no_small_divisor_467 :
    ∀ k ∈ List.range 20, 467 % (k + 2) != 0 := by decide

-- First d=7 high-dyadic member: n=13*2^2=52, q=53.
theorem sqrt_minus7_mod_53 : 24 * 24 % 53 = 46 := by decide
theorem inverse_two_mod_53 : 2 * 27 % 53 = 1 := by decide
theorem alpha7_mod_53 : 25 * 27 % 53 = 39 := by decide
theorem beta7_mod_53 : (53 + 1 - 24) * 27 % 53 = 15 := by decide
theorem beta7_inverse_mod_53 : 15 * 46 % 53 = 1 := by decide
theorem ratio7_53_mod : 39 * 46 % 53 = 45 := by decide
theorem ratio7_53_pow_52 : 45 ^ 52 % 53 = 1 := by decide
theorem ratio7_53_no_smaller_power :
    ∀ k ∈ List.range 51, 45 ^ (k + 1) % 53 != 1 := by decide

theorem no_small_divisor_53 :
    ∀ k ∈ List.range 6, 53 % (k + 2) != 0 := by decide

def lucas7 : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => lucas7 (n + 1) - 2 * lucas7 n

theorem lucas7_52_exact : lucas7 52 = 2964237 := by decide
theorem lucas7_52_divisible : lucas7 52 % 53 = 0 := by decide
theorem lucas7_52_not_divisible_by_square :
    lucas7 52 % (53 * 53) != 0 := by decide
theorem lucas7_52_no_earlier_occurrence :
    ∀ k ∈ List.range 51, lucas7 (k + 1) % 53 != 0 := by decide

#print axioms ratio23_no_smaller_power
#print axioms lucas23_195_exact
#print axioms lucas23_52_no_earlier_occurrence
#print axioms lucas7_52_no_earlier_occurrence
