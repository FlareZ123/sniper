import Std

namespace UnitCut66

/-- At most one element of a three-element index set satisfies P. -/
def One (P : Fin 3 → Prop) : Prop := ∀ i j, P i → P j → i = j

/-- Two singleton rejection tests with compatible indices merge to one. -/
theorem merge_one (P Q : Fin 3 → Prop) (hp : One P) (hq : One Q)
    (hc : ∀ i j, P i → Q j → i = j) : One (fun i => P i ∨ Q i) := by
  intro i j hi hj
  rcases hi with hi | hi <;> rcases hj with hj | hj
  · exact hp i j hi hj
  · exact hc i j hi hj
  · exact (hc j i hj hi).symm
  · exact hq i j hi hj

/-- Three candidates cannot be covered by two singleton rejection tests. -/
theorem avoid_two (P Q : Fin 3 → Prop) (hp : One P) (hq : One Q) :
    ∃ i, ¬ P i ∧ ¬ Q i := by
  classical
  by_cases he : ∃ i, ¬ P i ∧ ¬ Q i
  · exact he
  · have cover (i : Fin 3) : P i ∨ Q i := by
      by_cases hpi : P i
      · exact Or.inl hpi
      · by_cases hqi : Q i
        · exact Or.inr hqi
        · exact False.elim (he ⟨i, hpi, hqi⟩)
    rcases cover 0 with h0 | h0
    · have h1 : Q 1 := (cover 1).resolve_left (fun h => by
        have e := hp 0 1 h0 h
        omega)
      have h2 : Q 2 := (cover 2).resolve_left (fun h => by
        have e := hp 0 2 h0 h
        omega)
      have e := hq 1 2 h1 h2
      omega
    · have h1 : P 1 := (cover 1).resolve_right (fun h => by
        have e := hq 0 1 h0 h
        omega)
      have h2 : P 2 := (cover 2).resolve_right (fun h => by
        have e := hq 0 2 h0 h
        omega)
      have e := hp 1 2 h1 h2
      omega

/-- The two relevant consequences of sparse-paving triple packing. -/
structure Packing (α : Type) where
  bad : α → α → α → Prop
  sym : ∀ {a b c}, bad a b c → bad a c b
  unique : ∀ {a b c d}, bad a b c → bad a b d → c = d

/-- The replacement of slot i by b is rejected. -/
def rejects {α : Type} (M : Packing α) (b : α) (r : Fin 3 → α)
    (i : Fin 3) : Prop :=
  ∃ j k : Fin 3, j ≠ i ∧ k ≠ i ∧ j ≠ k ∧ M.bad b (r j) (r k)

/-- Either retained index may be listed first in a rejected triple. -/
theorem rejects_at {α : Type} (M : Packing α) (b : α) (r : Fin 3 → α)
    {i t : Fin 3} (h : rejects M b r i) (ht : t ≠ i) :
    ∃ u : Fin 3, u ≠ i ∧ u ≠ t ∧ M.bad b (r t) (r u) := by
  obtain ⟨j, k, hj, hk, hjk, hb⟩ := h
  have hcases : t = j ∨ t = k := by omega
  rcases hcases with hcases | hcases
  · subst t
    exact ⟨k, hk, Ne.symm hjk, hb⟩
  · subst t
    exact ⟨j, hj, hjk, M.sym hb⟩

/-- A new label is rejected at at most one slot of a three-set. -/
theorem rejects_one {α : Type} (M : Packing α) (b : α) (r : Fin 3 → α)
    (hinj : Function.Injective r) : One (rejects M b r) := by
  intro i j hi hj
  by_cases he : i = j
  · exact he
  · obtain ⟨u, hui, huj, _⟩ := rejects_at M b r hi (Ne.symm he)
    obtain ⟨v, hvi, hvu, hv⟩ := rejects_at M b r hi hui
    obtain ⟨w, hwj, hwu, hw⟩ := rejects_at M b r hj huj
    have ev : v = j := by omega
    have ew : w = i := by omega
    rw [ev] at hv
    rw [ew] at hw
    exact (hinj (M.unique hv hw)).symm

/-- A fixed pair rejects at most one of three distinct labels. -/
theorem pair_one {α : Type} (M : Packing α) (b c : α) (r : Fin 3 → α)
    (hinj : Function.Injective r) : One (fun i => M.bad b c (r i)) := by
  intro i j hi hj
  exact hinj (M.unique hi hj)

/-- If c is absent from the donor, the two b-rejection indices coincide.
This is the key cross-packing argument in co-occurring-label preparation. -/
theorem cross_reject {α : Type} (M : Packing α) (b c : α) (r : Fin 3 → α)
    (hc : ∀ i, c ≠ r i) (i j : Fin 3)
    (hi : rejects M b r i) (hj : M.bad b c (r j)) : i = j := by
  by_cases he : i = j
  · exact he
  · obtain ⟨u, _, _, hu⟩ := rejects_at M b r hi (Ne.symm he)
    exact False.elim (hc u (M.unique (M.sym hj) hu))

/-- In a donor disjoint from a,b,c there is a literal slot which accepts
both a and b, and whose outgoing label is accepted by the pair b,c. -/
theorem cooccur_choice {α : Type} (M : Packing α) (a b c : α)
    (r : Fin 3 → α) (hinj : Function.Injective r) (hc : ∀ i, c ≠ r i) :
    ∃ i, ¬ rejects M a r i ∧ ¬ rejects M b r i ∧ ¬ M.bad b c (r i) := by
  have hp := rejects_one M a r hinj
  have hq := merge_one (rejects M b r) (fun i => M.bad b c (r i))
    (rejects_one M b r hinj) (pair_one M b c r hinj) (cross_reject M b c r hc)
  obtain ⟨i, hi, hj⟩ := avoid_two _ _ hp hq
  exact ⟨i, hi, fun h => hj (Or.inl h), fun h => hj (Or.inr h)⟩

/-- A forbidden triple contributes at most two labels per basis. -/
theorem saturated_impossible (n source target : Nat)
    (hs : source = 2*n) (ht : target = source + 1) (hc : target ≤ 2*n) : False := by
  omega

/-- In the sole co-occurring row case, if all rows contain c, the
multiplicity-two cap and target b count force exactly two rows. -/
theorem cooccur_two_rows (n c : Nat) (hn : 2 ≤ n) (hc : c ≤ 2)
    (hall : n ≤ c) : n = 2 := by
  omega

/-- One-sided preparation, a single cross exchange, and two local sharp
bounds fit the global sharp budget. -/
theorem glue_budget (s t p q x y : Nat) (hs : 1 ≤ s) (ht : 1 ≤ t)
    (hp : p ≤ 1) (hq : q ≤ 1) (hx : x ≤ 3*(s-1)) (hy : y ≤ 3*(t-1)) :
    p+q+1+x+y ≤ 3*(s+t-1) := by
  omega

#print axioms merge_one
#print axioms avoid_two
#print axioms rejects_at
#print axioms rejects_one
#print axioms pair_one
#print axioms cross_reject
#print axioms cooccur_choice
#print axioms saturated_impossible
#print axioms cooccur_two_rows
#print axioms glue_budget

end UnitCut66
