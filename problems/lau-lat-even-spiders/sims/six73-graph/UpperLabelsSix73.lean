import SpiderSix6

namespace SixGraph73
namespace UpperThree
open SpiderSix6
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A9's length-six construction, in the weighted-prefix slot order of A6.
Both the leg index i and the slot index j are zero based. -/
def entry (k i j : Nat) : Nat :=
  match j with
  | 0 => 5*k-i
  | 1 => 6*k-i
  | 2 => 10*k+2*i+2
  | 3 => 4*k-i
  | 4 => 3*k-i
  | 5 => 8*k+2*i+2
  | 6 => 8*k+2*i+1
  | 7 => 2*k-i
  | 8 => k-i
  | 9 => 6*k+2*i+2
  | 10 => 10*k+2*i+1
  | 11 => 8*k-2*i-1
  | _ => 0

def row (k i : Nat) : Leg :=
  ⟨5*k-i,2*k-i,4*k-i,k-i,3*k-i,6*k+2*i+2,
   8*k+2*i+2,8*k+2*i+1,10*k+2*i+2,10*k+2*i+1,6*k-i,8*k-2*i-1⟩
def rows (k : Nat) : List Leg := (List.range k).map (row k)
def hub (k : Nat) := 12*k+1
def column (k j : Nat) : List Nat := (List.range k).map (fun i => entry k i j)
def body (k : Nat) : List Nat := (List.range 12).flatMap (column k)

theorem entry_bounds {k i j : Nat} (hi : i < k) (hj : j < 12) :
    0 < entry k i j ∧ entry k i j ≤ 12*k := by
  have hc : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp only [entry]; omega

theorem entry_injective {k i i' j j' : Nat}
    (hi : i < k) (hi' : i' < k) (hj : j < 12) (hj' : j' < 12)
    (he : entry k i j = entry k i' j') : i = i' ∧ j = j' := by
  have hc : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 := by omega
  have hc' : j' = 0 ∨ j' = 1 ∨ j' = 2 ∨ j' = 3 ∨ j' = 4 ∨ j' = 5 ∨ j' = 6 ∨ j' = 7 ∨ j' = 8 ∨ j' = 9 ∨ j' = 10 ∨ j' = 11 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rcases hc' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp only [entry] at he; constructor <;> omega

theorem entry_surjective {k x : Nat} (hp : 0 < x) (hb : x ≤ 12*k) :
    ∃ i, i < k ∧ ∃ j, j < 12 ∧ entry k i j = x := by
  by_cases h1 : x ≤ 1*k
  · refine ⟨1*k-x, by omega, 8, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h2 : x ≤ 2*k
  · refine ⟨2*k-x, by omega, 7, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h3 : x ≤ 3*k
  · refine ⟨3*k-x, by omega, 4, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h4 : x ≤ 4*k
  · refine ⟨4*k-x, by omega, 3, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h5 : x ≤ 5*k
  · refine ⟨5*k-x, by omega, 0, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h6 : x ≤ 6*k
  · refine ⟨6*k-x, by omega, 1, by decide, ?_⟩
    simp only [entry]
    omega
  by_cases h8 : x ≤ 8*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-6*k-2)/2, by omega, 9, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(8*k-x-1)/2, by omega, 11, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases h10 : x ≤ 10*k
  · by_cases hpar : x % 2 = 0
    · refine ⟨(x-8*k-2)/2, by omega, 5, by decide, ?_⟩
      simp only [entry]
      omega
    · refine ⟨(x-8*k-1)/2, by omega, 6, by decide, ?_⟩
      simp only [entry]
      omega
  by_cases hpar : x % 2 = 0
  · refine ⟨(x-10*k-2)/2, by omega, 2, by decide, ?_⟩
    simp only [entry]
    omega
  · refine ⟨(x-10*k-1)/2, by omega, 10, by decide, ?_⟩
    simp only [entry]
    omega

theorem labels_eq (k : Nat) :
    labels (hub k) (rows k) = hub k :: body k := by
  simp [labels,p5,p4,p3,p2,p1,p0,rows,row,body,column,entry,
    List.range_succ,List.map_map,List.append_assoc,Function.comp_def]

theorem column_mem {k j x : Nat} :
    x ∈ column k j ↔ ∃ i, i < k ∧ entry k i j = x := by
  simp only [column,List.mem_map,List.mem_range]

theorem column_nodup {k j : Nat} (hj : j < 12) : (column k j).Nodup := by
  unfold column
  apply List.pairwise_map.mpr
  exact List.nodup_range.imp_of_mem (by
    intro a b ha hb hne he
    exact hne (entry_injective (List.mem_range.mp ha) (List.mem_range.mp hb) hj hj he).1)

theorem body_nodup (k : Nat) : (body k).Nodup := by
  unfold body
  apply List.pairwise_flatMap.mpr
  constructor
  · intro j hj
    exact column_nodup (List.mem_range.mp hj)
  · exact List.nodup_range.imp_of_mem (by
      intro j j' hj hj' hne x hx y hy he
      obtain ⟨i,hi,hx⟩ := column_mem.mp hx
      obtain ⟨i',hi',hy⟩ := column_mem.mp hy
      have hh : entry k i j = entry k i' j' := hx.trans (he.trans hy.symm)
      exact hne (entry_injective hi hi' (List.mem_range.mp hj) (List.mem_range.mp hj') hh).2)

theorem body_bounds {k x : Nat} (hx : x ∈ body k) :
    0 < x ∧ x ≤ 12*k := by
  obtain ⟨j,hj,hx⟩ := List.mem_flatMap.mp hx
  obtain ⟨i,hi,he⟩ := column_mem.mp hx
  rw [← he]
  exact entry_bounds hi (List.mem_range.mp hj)

theorem full_nodup (k : Nat) : (labels (hub k) (rows k)).Nodup := by
  rw [labels_eq]
  apply List.nodup_cons.mpr
  constructor
  · intro hm
    have := (body_bounds hm).2
    simp only [hub] at this
    omega
  · exact body_nodup k

theorem target_mem (k x : Nat) :
    x ∈ List.range' 1 (12*k+1) ↔ 0 < x ∧ x ≤ 12*k+1 := by
  constructor
  · intro hx
    obtain ⟨i,hi,he⟩ := List.mem_range'.mp hx
    omega
  · rintro ⟨hp,hb⟩
    exact List.mem_range'.mpr ⟨x-1,by omega,by omega⟩

theorem label_perm (k : Nat) :
    (labels (hub k) (rows k)).Perm (List.range' 1 (12*k+1)) := by
  apply (List.perm_ext_iff_of_nodup (full_nodup k) (List.nodup_range' 1)).mpr
  intro x
  rw [labels_eq,target_mem]
  constructor
  · intro hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      simp only [hub]
      omega
    · have := body_bounds hx
      omega
  · rintro ⟨hp,hb⟩
    by_cases hh : x = hub k
    · exact List.mem_cons.mpr (Or.inl hh)
    · apply List.mem_cons_of_mem
      obtain ⟨i,hi,j,hj,he⟩ := entry_surjective (k := k) hp (by simp only [hub] at hh; omega)
      exact List.mem_flatMap.mpr ⟨j,List.mem_range.mpr hj,column_mem.mpr ⟨i,hi,he⟩⟩

#print axioms label_perm
end UpperThree
end SixGraph73
