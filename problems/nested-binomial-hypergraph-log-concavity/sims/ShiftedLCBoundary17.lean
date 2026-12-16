import Std

/-!
Independent arithmetic audit of the supplemental strict boundary inequalities
for even t >= 4, d >= 3 in the nested-binomial shifted-LC problem.

This file certifies only the rational comparisons used in the three uniform
regions and the two exact exceptional cleared margins. It does NOT formalize
the generating-function identity, the factorwise ratio estimates, the
parameter partition, or the full boundary theorem.
-/

-- (29/12) * (4/5)^2 > 24/17, after clearing positive denominators.
theorem s_ge_2_margin : 29 * 16 * 17 > 24 * 12 * 25 := by omega

-- (15/11)^3 * (4/5)^2 > 45/28, after clearing positive denominators.
theorem t_ge_8_margin : 15^3 * 16 * 28 > 45 * 11^3 * 25 := by omega

-- (9/7)^4 * (64/81)^2 > 33/20, after clearing positive denominators.
theorem t_4_6_margin : 9^4 * 4096 * 20 > 33 * 7^4 * 6561 := by omega

-- Exact (t,d)=(4,3) first three supported coefficients: (10,325,1410).
theorem exceptional_t4d3_margin :
    (325 : Int)^2 * 2 * 6 - 10 * 1410 * 3 * 7 = 971400 := by omega

-- Exact (t,d)=(6,3) first three supported coefficients: (35,2611,39025).
theorem exceptional_t6d3_margin :
    (2611 : Int)^2 * 2 * 10 - 35 * 39025 * 3 * 11 = 91272545 := by omega

#print axioms s_ge_2_margin
#print axioms t_ge_8_margin
#print axioms t_4_6_margin
#print axioms exceptional_t4d3_margin
#print axioms exceptional_t6d3_margin
