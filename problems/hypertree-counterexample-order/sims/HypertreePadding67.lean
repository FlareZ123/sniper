import Std

namespace Hypertree67

abbrev Edge (n : Nat) := List (Fin n)
def SameSet {n : Nat} (C D : Edge n) : Prop := ∀ x, x ∈ C ↔ x ∈ D
def overlap {n : Nat} (C D : Edge n) : Nat := (C.filter (fun x => D.contains x)).length
def covers {n m : Nat} (C : Fin m → Edge n) : Prop :=
  ∀ x y : Fin n, x ≠ y → ∃ i, x ∈ C i ∧ y ∈ C i

def complement {n : Nat} (C : Edge n) : Edge n :=
  (List.finRange n).filter (fun x => !C.contains x)
def added {n : Nat} (k : Nat) (C : Edge n) : Edge n :=
  (complement C).take (k-C.length)
def pad {n : Nat} (k : Nat) (C : Edge n) : Edge n := C ++ added k C

private theorem partition_length {α : Type} (p : α → Bool) (L : List α) :
    (L.filter p).length + (L.filter (fun x => !p x)).length = L.length := by
  induction L with
  | nil => rfl
  | cons x L ih => cases h : p x <;> simp [h] at * <;> omega

private theorem positive_filter_length {n : Nat} (C : Edge n) (h : C.Nodup) :
    ((List.finRange n).filter (fun x => C.contains x)).length = C.length := by
  let L := (List.finRange n).filter (fun x => C.contains x)
  have hn : L.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)
  have h1 : L ⊆ C := fun _ hx => List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have h2 : C ⊆ L := fun x hx => List.mem_filter.mpr ⟨List.mem_finRange x,List.contains_iff_mem.mpr hx⟩
  exact Nat.le_antisymm (hn.length_le_of_subset h1) (h.length_le_of_subset h2)

theorem complement_length {n : Nat} (C : Edge n) (h : C.Nodup) :
    (complement C).length + C.length = n := by
  have hp := partition_length (fun x => C.contains x) (List.finRange n)
  rw [positive_filter_length C h, List.length_finRange] at hp
  unfold complement
  omega

theorem added_length {n k : Nat} (C : Edge n) (h : C.Nodup) (hk : k ≤ n) :
    (added k C).length = k-C.length := by
  have hc := complement_length C h
  unfold added
  rw [List.length_take]
  omega

theorem pad_length {n k : Nat} (C : Edge n) (h : C.Nodup) (hC : C.length ≤ k) (hk : k ≤ n) :
    (pad k C).length = k := by
  unfold pad
  rw [List.length_append, added_length C h hk]
  omega

theorem pad_nodup {n k : Nat} (C : Edge n) (h : C.Nodup) : (pad k C).Nodup := by
  unfold pad
  apply List.nodup_append.mpr
  refine ⟨h, ?_, ?_⟩
  · exact List.Nodup.sublist (List.take_sublist _ _) (List.Nodup.sublist List.filter_sublist (List.nodup_finRange n))
  · intro a ha b hb he
    subst b
    have hb' := List.mem_of_mem_take hb
    have hf := (List.mem_filter.mp hb').2
    simp at hf
    exact hf ha

theorem core_in_pad {n k : Nat} (C : Edge n) : C ⊆ pad k C := by
  intro x hx
  exact List.mem_append.mpr (Or.inl hx)

theorem pad_overlap {n k : Nat} (C D : Edge n) (hC : C.Nodup)
    (hD : D.Nodup) (hk : k ≤ n) :
    overlap (pad k C) (pad k D) ≤ overlap C D + (k-C.length) + (k-D.length) := by
  let L := (pad k C).filter (fun x => (pad k D).contains x)
  let U := (C.filter (fun x => D.contains x)) ++ added k C ++ added k D
  have hn : L.Nodup := List.Nodup.sublist List.filter_sublist (pad_nodup C hC)
  have hs : L ⊆ U := by
    intro x hx
    have hc := List.mem_append.mp (List.mem_filter.mp hx).1
    have hd := List.mem_append.mp (List.contains_iff_mem.mp (List.mem_filter.mp hx).2)
    rcases hc with hc | hc
    · rcases hd with hd | hd
      · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl (List.mem_filter.mpr ⟨hc,List.contains_iff_mem.mpr hd⟩))))
      · exact List.mem_append.mpr (Or.inr hd)
    · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr hc)))
  have h := hn.length_le_of_subset hs
  change L.length ≤ U.length at h
  simpa [L,U,overlap,List.length_append,Nat.add_assoc,added_length C hC hk,added_length D hD hk] using h

-- A chain of at least two edges has consecutive windows with k-1 distinct
-- common vertices. These are literal ordered windows of a vertex sequence;
-- the underlying edges are unordered (SameSet).
def consecutive {n : Nat} (k : Nat) (C D : Edge n) : Prop :=
  ∃ a b : Fin n, ∃ mid : Edge n, mid.Nodup ∧ mid.length+1 = k ∧
    SameSet C (a::mid) ∧ SameSet D (mid++[b])

theorem consecutive_overlap {n k : Nat} (C D : Edge n) (h : consecutive k C D) :
    k-1 ≤ overlap C D := by
  obtain ⟨a,b,mid,hn,hl,hC,hD⟩ := h
  have hs : mid ⊆ C.filter (fun x => D.contains x) := by
    intro x hx
    exact List.mem_filter.mpr ⟨(hC x).mpr (List.mem_cons.mpr (Or.inr hx)),
      List.contains_iff_mem.mpr ((hD x).mpr (List.mem_append.mpr (Or.inl hx)))⟩
  have hh := hn.length_le_of_subset hs
  unfold overlap
  omega

theorem no_single_closed_window {n : Nat} (a : Fin n) (mid : Edge n) :
    ¬ (a::(mid++[a])).Nodup := by
  intro h
  exact (List.nodup_cons.mp h).1 (List.mem_append.mpr (Or.inr (by simp)))

-- Fully quantified finite combinatorial padding bridge. maxFiber bounds
-- pairwise overlap of the unpadded cores (not a claimed field construction).
theorem padding_bridge {n m k q maxFiber : Nat} (C : Fin m → Edge n)
    (hn : m+k ≤ n) (hcore : ∀ i, (C i).Nodup ∧ q+1 ≤ (C i).length ∧ (C i).length ≤ k)
    (hcover : covers C) (hover : ∀ i j, i ≠ j → overlap (C i) (C j) ≤ maxFiber)
    (hgap : maxFiber+2*(k-(q+1))+2 ≤ k) :
    ∃ E : Fin m → Edge n,
      (∀ i, (E i).Nodup ∧ (E i).length = k) ∧ covers E ∧
      (∀ i j, i ≠ j → overlap (E i) (E j)+2 ≤ k) ∧
      (∀ i j, i ≠ j → ¬ SameSet (E i) (E j)) ∧
      (∀ i j, i ≠ j → ¬ consecutive k (E i) (E j)) ∧ m < n-k+1 := by
  let E := fun i => pad k (C i)
  have hk : k ≤ n := by omega
  have hE : ∀ i, (E i).Nodup ∧ (E i).length = k := fun i =>
    ⟨pad_nodup (C i) (hcore i).1, pad_length (C i) (hcore i).1 (hcore i).2.2 hk⟩
  have hCov : covers E := by
    intro x y hxy
    obtain ⟨i,hi,hj⟩ := hcover x y hxy
    exact ⟨i,core_in_pad (C i) hi,core_in_pad (C i) hj⟩
  have hO : ∀ i j, i ≠ j → overlap (E i) (E j)+2 ≤ k := by
    intro i j hij
    have h := pad_overlap (C i) (C j) (hcore i).1 (hcore j).1 hk
    have h1 := hover i j hij
    have h2 := (hcore i).2.1
    have h3 := (hcore j).2.1
    change overlap (E i) (E j) ≤ _ at h
    omega
  refine ⟨E,hE,hCov,hO,?_,?_,by omega⟩
  · intro i j hij hs
    have hsub : E i ⊆ (E i).filter (fun x => (E j).contains x) := by
      intro x hx
      exact List.mem_filter.mpr ⟨hx,List.contains_iff_mem.mpr ((hs x).mp hx)⟩
    have h := (hE i).1.length_le_of_subset hsub
    change (E i).length ≤ overlap (E i) (E j) at h
    rw [(hE i).2] at h
    have h' := hO i j hij
    omega
  · intro i j hij hc
    have h := consecutive_overlap (E i) (E j) hc
    have h' := hO i j hij
    omega

-- Any two distinct vertices covered by an edge can be the endpoints of
-- a single ordered, duplicate-free k-window representing that edge.
theorem endpoint_window {n k : Nat} (C : Edge n) (x y : Fin n)
    (hC : C.Nodup) (hl : C.length = k) (hx : x ∈ C) (hy : y ∈ C) (hne : x ≠ y) :
    ∃ mid : Edge n, (x::(mid++[y])).Nodup ∧
      (x::(mid++[y])).length = k ∧ SameSet C (x::(mid++[y])) := by
  let M := (C.erase x).erase y
  have hM : M.Nodup := (hC.erase x).erase y
  have hy' : y ∈ C.erase x := (List.mem_erase_of_ne (Ne.symm hne)).mpr hy
  have hmem : ∀ a, a ∈ M ↔ a ≠ y ∧ a ≠ x ∧ a ∈ C := by
    intro a
    unfold M
    rw [(hC.erase x).mem_erase_iff, hC.mem_erase_iff]
  have hlen : M.length + 2 = k := by
    have h1 := List.length_erase_of_mem hx
    have h2 := List.length_erase_of_mem hy'
    have hpos : 0 < (C.erase x).length := List.length_pos_of_mem hy'
    unfold M
    omega
  refine ⟨M, ?_, ?_, ?_⟩
  · apply List.nodup_cons.mpr
    refine ⟨?_, ?_⟩
    · intro h
      rcases List.mem_append.mp h with h | h
      · exact ((hmem x).mp h).2.1 rfl
      · exact hne (by simpa using h)
    · apply List.nodup_append.mpr
      refine ⟨hM, by simp, ?_⟩
      intro a ha b hb
      have hb' : b = y := by simpa using hb
      subst b
      exact ((hmem a).mp ha).1
  · simp only [List.length_cons,List.length_append]
    omega
  · intro a
    simp only [List.mem_cons,List.mem_append,List.not_mem_nil,or_false,hmem]
    constructor
    · intro ha
      by_cases hax : a = x
      · exact Or.inl hax
      · by_cases hay : a = y
        · exact Or.inr (Or.inr hay)
        · exact Or.inr (Or.inl ⟨hay,hax,ha⟩)
    · rintro (rfl | h | rfl)
      · exact hx
      · exact h.2.2
      · exact hy

#print axioms endpoint_window
#print axioms padding_bridge
#print axioms no_single_closed_window
#print axioms pad_overlap

end Hypertree67
