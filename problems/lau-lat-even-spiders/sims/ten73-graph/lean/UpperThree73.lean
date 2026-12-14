import WeightMinimum73

namespace SpiderGraph73
namespace UpperThree
open SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The A9 construction specialized and explicitly tabulated by A143 for length ten.
Indices i,j are zero based. Slots 0..9 are edges; slots 10..19 are vertices. -/
def entry (k i j : Nat) : Nat :=
  match j with
  | 0 => 5*k-i
  | 1 => 10*k-i
  | 2 => 6*k-i
  | 3 => k-i
  | 4 => 7*k-i
  | 5 => 2*k-i
  | 6 => 8*k-i
  | 7 => 3*k-i
  | 8 => 9*k-i
  | 9 => 12*k+2*i+2
  | 10 => 10*k+2*i+2
  | 11 => 10*k+2*i+1
  | 12 => 18*k+2*i+2
  | 13 => 18*k+2*i+1
  | 14 => 16*k+2*i+2
  | 15 => 16*k+2*i+1
  | 16 => 14*k+2*i+2
  | 17 => 14*k+2*i+1
  | 18 => 4*k-i
  | 19 => 14*k-2*i-1
  | _ => 0

def row (k i : Nat) : List Nat :=
  [5*k-i,10*k-i,6*k-i,k-i,7*k-i,2*k-i,8*k-i,3*k-i,9*k-i,12*k+2*i+2,10*k+2*i+2,10*k+2*i+1,18*k+2*i+2,18*k+2*i+1,16*k+2*i+2,16*k+2*i+1,14*k+2*i+2,14*k+2*i+1,4*k-i,14*k-2*i-1]

def rows (k : Nat) : List (List Nat) := (List.range k).map (row k)
def hub (k : Nat) := 20*k+1
def oddWeight (k : Nat) := 25*k+2
def evenWeight (k : Nat) := 26*k+1
def hubW (k : Nat) := hubWeight (hub k) (rows k)

theorem row_map (k i : Nat) : row k i = (List.range 20).map (entry k i) := by rfl

theorem entry_bounds {k i j : Nat} (hi : i < k) (hj : j < 20) :
    0 < entry k i j ∧ entry k i j ≤ 20*k := by
  have hc : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 ∨ j = 12 ∨ j = 13 ∨ j = 14 ∨ j = 15 ∨ j = 16 ∨ j = 17 ∨ j = 18 ∨ j = 19 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp only [entry]; omega

theorem entry_injective {k i i' j j' : Nat}
    (hi : i < k) (hi' : i' < k) (hj : j < 20) (hj' : j' < 20)
    (he : entry k i j = entry k i' j') : i = i' ∧ j = j' := by
  have hc : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 ∨ j = 12 ∨ j = 13 ∨ j = 14 ∨ j = 15 ∨ j = 16 ∨ j = 17 ∨ j = 18 ∨ j = 19 := by omega
  have hc' : j' = 0 ∨ j' = 1 ∨ j' = 2 ∨ j' = 3 ∨ j' = 4 ∨ j' = 5 ∨ j' = 6 ∨ j' = 7 ∨ j' = 8 ∨ j' = 9 ∨ j' = 10 ∨ j' = 11 ∨ j' = 12 ∨ j' = 13 ∨ j' = 14 ∨ j' = 15 ∨ j' = 16 ∨ j' = 17 ∨ j' = 18 ∨ j' = 19 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rcases hc' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp only [entry] at he; constructor <;> omega

theorem entry_surjective {k x : Nat} (hp : 0 < x) (hb : x ≤ 20*k) :
    ∃ i, i < k ∧ ∃ j, j < 20 ∧ entry k i j = x := by
  by_cases h1 : x ≤ 1*k
  · refine ⟨1*k-x, by omega, 3, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h2 : x ≤ 2*k
  · refine ⟨2*k-x, by omega, 5, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h3 : x ≤ 3*k
  · refine ⟨3*k-x, by omega, 7, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h4 : x ≤ 4*k
  · refine ⟨4*k-x, by omega, 18, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h5 : x ≤ 5*k
  · refine ⟨5*k-x, by omega, 0, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h6 : x ≤ 6*k
  · refine ⟨6*k-x, by omega, 2, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h7 : x ≤ 7*k
  · refine ⟨7*k-x, by omega, 4, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h8 : x ≤ 8*k
  · refine ⟨8*k-x, by omega, 6, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h9 : x ≤ 9*k
  · refine ⟨9*k-x, by omega, 8, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h10 : x ≤ 10*k
  · refine ⟨10*k-x, by omega, 1, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h12 : x ≤ 12*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-10*k-2)/2, by omega, 10, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(x-10*k-1)/2, by omega, 11, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases h14 : x ≤ 14*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-12*k-2)/2, by omega, 9, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(14*k-x-1)/2, by omega, 19, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases h16 : x ≤ 16*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-14*k-2)/2, by omega, 16, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(x-14*k-1)/2, by omega, 17, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases h18 : x ≤ 18*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-16*k-2)/2, by omega, 14, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(x-16*k-1)/2, by omega, 15, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases hpar : x % 2 = 0
  · refine ⟨(x-18*k-2)/2, by omega, 12, by decide, ?_⟩
    simp only [entry]
    omega
  · refine ⟨(x-18*k-1)/2, by omega, 13, by decide, ?_⟩
    simp only [entry]
    omega

theorem row_mem {k i x : Nat} :
    x ∈ row k i ↔ ∃ j, j < 20 ∧ entry k i j = x := by
  rw [row_map]
  simp only [List.mem_map, List.mem_range]

theorem row_nodup {k i : Nat} (hi : i < k) : (row k i).Nodup := by
  rw [row_map]
  apply List.pairwise_map.mpr
  exact List.nodup_range.imp_of_mem (by
    intro a b ha hb hne he
    exact hne (entry_injective hi hi (List.mem_range.mp ha) (List.mem_range.mp hb) he).2)

theorem rows_flatten (k : Nat) :
    (rows k).flatten = (List.range k).flatMap (row k) := by
  rw [rows, List.flatten_eq_flatMap, List.flatMap_map]
  rfl


theorem flattened_nodup (k : Nat) : ((rows k).flatten).Nodup := by
  rw [rows_flatten]
  apply List.pairwise_flatMap.mpr
  constructor
  · intro i hi
    exact row_nodup (List.mem_range.mp hi)
  · exact List.nodup_range.imp_of_mem (by
      intro i i' hi hi' hne x hx y hy he
      obtain ⟨j,hj,hx⟩ := row_mem.mp hx
      obtain ⟨j',hj',hy⟩ := row_mem.mp hy
      have hh : entry k i j = entry k i' j' := hx.trans (he.trans hy.symm)
      exact hne (entry_injective (List.mem_range.mp hi) (List.mem_range.mp hi') hj hj' hh).1)

theorem flat_bounds {k x : Nat} (hx : x ∈ (rows k).flatten) :
    0 < x ∧ x ≤ 20*k := by
  rw [rows_flatten] at hx
  obtain ⟨i, hi, hx⟩ := List.mem_flatMap.mp hx
  obtain ⟨j, hj, he⟩ := row_mem.mp hx
  rw [← he]
  exact entry_bounds (List.mem_range.mp hi) hj

theorem full_nodup (k : Nat) : (flatLabels (hub k) (rows k)).Nodup := by
  apply List.nodup_cons.mpr
  constructor
  · intro hm
    have := (flat_bounds hm).2
    simp only [hub] at this
    omega
  · exact flattened_nodup k

theorem target_mem (k x : Nat) :
    x ∈ targetLabels k ↔ 0 < x ∧ x ≤ 20*k+1 := by
  constructor
  · exact target_bounds
  · rintro ⟨hp,hb⟩
    apply List.mem_map.mpr
    exact ⟨x-1, List.mem_range.mpr (by omega), by omega⟩

theorem label_perm (k : Nat) :
    (flatLabels (hub k) (rows k)).Perm (targetLabels k) := by
  apply (List.perm_ext_iff_of_nodup (full_nodup k) (target_nodup k)).mpr
  intro x
  rw [target_mem]
  constructor
  · intro hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      simp only [hub]
      omega
    · have := flat_bounds hx
      omega
  · rintro ⟨hp,hb⟩
    by_cases hh : x = hub k
    · exact List.mem_cons.mpr (Or.inl hh)
    · apply List.mem_cons_of_mem
      rw [rows_flatten]
      obtain ⟨i,hi,j,hj,he⟩ := entry_surjective (k := k) hp (by simp only [hub] at hh; omega)
      exact List.mem_flatMap.mpr ⟨i,List.mem_range.mpr hi,row_mem.mpr ⟨j,hj,he⟩⟩

theorem total_labeling (k : Nat) : TotalLabeling k (hub k) (rows k) := by
  refine ⟨by simp [rows], ?_, label_perm k⟩
  intro r hr
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hr
  simp [row]

theorem rows_getD {k i : Nat} (hi : i < k) :
    (rows k).getD i [] = row k i := by
  simp only [rows, List.getD, List.getElem?_map, List.getElem?_range hi, Option.map_some, Option.getD_some]

theorem row_weights {k i j : Nat} (hi : i < k) (hj : j < 10) :
    wt (row k i) j = parityWeight (evenWeight k) (oddWeight k) j := by
  have hc : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp [wt, vertex, edge, row, parityWeight, evenWeight, oddWeight]; omega

theorem sublist_sum_le {xs ys : List Nat} (h : xs.Sublist ys) : xs.sum ≤ ys.sum := by
  induction h with
  | slnil => simp
  | cons a h ih => simp only [List.sum_cons]; omega
  | cons_cons a h ih => simp only [List.sum_cons]; omega

theorem hub_above_even {k : Nat} (hk : 3 ≤ k) : evenWeight k < hubW k := by
  have hsub := (List.range_sublist.mpr hk).map (fun i => 5*k-i)
  have hlo := sublist_sum_le hsub
  simp [List.range_succ] at hlo
  unfold evenWeight hubW hubWeight hub rows
  simp only [List.map_map]
  change 26*k+1 < 20*k+1+((List.range k).map (fun i => 5*k-i)).sum
  omega

theorem vertex_weights {k i j : Nat} (hi : i < k) (hj : j < 10) :
    weight (hub k) (rows k) (.leg i j) =
      parityWeight (evenWeight k) (oddWeight k) j := by
  change wt ((rows k).getD i []) j = _
  rw [rows_getD hi]
  exact row_weights hi hj

theorem first_weight {k i : Nat} (hi : i < k) :
    weight (hub k) (rows k) (.leg i 0) = oddWeight k := by
  simpa [parityWeight] using vertex_weights hi (by decide : 0 < 10)

/-- An actual proper total labeling with exactly three attained weights exists
for every leg count k at least three. No bound on k is imposed. -/
theorem has_three (k : Nat) (hk : 3 ≤ k) : HasWeightCount k 3 := by
  have hOW : oddWeight k < evenWeight k := by unfold oddWeight evenWeight; omega
  have hWH : evenWeight k < hubW k := hub_above_even hk
  have hOH : oddWeight k < hubW k := Nat.lt_trans hOW hWH
  have hOWn : oddWeight k ≠ evenWeight k := by omega
  have hWHn : evenWeight k ≠ hubW k := by omega
  have hOHn : oddWeight k ≠ hubW k := by omega
  have hHub : weight (hub k) (rows k) .hub = hubW k := rfl
  refine ⟨hub k, rows k, total_labeling k,
    [oddWeight k, evenWeight k, hubW k], rfl, ?_, ?_, ?_, ?_⟩
  · simp [hOWn, hWHn, hOHn]
  · intro v hv
    cases v with
    | hub => simp [hHub]
    | leg i j =>
      have hp := vertex_weights hv.1 hv.2
      by_cases hm : j % 2 = 0
      · have he : weight (hub k) (rows k) (.leg i j) = oddWeight k := by
          simpa [parityWeight, hm] using hp
        simp [he]
      · have he : weight (hub k) (rows k) (.leg i j) = evenWeight k := by
          simpa [parityWeight, hm] using hp
        simp [he]
  · intro c hc
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with rfl | rfl | rfl
    · exact ⟨.leg 0 0, ⟨by omega, by decide⟩, first_weight (by omega)⟩
    · refine ⟨.leg 0 1, ⟨by omega, by decide⟩, ?_⟩
      simpa [parityWeight] using vertex_weights (k := k) (i := 0) (j := 1)
        (by omega) (by decide)
    · exact ⟨.hub, True.intro, hHub⟩
  · intro u v hadj
    cases hadj with
    | root hi => rw [hHub, first_weight hi]; omega
    | rootRev hi => rw [first_weight hi, hHub]; omega
    | next hi hj =>
      rw [vertex_weights hi (by omega), vertex_weights hi hj]
      exact parity_alternates (evenWeight k) (oddWeight k) _ hOWn.symm
    | prev hi hj =>
      rw [vertex_weights hi hj, vertex_weights hi (by omega)]
      exact (parity_alternates (evenWeight k) (oddWeight k) _ hOWn.symm).symm

#print axioms label_perm
#print axioms has_three
end UpperThree

/-- Complete source-graph chromatic minimum, including the universal upper
construction and the independently reconstructed two-colour correspondence. -/
theorem source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    IsChromaticNumber k (if k ≤ 69 then 2 else 3) := by
  exact source_chromatic_classification_of_upper k hk (UpperThree.has_three k hk)

#print axioms source_chromatic_classification
end SpiderGraph73

