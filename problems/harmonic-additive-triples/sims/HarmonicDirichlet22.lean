import Lean

namespace HarmonicDirichlet22

-- All exact arithmetic in the finite prefix dual, cleared of denominators.
def D : Nat := 232792560
def costNum (n : Nat) : Nat := 2 * D / (n * (n + 1))
def tailNum (a : Nat) : Nat :=
  ([6, 8, 10, 12, 14].filter (fun t => a <= t)).foldl (fun s t => s + costNum t) 0

theorem exact_denominators :
    ([4, 6, 8, 10, 12, 14, 16, 18] : List Nat).all
      (fun t => (2 * D) % (t * (t + 1)) == 0) = true := by decide

theorem prefix_even_pair_checks :
    5 * (tailNum 6 + tailNum 8) <= D ∧
    7 * (tailNum 8 + tailNum 10) <= D ∧
    9 * (tailNum 10 + tailNum 12) <= D ∧
    11 * (tailNum 12 + tailNum 14) <= D ∧
    13 * (tailNum 14 + tailNum 16) <= D := by decide

theorem forced_and_prefix_cost :
    23279256 * (costNum 4 + costNum 16 + costNum 18 + tailNum 6) = 5333833 * D := by decide

theorem prime17_check : (List.range 15).all (fun n => 17 % (n + 2) != 0) = true := by decide
theorem prime19_check : (List.range 17).all (fun n => 19 % (n + 2) != 0) = true := by decide

-- log(2) > 2/3 + 2/81 = 56/81.
-- Cleared-denominator form of 5/6 - (56/81)/2 < 1/2.
theorem budget_forces_four_five : 5 * 81 < 3 * 56 + 3 * 81 := by decide

-- Cleared-denominator form of 5/6 - C < (7/8)*(56/81).
theorem density_gt_one_eighth :
    5 * 23279256 * 8 * 81 <
      6 * 5333833 * 8 * 81 + 6 * 23279256 * 7 * 56 := by decide

#print axioms exact_denominators
#print axioms prefix_even_pair_checks
#print axioms forced_and_prefix_cost
#print axioms prime17_check
#print axioms prime19_check
#print axioms budget_forces_four_five
#print axioms density_gt_one_eighth
end HarmonicDirichlet22
