import Std

namespace SubcubicEntropyCritic

-- The three occupied vertices of each eligible binary fork are disjoint.
def triple {n : Nat} (l r : Fin n → Fin n) (v : Fin n) : List (Fin n) :=
  [v, l v, r v]

theorem triple_nodup {n : Nat} (P : Fin n → Prop) (l r : Fin n → Fin n)
    (v : Fin n) (hv : P v) (hl : ¬ P (l v)) (hr : ¬ P (r v))
    (hne : l v ≠ r v) : (triple l r v).Nodup := by
  have hvl : v ≠ l v := fun h => hl (h ▸ hv)
  have hvr : v ≠ r v := fun h => hr (h ▸ hv)
  simp [triple, hvl, hvr, hne]

theorem triples_disjoint {n : Nat} (P : Fin n → Prop)
    (parent l r : Fin n → Fin n) (v w : Fin n)
    (hv : P v) (hw : P w) (hvw : v ≠ w)
    (hl : ∀ a, P a → ¬ P (l a)) (hr : ∀ a, P a → ¬ P (r a))
    (hpl : ∀ a, P a → parent (l a) = a)
    (hpr : ∀ a, P a → parent (r a) = a) :
    ∀ a, a ∈ triple l r v → ∀ b, b ∈ triple l r w → a ≠ b := by
  intro a ha b hb hab
  subst b
  simp only [triple, List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with h | h | h <;> rcases hb with g | g | g
  · exact hvw (h.symm.trans g)
  · exact hl w hw (g ▸ (h ▸ hv : P a))
  · exact hr w hw (g ▸ (h ▸ hv : P a))
  · exact hl v hv (h ▸ (g ▸ hw : P a))
  · exact hvw ((hpl v hv).symm.trans ((congrArg parent (h.symm.trans g)).trans (hpl w hw)))
  · exact hvw ((hpl v hv).symm.trans ((congrArg parent (h.symm.trans g)).trans (hpr w hw)))
  · exact hr v hv (h ▸ (g ▸ hw : P a))
  · exact hvw ((hpr v hv).symm.trans ((congrArg parent (h.symm.trans g)).trans (hpl w hw)))
  · exact hvw ((hpr v hv).symm.trans ((congrArg parent (h.symm.trans g)).trans (hpr w hw)))

theorem length_triples {n : Nat} (l r : Fin n → Fin n) (xs : List (Fin n)) :
    (xs.flatMap (triple l r)).length = 3 * xs.length := by
  induction xs with
  | nil => simp
  | cons v vs ih =>
    rw [List.flatMap_cons, List.length_append, ih]
    simp [triple, Nat.mul_succ, Nat.add_comm]

theorem packing {n : Nat} (P : Fin n → Prop) (parent l r : Fin n → Fin n)
    (xs : List (Fin n)) (hx : xs.Nodup) (hP : ∀ v ∈ xs, P v)
    (hl : ∀ a, P a → ¬ P (l a)) (hr : ∀ a, P a → ¬ P (r a))
    (hpl : ∀ a, P a → parent (l a) = a)
    (hpr : ∀ a, P a → parent (r a) = a)
    (hne : ∀ a, P a → l a ≠ r a) : 3 * xs.length ≤ n := by
  have hpack : (xs.flatMap (triple l r)).Nodup := by
    induction xs with
    | nil => simp
    | cons v vs ih =>
      have hv : P v := hP v (by simp)
      have hd := List.nodup_cons.mp hx
      have htail : ∀ w ∈ vs, P w := fun w hw => hP w (by simp [hw])
      rw [List.flatMap_cons, List.nodup_append]
      refine ⟨triple_nodup P l r v hv (hl v hv) (hr v hv) (hne v hv), ih hd.2 htail, ?_⟩
      intro a ha b hb
      obtain ⟨w, hw, hbw⟩ := List.mem_flatMap.mp hb
      exact triples_disjoint P parent l r v w hv (htail w hw)
        (fun h => hd.1 (h ▸ hw)) hl hr hpl hpr a ha b hbw
  have hle := hpack.length_le_of_subset (l₂ := List.finRange n) (fun a _ => List.mem_finRange a)
  rw [length_triples, List.length_finRange] at hle
  exact hle

#print axioms triple_nodup
#print axioms triples_disjoint
#print axioms length_triples
#print axioms packing

end SubcubicEntropyCritic
