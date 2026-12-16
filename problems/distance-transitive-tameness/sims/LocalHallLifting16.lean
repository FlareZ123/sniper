import Std

namespace LocalHallLifting

/-- Counting a disjoint union of two predicates on an edge multiset. -/
theorem countP_or_disjoint {E : Type} (es : List E) (p q : E → Bool)
    (h : ∀ e ∈ es, ¬ (p e = true ∧ q e = true)) :
    es.countP (fun e => p e || q e) = es.countP p + es.countP q := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := h e (by simp)
    have ht : ∀ a ∈ es, ¬ (p a = true ∧ q a = true) := by
      intro a ha
      exact h a (by simp [ha])
    simp only [List.countP_cons, ih ht]
    cases hp : p e <;> cases hq : q e <;> simp_all <;> omega

/-- If all vertices in a duplicate-free list have degree c, then the total
    multiplicity of the edges with endpoints in that list is c times its size. -/
theorem countP_members_regular {E V : Type} [BEq V] [LawfulBEq V]
    (es : List E) (proj : E → V) (vs : List V) (c : Nat)
    (nd : vs.Nodup)
    (reg : ∀ v ∈ vs, es.countP (fun e => proj e == v) = c) :
    es.countP (fun e => vs.contains (proj e)) = c * vs.length := by
  induction vs with
  | nil => simp
  | cons v vs ih =>
    have hv : v ∉ vs := (List.nodup_cons.mp nd).1
    have hn : vs.Nodup := (List.nodup_cons.mp nd).2
    have hr : ∀ w ∈ vs, es.countP (fun e => proj e == w) = c := by
      intro w hw
      exact reg w (by simp [hw])
    have hh : ∀ e ∈ es, ¬ ((proj e == v) = true ∧ vs.contains (proj e) = true) := by
      intro e he both
      have eq : proj e = v := beq_iff_eq.mp both.1
      exact hv (eq ▸ List.contains_iff_mem.mp both.2)
    have heq : es.countP (fun e => (v :: vs).contains (proj e)) =
        es.countP (fun e => (proj e == v) || vs.contains (proj e)) := by
      apply List.countP_congr
      intro e he
      rw [List.contains_cons]
    rw [heq, countP_or_disjoint es _ _ hh, reg v (by simp), ih hn hr]
    simp [Nat.mul_succ, Nat.add_comm]

/-- Hall's inequality for the support of a regular bipartite multigraph.
    Edge list multiplicities are unrestricted.  The lists S and T represent
    a subset of the left vertices and a superset of its right neighbors. -/
theorem regular_support_hall {L R : Type} [BEq L] [LawfulBEq L]
    [BEq R] [LawfulBEq R] (es : List (L × R)) (S : List L) (T : List R)
    (c : Nat) (hc : 0 < c) (hs : S.Nodup) (ht : T.Nodup)
    (hl : ∀ v ∈ S, es.countP (fun e => e.1 == v) = c)
    (hr : ∀ v ∈ T, es.countP (fun e => e.2 == v) = c)
    (closed : ∀ e ∈ es, e.1 ∈ S → e.2 ∈ T) : S.length ≤ T.length := by
  have h := List.countP_mono_left (l := es)
    (p := fun e => S.contains e.1) (q := fun e => T.contains e.2)
    (by intro e he hS; exact List.contains_iff_mem.mpr (closed e he (List.contains_iff_mem.mp hS)))
  rw [countP_members_regular es Prod.fst S c hs hl,
      countP_members_regular es Prod.snd T c ht hr] at h
  exact Nat.le_of_mul_le_mul_left h hc

/-- The arithmetic core of the local completion: each missing incidence
    contributes exactly one duplicate of an existing edge. -/
theorem complete_degree (c d : Nat) (h : d ≤ c) : c - d + d = c := Nat.sub_add_cancel h

/-- All added edges already belong to the original support.  If the added
    incidence counts compensate the missing degrees, the original support
    satisfies Hall's inequality. -/
theorem completed_support_hall {L R : Type} [BEq L] [LawfulBEq L]
    [BEq R] [LawfulBEq R] (es repair : List (L × R)) (S : List L) (T : List R)
    (c : Nat) (hc : 0 < c) (hs : S.Nodup) (ht : T.Nodup)
    (hl : ∀ v ∈ S, repair.countP (fun e => e.1 == v) ≤ c ∧
      es.countP (fun e => e.1 == v) = c - repair.countP (fun e => e.1 == v))
    (hr : ∀ v ∈ T, repair.countP (fun e => e.2 == v) ≤ c ∧
      es.countP (fun e => e.2 == v) = c - repair.countP (fun e => e.2 == v))
    (support : ∀ e ∈ repair, e ∈ es)
    (closed : ∀ e ∈ es, e.1 ∈ S → e.2 ∈ T) : S.length ≤ T.length := by
  apply regular_support_hall (es ++ repair) S T c hc hs ht
  · intro v hv
    rw [List.countP_append, (hl v hv).2, complete_degree c _ (hl v hv).1]
  · intro v hv
    rw [List.countP_append, (hr v hv).2, complete_degree c _ (hr v hv).1]
  · intro e he hS
    rcases List.mem_append.mp he with he | he
    · exact closed e he hS
    · exact closed e (support e he) hS

/-- The same argument for a list of repair matchings; each local matching
    can contribute repeated copies of an edge already in the support. -/
theorem local_repairs_hall {L R : Type} [BEq L] [LawfulBEq L]
    [BEq R] [LawfulBEq R] (es : List (L × R)) (repairs : List (List (L × R)))
    (S : List L) (T : List R) (c : Nat) (hc : 0 < c) (hs : S.Nodup) (ht : T.Nodup)
    (hl : ∀ v ∈ S, (repairs.map (fun m => m.countP (fun e => e.1 == v))).sum ≤ c ∧
      es.countP (fun e => e.1 == v) = c - (repairs.map (fun m => m.countP (fun e => e.1 == v))).sum)
    (hr : ∀ v ∈ T, (repairs.map (fun m => m.countP (fun e => e.2 == v))).sum ≤ c ∧
      es.countP (fun e => e.2 == v) = c - (repairs.map (fun m => m.countP (fun e => e.2 == v))).sum)
    (support : ∀ m ∈ repairs, ∀ e ∈ m, e ∈ es)
    (closed : ∀ e ∈ es, e.1 ∈ S → e.2 ∈ T) : S.length ≤ T.length := by
  apply completed_support_hall es repairs.flatten S T c hc hs ht
  · intro v hv
    simpa [List.countP_flatten] using hl v hv
  · intro v hv
    simpa [List.countP_flatten] using hr v hv
  · intro e he
    rcases List.mem_flatten.mp he with ⟨m, hm, he⟩
    exact support m hm e he
  · exact closed

#print axioms completed_support_hall
#print axioms local_repairs_hall
#print axioms countP_or_disjoint
#print axioms countP_members_regular
#print axioms regular_support_hall
#print axioms complete_degree

end LocalHallLifting
