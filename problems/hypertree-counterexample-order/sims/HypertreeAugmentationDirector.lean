import Std

namespace HypertreeAugmentationDirector

/-- The extra list assigned to an external line in a group.  The first
    slot carries the group vertex; the second carries at most one repair. -/
def extra {α : Type} {g r : Nat} (z : α) (targets : Fin r → α)
    (j : Fin g) : List α :=
  z :: (if h : j.val < r then [targets ⟨j.val,h⟩] else [])

theorem extra_len {α : Type} {g r : Nat} (z : α) (targets : Fin r → α)
    (j : Fin g) : (extra z targets j).length ≤ 2 := by
  unfold extra
  split <;> simp

theorem group_vertex {α : Type} {g r : Nat} (z : α) (targets : Fin r → α)
    (j : Fin g) : z ∈ extra z targets j := by
  simp [extra]

theorem repair_vertex {α : Type} {g r : Nat} (z : α) (targets : Fin r → α)
    (h : r ≤ g) (i : Fin r) :
    targets i ∈ extra z targets (⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ : Fin g) := by
  simp [extra, i.isLt]

/-- Distinct repair indices get distinct lines; there is no hidden matching
    assumption beyond capacity. -/
theorem repair_injective {g r : Nat} (h : r ≤ g) :
    Function.Injective (fun i : Fin r => (⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ : Fin g)) := by
  intro i j e
  apply Fin.ext
  exact congrArg (fun x : Fin g => x.val) e

/-- Every group target is paired with its group vertex on an explicit line. -/
theorem repair_pair {α : Type} {g r : Nat} (z : α) (targets : Fin r → α)
    (h : r ≤ g) (i : Fin r) :
    ∃ j : Fin g, z ∈ extra z targets j ∧ targets i ∈ extra z targets j := by
  let j : Fin g := ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩
  exact ⟨j, group_vertex z targets j, repair_vertex z targets h i⟩

/-- Global group repair bridge. A line belongs to at most one group: the
    owner map has a right inverse on each group line. The proof covers all
    old/old, old/new, and new/new pairs, not just numerical capacity. -/
theorem pair_cover_augmented {α : Type} {m t : Nat}
    (g r : Fin t → Nat) (z : Fin t → α) (targets : (i : Fin t) → Fin (r i) → α)
    (base : Fin m → α → Prop)
    (line : (i : Fin t) → Fin (g i) → Fin m)
    (owner : Fin m → Option (Sigma fun i : Fin t => Fin (g i)))
    (howner : ∀ i j, owner (line i j) = some ⟨i,j⟩)
    (capacity : ∀ i, r i ≤ g i)
    (old : α → Prop)
    (oldPair : ∀ x y, old x → old y → x ≠ y → ∃ j, base j x ∧ base j y)
    (oldNew : ∀ i x, old x →
      (∃ j, base (line i j) x) ∨ ∃ a : Fin (r i), targets i a = x)
    (newNew : ∀ i j : Fin t, i.val < j.val → ∃ a : Fin (r i), targets i a = z j) :
    let pad := fun j : Fin m => match owner j with
      | none => []
      | some p => extra (z p.1) (targets p.1) p.2
    let edge := fun j x => base j x ∨ x ∈ pad j
    (∀ j, (pad j).length ≤ 2) ∧
    (∀ x y, (old x ∨ ∃ i, z i = x) → (old y ∨ ∃ i, z i = y) →
      x ≠ y → ∃ j, edge j x ∧ edge j y) := by
  dsimp only
  constructor
  · intro j
    split
    · simp
    · apply extra_len
  · have oldnew : ∀ i x, old x → ∃ j,
        (base j x ∨ x ∈ (match owner j with | none => [] | some p => extra (z p.1) (targets p.1) p.2)) ∧
        (base j (z i) ∨ z i ∈ (match owner j with | none => [] | some p => extra (z p.1) (targets p.1) p.2)) := by
      intro i x hx
      rcases oldNew i x hx with ⟨j,hj⟩ | ⟨a,ha⟩
      · refine ⟨line i j, Or.inl hj, Or.inr ?_⟩
        rw [howner]
        exact group_vertex (z i) (targets i) j
      · obtain ⟨j,hz,ht⟩ := repair_pair (z i) (targets i) (capacity i) a
        refine ⟨line i j, Or.inr ?_, Or.inr ?_⟩
        · rw [howner, ←ha]
          exact ht
        · rw [howner]
          exact hz
    have newnew : ∀ i j, i.val < j.val → ∃ l,
        (base l (z i) ∨ z i ∈ (match owner l with | none => [] | some p => extra (z p.1) (targets p.1) p.2)) ∧
        (base l (z j) ∨ z j ∈ (match owner l with | none => [] | some p => extra (z p.1) (targets p.1) p.2)) := by
      intro i j h
      obtain ⟨a,ha⟩ := newNew i j h
      obtain ⟨l,hz,ht⟩ := repair_pair (z i) (targets i) (capacity i) a
      refine ⟨line i l, Or.inr ?_, Or.inr ?_⟩
      · rw [howner]
        exact hz
      · rw [howner, ←ha]
        exact ht
    intro x y hx hy hne
    rcases hx with hx | ⟨i,rfl⟩ <;> rcases hy with hy | ⟨j,rfl⟩
    · obtain ⟨l,hx',hy'⟩ := oldPair x y hx hy hne
      exact ⟨l,Or.inl hx',Or.inl hy'⟩
    · exact oldnew j x hx
    · obtain ⟨l,hy',hx'⟩ := oldnew i y hy
      exact ⟨l,hx',hy'⟩
    · by_cases h : i.val < j.val
      · exact newnew i j h
      · have h' : j.val < i.val := by
          by_cases hn : j.val < i.val
          · exact hn
          · exfalso
            have he : i = j := Fin.ext (by omega)
            exact hne (congrArg z he)
        obtain ⟨l,hy',hx'⟩ := newnew j i h'
        exact ⟨l,hx',hy'⟩

/-- Capacity arithmetic: a good group with at most H missing vertices has
    room for all marked copies, all missed vertices, and all later extras. -/
theorem capacity_arithmetic {g a H t0 t miss later : Nat}
    (h : 2*a + (t0-1) + H ≤ g) (ht : t ≤ t0) (hm : miss ≤ H)
    (hl : later < t) : 2*a + miss + later ≤ g := by omega

theorem edge_budget {q t : Nat} (ht : 2 ≤ t) :
    q*q+q+1+(q+1)+t ≥ (q*q+q+1)+(q+3) := by omega

theorem even_edge_budget {q t : Nat} (ht : 1 ≤ t) :
    q*q+q+1+(q+2)+t ≥ (q*q+q+1)+(q+3) := by omega

#print axioms extra_len
#print axioms repair_injective
#print axioms repair_pair
#print axioms pair_cover_augmented
#print axioms capacity_arithmetic
#print axioms edge_budget
#print axioms even_edge_budget

end HypertreeAugmentationDirector
