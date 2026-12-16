import WeightMinimum73
import UpperLabelsSix73

namespace SixGraph73
namespace UpperThree
open SpiderSix6
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def oddWeight (k : Nat) := 15*k+2
def evenWeight (k : Nat) := 14*k+1
def hubW (k : Nat) := hubWeight (hub k) (rows k)

theorem total_labeling (k : Nat) : TotalLabeling k (hub k) (rows k) :=
  ⟨by simp [rows], label_perm k⟩

theorem rows_getD {k i : Nat} (hi : i < k) :
    (rows k).getD i zeroLeg = row k i := by
  simp only [rows,List.getD,List.getElem?_map,List.getElem?_range hi,Option.map_some,Option.getD_some]

theorem row_weights {k i j : Nat} (hi : i < k) (hj : j < 6) :
    wt (row k i) j = parityWeight (evenWeight k) (oddWeight k) j := by
  have hc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp [wt,vertex,edge,row,parityWeight,evenWeight,oddWeight]; omega

theorem sublist_sum_le {xs ys : List Nat} (h : xs.Sublist ys) : xs.sum ≤ ys.sum := by
  induction h with
  | slnil => simp
  | cons a h ih => simp only [List.sum_cons]; omega
  | cons_cons a h ih => simp only [List.sum_cons]; omega

theorem hub_above_odd {k : Nat} (hk : 3 ≤ k) : oddWeight k < hubW k := by
  have hsub := (List.range_sublist.mpr (show 1 ≤ k by omega)).map (fun i => 5*k-i)
  have hlo := sublist_sum_le hsub
  simp [List.range_succ] at hlo
  unfold oddWeight hubW hubWeight hub rows
  simp only [List.map_map]
  change 15*k+2 < 12*k+1+((List.range k).map (fun i => 5*k-i)).sum
  omega

theorem vertex_weights {k i j : Nat} (hi : i < k) (hj : j < 6) :
    weight (hub k) (rows k) (.leg i j) =
      parityWeight (evenWeight k) (oddWeight k) j := by
  change wt ((rows k).getD i zeroLeg) j = _
  rw [rows_getD hi]
  exact row_weights hi hj

theorem first_weight {k i : Nat} (hi : i < k) :
    weight (hub k) (rows k) (.leg i 0) = oddWeight k := by
  simpa [parityWeight] using vertex_weights hi (by decide : 0 < 6)

/-- The credited A9/A68/A59 construction, checked on actual source vertices
and all graph edges, with exactly three attained weights for every k >= 3. -/
theorem has_three (k : Nat) (hk : 3 ≤ k) : HasWeightCount k 3 := by
  have hWO : evenWeight k < oddWeight k := by unfold oddWeight evenWeight; omega
  have hOH : oddWeight k < hubW k := hub_above_odd hk
  have hWH : evenWeight k < hubW k := Nat.lt_trans hWO hOH
  have hOWn : oddWeight k ≠ evenWeight k := by omega
  have hWHn : evenWeight k ≠ hubW k := by omega
  have hOHn : oddWeight k ≠ hubW k := by omega
  have hHub : weight (hub k) (rows k) .hub = hubW k := rfl
  refine ⟨hub k,rows k,total_labeling k,
    [oddWeight k,evenWeight k,hubW k],rfl,?_,?_,?_,?_⟩
  · simp [hOWn,hWHn,hOHn]
  · intro v hv
    cases v with
    | hub => simp [hHub]
    | leg i j =>
      have hp := vertex_weights hv.1 hv.2
      by_cases hm : j % 2 = 0
      · have he : weight (hub k) (rows k) (.leg i j) = oddWeight k := by
          simpa [parityWeight,hm] using hp
        simp [he]
      · have he : weight (hub k) (rows k) (.leg i j) = evenWeight k := by
          simpa [parityWeight,hm] using hp
        simp [he]
  · intro c hc
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hc
    rcases hc with rfl | rfl | rfl
    · exact ⟨.leg 0 0,⟨by omega,by decide⟩,first_weight (by omega)⟩
    · refine ⟨.leg 0 1,⟨by omega,by decide⟩,?_⟩
      simpa [parityWeight] using vertex_weights (k := k) (i := 0) (j := 1)
        (by omega) (by decide)
    · exact ⟨.hub,True.intro,hHub⟩
  · intro u v hadj
    cases hadj with
    | root hi => rw [hHub,first_weight hi]; omega
    | rootRev hi => rw [first_weight hi,hHub]; omega
    | next hi hj =>
      rw [vertex_weights hi (by omega),vertex_weights hi hj]
      exact parity_alternates (evenWeight k) (oddWeight k) _ hOWn.symm
    | prev hi hj =>
      rw [vertex_weights hi hj,vertex_weights hi (by omega)]
      exact (parity_alternates (evenWeight k) (oddWeight k) _ hOWn.symm).symm

#print axioms has_three
end UpperThree

/-- Full minimum over all proper total labelings of the actual length-six
source graph, with no assumed upper construction or two-color parity. -/
theorem source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    IsChromaticNumber k (if k ≤ 38 then 2 else 3) := by
  exact source_chromatic_classification_of_upper k hk (UpperThree.has_three k hk)

#print axioms source_chromatic_classification
end SixGraph73
