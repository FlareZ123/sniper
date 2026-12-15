import Lean

/-! Exact arithmetic for the island-pressure theorem.  The generating
function, unique realization, and rectangle-packing proofs are analytic. -/
namespace IslandPressure115

theorem normSquare (x y : Int) :
    450 * (y*y+x*y) + 625*x*x - 369*(x+y)*(x+y) =
      (16*x-9*y)*(16*x-9*y) := by
  grind

theorem normSquareNonnegative (x y : Int) :
    369*(x+y)*(x+y) <= 450*(y*y+x*y)+625*x*x := by
  have h := normSquare x y
  have hh : 0 <= (16*x-9*y)*(16*x-9*y) := by
    rcases Int.le_total 0 (16*x-9*y) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  omega

theorem singletonCutoffs :
    729 * 2^17 <= 3^17 ∧
    729 * 8964 * 2^24 <= 484 * 3^24 ∧
    81 * 8964 * 2^23 <= 67 * 3^23 ∧
    59049 * 8812 * 2^22 <= 70123 * 3^22 := by
  decide

theorem noInternalDoubleCutoffs :
    81 * 2^11 <= 3^11 ∧
    729 * 1944 * 2^20 <= 484 * 3^20 ∧
    243 * 1944 * 2^19 <= 233 * 3^19 := by
  decide

theorem smallExteriorCutoffs :
    729 * 972 * 2^18 <= 484 * 3^18 ∧
    729 * 972 * 2^17 <= 763 * 3^17 := by
  decide

theorem normCoefficient :
    41 * 837 <= 36450 ∧
    625 * 45 * 36450 = 81 * 12656250 := by
  decide

#print axioms normSquare
#print axioms normSquareNonnegative
#print axioms singletonCutoffs
#print axioms noInternalDoubleCutoffs
#print axioms smallExteriorCutoffs
#print axioms normCoefficient
end IslandPressure115
