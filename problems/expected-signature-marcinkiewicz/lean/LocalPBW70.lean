import Std

namespace LocalPBW70

-- A primitive product with r factors can occupy at most r tensor slots.
-- An assignment records the slot chosen by every factor.
theorem occupied_slots_le (assignment : List Nat) (k : Nat)
    (covers : ∀ i, i < k → i ∈ assignment) : k ≤ assignment.length := by
  have sub : List.range k ⊆ assignment := by
    intro i hi
    exact covers i (List.mem_range.mp hi)
  simpa using List.Nodup.length_le_of_subset List.nodup_range sub

theorem reduced_coproduct_vanishes (assignment : List Nat) (r k : Nat)
    (hlen : assignment.length ≤ r) (hlarge : r < k) :
    ∃ i, i < k ∧ i ∉ assignment := by
  classical
  apply Classical.byContradiction
  intro hn
  have h : ∀ i, i < k → i ∈ assignment := by
    intro i hi
    apply Classical.byContradiction
    intro hni
    exact hn ⟨i, hi, hni⟩
  have hh := occupied_slots_le assignment k h
  omega

-- At the top PBW degree the only surviving assignments are bijections.
theorem perm_of_nodup_subset_same_length {reference assignment : List Nat}
    (hnd : reference.Nodup) (hsub : reference ⊆ assignment)
    (hlen : reference.length = assignment.length) : reference.Perm assignment := by
  induction reference generalizing assignment with
  | nil =>
    have he : assignment = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    simp [he]
  | cons a rest ih =>
    have ha : a ∈ assignment := hsub (by simp)
    have hr : rest.Nodup := (List.nodup_cons.mp hnd).2
    have hs : rest ⊆ assignment.erase a := by
      intro b hb
      have hne : b ≠ a := fun e => (List.nodup_cons.mp hnd).1 (e ▸ hb)
      exact (List.mem_erase_of_ne hne).2 (hsub (List.mem_cons_of_mem _ hb))
    have hl : rest.length = (assignment.erase a).length := by
      rw [List.length_erase_of_mem ha]
      simp only [List.length_cons] at hlen
      omega
    exact ((ih hr hs hl).cons a).trans (List.perm_cons_erase ha).symm

theorem top_assignment_is_permutation (assignment : List Nat) (r : Nat)
    (hlen : assignment.length = r) (covers : ∀ i, i < r → i ∈ assignment) :
    assignment.Perm (List.range r) := by
  apply List.Perm.symm
  apply perm_of_nodup_subset_same_length List.nodup_range
  · intro i hi
    exact covers i (List.mem_range.mp hi)
  · simp [hlen]

-- Tensor weights add across the occupied primitive slots.
theorem minimum_weight (m : Nat) (grades : List Nat)
    (h : ∀ j ∈ grades, m ≤ j) : m * grades.length ≤ grades.sum := by
  induction grades with
  | nil => simp
  | cons a rest ih =>
    have ha : m ≤ a := h a (by simp)
    have hr : ∀ j ∈ rest, m ≤ j := fun j hj => h j (List.mem_cons_of_mem _ hj)
    simp only [List.length_cons, Nat.mul_succ, List.sum_cons]
    have hh := ih hr
    omega

theorem minimum_weight_equality (m : Nat) (grades : List Nat)
    (h : ∀ j ∈ grades, m ≤ j) :
    grades.sum = m * grades.length ↔ ∀ j ∈ grades, j = m := by
  induction grades with
  | nil => simp
  | cons a rest ih =>
    have ha : m ≤ a := h a (by simp)
    have hr : ∀ j ∈ rest, m ≤ j := fun j hj => h j (List.mem_cons_of_mem _ hj)
    have hb := minimum_weight m rest hr
    simp only [List.length_cons, Nat.mul_succ, List.sum_cons]
    constructor
    · intro he j hj
      have h1 : a = m := by omega
      have h2 : rest.sum = m * rest.length := by omega
      rcases List.mem_cons.mp hj with e | e
      · exact e.trans h1
      · exact (ih hr).mp h2 j e
    · intro he
      have h1 : a = m := he a (by simp)
      have h2 : rest.sum = m * rest.length := (ih hr).mpr (fun j hj => he j (List.mem_cons_of_mem _ hj))
      omega

theorem impure_weight_gap (m : Nat) (grades : List Nat)
    (h : ∀ j ∈ grades, m ≤ j) (impure : ∃ j ∈ grades, j ≠ m) :
    m * grades.length + 1 ≤ grades.sum := by
  have h1 := minimum_weight m grades h
  have h2 : grades.sum ≠ m * grades.length := by
    intro he
    obtain ⟨j,hj,hne⟩ := impure
    exact hne ((minimum_weight_equality m grades h).mp he j hj)
  omega

-- An assignment of n word letters to k slots has exactly k^n choices.
def assignments (n k : Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | n+1 => (List.range k).flatMap (fun i => (assignments n k).map (i :: ·))

theorem constant_flatMap_length {α β : Type} (l : List α) (f : α → List β)
    (c : Nat) (h : ∀ a ∈ l, (f a).length = c) : (l.flatMap f).length = l.length * c := by
  induction l with
  | nil => simp
  | cons a rest ih =>
    have ha := h a (by simp)
    have hr : ∀ b ∈ rest, (f b).length = c := fun b hb => h b (List.mem_cons_of_mem _ hb)
    simp [List.flatMap_cons, ha, ih hr, Nat.succ_mul, Nat.add_comm]

theorem assignment_count (n k : Nat) : (assignments n k).length = k^n := by
  induction n with
  | zero => simp [assignments]
  | succ n ih =>
    rw [assignments, constant_flatMap_length (List.range k) _ (k^n)]
    · simp [Nat.pow_succ, Nat.mul_comm]
    · intro i hi
      simp [ih]

-- The enumeration is exactly the set of valid slot assignments.
theorem mem_assignments_iff (n k : Nat) (a : List Nat) :
    a ∈ assignments n k ↔ a.length = n ∧ ∀ i ∈ a, i < k := by
  induction n generalizing a with
  | zero =>
    cases a <;> simp [assignments]
  | succ n ih =>
    cases a with
    | nil => simp [assignments, List.mem_flatMap, List.mem_map]
    | cons x xs =>
      simp only [assignments, List.mem_flatMap, List.mem_range, List.mem_map,
        List.length_cons, Nat.succ.injEq, List.cons.injEq]
      constructor
      · rintro ⟨i, hi, b, hb, e1, e2⟩
        subst i
        subst b
        have hh := (ih xs).mp hb
        exact ⟨hh.1, fun j hj => by
          rcases List.mem_cons.mp hj with h | h
          · simpa [h] using hi
          · exact hh.2 j h⟩
      · intro hh
        exact ⟨x, hh.2 x (by simp), xs, (ih xs).mpr ⟨hh.1, fun j hj => hh.2 j (List.mem_cons_of_mem _ hj)⟩, rfl, rfl⟩

def occupied (k : Nat) (a : List Nat) : List Nat :=
  (List.range k).filter (fun i => a.contains i)

def reducedAssignments (n k : Nat) : List (List Nat) :=
  (assignments n k).filter (fun a => (List.range k).all (fun i => a.contains i))

theorem mem_reducedAssignments_iff (n k : Nat) (a : List Nat) :
    a ∈ reducedAssignments n k ↔ a.length = n ∧ (∀ i ∈ a, i < k) ∧ (∀ i, i < k → i ∈ a) := by
  simp [reducedAssignments, mem_assignments_iff, List.all_eq_true, List.mem_range, and_assoc]

theorem reducedAssignments_empty (n k : Nat) (h : n < k) :
    reducedAssignments n k = [] := by
  cases he : reducedAssignments n k with
  | nil => rfl
  | cons a rest =>
    have hm : a ∈ reducedAssignments n k := by rw [he]; simp
    have hh := (mem_reducedAssignments_iff n k a).mp hm
    have hb := occupied_slots_le a k hh.2.2
    omega

theorem top_reduced_assignment_perm (r : Nat) (a : List Nat) (h : a ∈ reducedAssignments r r) :
    a.Perm (List.range r) := by
  have hh := (mem_reducedAssignments_iff r r a).mp h
  exact top_assignment_is_permutation a r hh.1 hh.2.2

-- Relabelling by the occupied-slot list gives an exact inverse on each assignment.
theorem occupied_mem (k : Nat) (a : List Nat) (i : Nat) :
    i ∈ occupied k a ↔ i < k ∧ i ∈ a := by
  simp [occupied, List.mem_range]

theorem occupied_nodup (k : Nat) (a : List Nat) : (occupied k a).Nodup := by
  exact List.Sublist.nodup List.filter_sublist List.nodup_range

theorem occupied_length_le (k : Nat) (a : List Nat) : (occupied k a).length ≤ a.length := by
  apply List.Nodup.length_le_of_subset (occupied_nodup k a)
  intro i hi
  exact ((occupied_mem k a i).mp hi).2

def relabel (k : Nat) (a : List Nat) : List Nat :=
  a.map (fun i => (occupied k a).idxOf i)

theorem relabel_covers (k : Nat) (a : List Nat) (j : Nat) (hj : j < (occupied k a).length) :
    j ∈ relabel k a := by
  let x := (occupied k a)[j]
  have hx : x ∈ occupied k a := List.getElem_mem hj
  have hm := ((occupied_mem k a x).mp hx).2
  apply List.mem_map.mpr
  refine ⟨x, hm, ?_⟩
  exact (occupied_nodup k a).idxOf_getElem j hj

theorem relabel_reduced (k : Nat) (a : List Nat) (h : ∀ i ∈ a, i < k) :
    relabel k a ∈ reducedAssignments a.length (occupied k a).length := by
  apply (mem_reducedAssignments_iff _ _ _).mpr
  refine ⟨by simp [relabel], ?_, relabel_covers k a⟩
  intro j hj
  obtain ⟨i, hi, he⟩ := List.mem_map.mp hj
  rw [← he]
  exact List.idxOf_lt_length_of_mem ((occupied_mem k a i).mpr ⟨h i hi, hi⟩)

theorem relabel_inverse (k : Nat) (a : List Nat) (h : ∀ i ∈ a, i < k) :
    (relabel k a).map (fun j => (occupied k a)[j]?.getD 0) = a := by
  simp only [relabel, List.map_map]
  have he : ∀ i ∈ a, ((occupied k a)[(occupied k a).idxOf i]?.getD 0) = i := by
    intro i hi
    have hm := (occupied_mem k a i).mpr ⟨h i hi, hi⟩
    have hl := List.idxOf_lt_length_of_mem hm
    rw [List.getElem?_eq_getElem hl, List.getElem_idxOf hl]
    rfl
  exact List.map_congr_left he |>.trans (List.map_id a)

#print axioms occupied_slots_le
#print axioms reduced_coproduct_vanishes
#print axioms perm_of_nodup_subset_same_length
#print axioms top_assignment_is_permutation
#print axioms minimum_weight
#print axioms minimum_weight_equality
#print axioms impure_weight_gap
#print axioms constant_flatMap_length
#print axioms assignment_count

#print axioms mem_assignments_iff
#print axioms mem_reducedAssignments_iff
#print axioms reducedAssignments_empty
#print axioms top_reduced_assignment_perm
#print axioms occupied_mem
#print axioms occupied_nodup
#print axioms occupied_length_le
#print axioms relabel_covers
#print axioms relabel_reduced
#print axioms relabel_inverse

end LocalPBW70
