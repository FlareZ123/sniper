import ZeroBulkOneSideCore
namespace ZeroBulk
set_option maxRecDepth 10000000 in
set_option maxHeartbeats 0 in
theorem tail48_valid : tailValid 48 31 = true := by native_decide

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem core48_valid : valid (graph 48) = true := by native_decide

theorem right_classification (w : Int → Nat)
    (h1 : ∀ j : Int, 0 ≤ j → 1 ≤ w j ∧ w j ≤ 9)
    (h2 : ∀ u ≤ 48, ∀ j : Int, 0 ≤ j → digit w u j ≠ 0) :
    ∃ a ∈ rotations, 0 < a.length ∧
      (∀ j : Int, 31 ≤ j → w (j+(a.length : Int)) = w j) ∧
      (∀ i : Nat, i < a.length → a[i]? = some (w (31+(i : Int)))) :=
  right_periodic_tail w 48 31 (graph 48) core48_valid
    (right_tail_in_core w 48 31 tail48_valid h1 h2)
#print axioms right_classification
end ZeroBulk
