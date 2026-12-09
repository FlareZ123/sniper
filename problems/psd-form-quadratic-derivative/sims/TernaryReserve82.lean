import Std

-- Algebra only: the real cone and minimax proof is in the manuscript.
theorem reserve_budget (h M : Rat) :
    h * (M + 16 - h) - 16 * M = (16 - h) * (h - M) := by grind

theorem tetra_sharp_budget (M a : Rat) :
    16 * M - 4 * (M + 15 * a) = 12 * (M - 5 * a) := by grind

theorem cauchy_pair (a b c d : Rat) :
    (a*a+b*b)*(c*c+d*d)-(a*c+b*d)^2 = (a*d-b*c)^2 := by grind

theorem ternary_rank_exclusion : (5*6/2 : Nat) > (21-15)+6 := by decide
theorem binary_rank_exclusion : (3*4/2 : Nat) > (6-5)+3 := by decide

theorem twelve_dimensional_budget (a b c : Nat) (h : a+2*b+3*c ≤ 12) :
    a+2*b+4*c ≤ 16 := by omega

theorem ternary_reserve : (15 : Nat) * 4 = 5 * (16-4) := by decide

theorem four_ternary_budget : (4 : Nat)*4=16 := by decide

#print axioms reserve_budget
#print axioms tetra_sharp_budget
#print axioms cauchy_pair
#print axioms ternary_rank_exclusion
#print axioms binary_rank_exclusion
#print axioms twelve_dimensional_budget
#print axioms ternary_reserve
#print axioms four_ternary_budget
