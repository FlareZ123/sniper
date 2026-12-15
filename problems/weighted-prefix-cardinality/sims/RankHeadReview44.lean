import Std

namespace RankHeadReview44

/-- The nonzero-defect exceptional head forces all three next-stock facts. -/
theorem exceptionalHead (u d v : Nat) (hu : u ≤ 1) (hf : 1 + d + v ≤ u) :
    u = 1 ∧ d = 0 ∧ v = 0 := by omega

/-- First defect at rank two gives no information forcing the PREVIOUS stock positive. -/
theorem firstDefectCanHaveEmptyPreviousStock :
    ∃ (Hprev Hcur u d v h : Nat), Hprev = 0 ∧ u = 1 ∧
      Hcur + d = Hprev + u ∧ Hcur = v + h ∧ h > 0 := by
  exact ⟨0, 1, 1, 0, 0, 1, by decide⟩

/-- Integer-unit bundles and rank-one pairs can pay every affordable target
    unless no unit is available and the target is odd. -/
theorem exactMixed (r U n : Nat) (ha : r ≤ U + 2*n)
    (hp : 0 < U ∨ r % 2 = 0) :
    ∃ z t : Nat, z ≤ U ∧ t ≤ n ∧ z + 2*t = r := by
  by_cases h : r ≤ U
  · exact ⟨r, 0, h, by omega, by omega⟩
  · by_cases he : (r-U) % 2 = 0
    · refine ⟨U, (r-U)/2, by omega, ?_, ?_⟩ <;> omega
    · have hU : 0 < U := by omega
      refine ⟨U-1, (r-(U-1))/2, by omega, ?_, ?_⟩ <;> omega

/-- The only possible next-layer source types under a sole free pure-a root,
    from the bias 1/4 Kraft constraint. -/
theorem soleAxisCounts (n0 n1 n2 n3 : Nat)
    (h : n0 + 3*n1 + 9*n2 + 27*n3 ≤ 4) (h0 : n0 ≤ 1) :
    n2 = 0 ∧ n3 = 0 ∧ n1 ≤ 1 ∧ n0+n1 ≤ 2 := by omega

/-- With two rank-one children and one unit, a target below the axis value
    can be paid while preserving at least one rank-one child. -/
theorem preserveRankOne (r U n : Nat) (hr : r < 4) (hu : U ≥ 1) (hn : n ≥ 2) :
    ∃ z t : Nat, z ≤ U ∧ t < n ∧ z+2*t=r := by
  refine ⟨r%2, r/2, ?_, ?_, ?_⟩ <;> omega

end RankHeadReview44
#print axioms RankHeadReview44.exceptionalHead
#print axioms RankHeadReview44.firstDefectCanHaveEmptyPreviousStock
#print axioms RankHeadReview44.exactMixed
#print axioms RankHeadReview44.soleAxisCounts
#print axioms RankHeadReview44.preserveRankOne
