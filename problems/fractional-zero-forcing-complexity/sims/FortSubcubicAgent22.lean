import Std

/-! Kernel-checked local graph lemmas for the subcubic fractional-fort
realization. `FortRule` is the exact nonempty fort's local rule in a
simple undirected graph: each outside vertex adjacent to a selected
vertex has a second, distinct selected neighbor. Nonemptiness is
separate. `Small` is the necessary condition for weight < 1 when each
marked vertex has weight 1/2 and all remaining weights are nonnegative.
All lemmas are universal over the vertex type, not finite test cases. -/
namespace FortSubcubic22

variable {V : Type}

def FortRule (adj : V → V → Prop) (F : V → Prop) : Prop :=
  ∀ u v, ¬ F u → adj u v → F v → ∃ w, adj u w ∧ F w ∧ w ≠ v

def Small (mark F : V → Prop) : Prop :=
  ∀ u v, mark u → mark v → F u → F v → u = v

/-- A vertex with exactly one selected neighbor must itself be selected. -/
theorem force {adj : V → V → Prop} {F : V → Prop}
    (hf : FortRule adj F) {u v : V} (ha : adj u v) (hv : F v)
    (hu : ∀ w, adj u w → F w → w = v) : F u := by
  classical
  by_cases h : F u
  · exact h
  · obtain ⟨w, hw, hwf, hne⟩ := hf u v h ha hv
    exact False.elim (hne (hu w hw hwf))

/-- A rooted private tree attached by one edge to a checker.
Each of its two branch vertices has two distinct pendant leaves. -/
structure Shield (adj : V → V → Prop) (e : V) where
  p : V
  q : Bool → V
  leaf : Bool → Bool → V
  leaf_inj : ∀ {i j k l : Bool}, leaf i j = leaf k l → i = k ∧ j = l
  leaf_neighbors : ∀ i j x, adj (leaf i j) x ↔ x = q i
  q_neighbors : ∀ i x, adj (q i) x ↔ x = p ∨ ∃ j, x = leaf i j
  p_neighbors : ∀ x, adj p x ↔ x = e ∨ ∃ i, x = q i

/-- The selected checker, internal tree vertices, and all four leaves
are excluded from every fort of weight < 1 under the half-leaf cover.
No assumptions about the other neighbors of e are required. -/
theorem shield_exclusion {adj : V → V → Prop} {F mark : V → Prop}
    {e : V} (g : Shield adj e) (hf : FortRule adj F)
    (hs : Small mark F) (hm : ∀ i j, mark (g.leaf i j)) :
    ¬ F e ∧ ¬ F g.p ∧ (∀ i, ¬ F (g.q i)) ∧ ∀ i j, ¬ F (g.leaf i j) := by
  have hq : ∀ i, ¬ F (g.q i) := by
    intro i hi
    have hl : ∀ j, F (g.leaf i j) := by
      intro j
      apply force hf ((g.leaf_neighbors i j (g.q i)).2 rfl) hi
      intro w hw _
      exact (g.leaf_neighbors i j w).1 hw
    have he := hs (g.leaf i false) (g.leaf i true) (hm i false) (hm i true) (hl false) (hl true)
    have hb := (g.leaf_inj he).2
    cases hb
  have hp : ¬ F g.p := by
    intro hi
    have hleaf : ∀ i, ∃ j, F (g.leaf i j) := by
      intro i
      obtain ⟨w, hw, hwf, hne⟩ := hf (g.q i) g.p (hq i)
        ((g.q_neighbors i g.p).2 (Or.inl rfl)) hi
      rcases (g.q_neighbors i w).1 hw with h | ⟨j, h⟩
      · exact False.elim (hne h)
      · exact ⟨j, h ▸ hwf⟩
    obtain ⟨j, hj⟩ := hleaf false
    obtain ⟨k, hk⟩ := hleaf true
    have he := hs (g.leaf false j) (g.leaf true k) (hm false j) (hm true k) hj hk
    have hb := (g.leaf_inj he).1
    cases hb
  have he : ¬ F e := by
    intro hi
    apply hp
    apply force hf ((g.p_neighbors e).2 (Or.inl rfl)) hi
    intro w hw hwf
    rcases (g.p_neighbors w).1 hw with h | ⟨i, h⟩
    · exact h
    · exact False.elim (hq i (h ▸ hwf))
  refine ⟨he, hp, hq, ?_⟩
  intro i j hj
  apply hq i
  apply force hf ((g.q_neighbors i (g.leaf i j)).2 (Or.inr ⟨j, rfl⟩)) hj
  intro w hw hwf
  rcases (g.q_neighbors i w).1 hw with h | ⟨k, h⟩
  · exact False.elim (hp (h ▸ hwf))
  · exact hs w (g.leaf i j) (h.symm ▸ hm i k) (hm i j) hwf hj

/-- Both leaves of a branch constitute a fort (local rule), provided
these are private leaves, the graph is symmetric, and the leaves are
both adjacent to their parent. -/
theorem private_leaf_pair {adj : V → V → Prop} {q l r : V}
    (sym : ∀ u v, adj u v → adj v u) (hne : l ≠ r)
    (hl : ∀ x, adj l x ↔ x = q) (hr : ∀ x, adj r x ↔ x = q) :
    FortRule adj (fun x => x = l ∨ x = r) := by
  intro u v _ huv hv
  rcases hv with h | h
  · subst v
    have hq := (hl u).1 (sym u l huv)
    subst u
    exact ⟨r, sym r q ((hr q).2 rfl), Or.inr rfl, Ne.symm hne⟩
  · subst v
    have hq := (hr u).1 (sym u r huv)
    subst u
    exact ⟨l, sym l q ((hl q).2 rfl), Or.inl rfl, hne⟩

/-- A duplicate checker pair, without any leaf edges, is itself a fort. -/
theorem twin_pair {adj : V → V → Prop} {a b : V}
    (hne : a ≠ b) (ht : ∀ u, adj u a ↔ adj u b) :
    FortRule adj (fun x => x = a ∨ x = b) := by
  intro u v _ huv hv
  rcases hv with h | h
  · subst v
    exact ⟨b, (ht u).1 huv, Or.inr rfl, Ne.symm hne⟩
  · subst v
    exact ⟨a, (ht u).2 huv, Or.inl rfl, hne⟩

/-- A protected binary equality checker is absent from a small fort;
with its private root absent, exactly one selected terminal is impossible. -/
theorem equality_checker {adj : V → V → Prop} {F : V → Prop}
    {e p u v : V} (hf : FortRule adj F) (he : ¬ F e) (hp : ¬ F p)
    (hn : ∀ w, adj e w ↔ w = u ∨ w = v ∨ w = p) : F u ↔ F v := by
  constructor
  · intro hu
    obtain ⟨w, hw, hwf, hne⟩ := hf e u he ((hn u).2 (Or.inl rfl)) hu
    rcases (hn w).1 hw with h | h | h
    · exact False.elim (hne h)
    · exact h ▸ hwf
    · exact False.elim (hp (h ▸ hwf))
  · intro hv
    obtain ⟨w, hw, hwf, hne⟩ := hf e v he ((hn v).2 (Or.inr (Or.inl rfl))) hv
    rcases (hn w).1 hw with h | h | h
    · exact h ▸ hwf
    · exact False.elim (hne h)
    · exact False.elim (hp (h ▸ hwf))

/-- At a guarded port, its only possibly selected neighbor is the
terminal; hence it is also absent. -/
theorem port_exclusion {adj : V → V → Prop} {F : V → Prop}
    {e u : V} (hf : FortRule adj F) (he : ¬ F e) (ha : adj e u)
    (hn : ∀ w, adj e w → F w → w = u) : ¬ F u := by
  intro hu
  exact he (force hf ha hu hn)

/-- For twin ordinary checkers, a unique selected clone neighbor
forces both half-weight twins, impossible below cost 1. -/
theorem duplicate_check {adj : V → V → Prop} {F mark : V → Prop}
    {a b x : V} (hf : FortRule adj F) (hs : Small mark F)
    (hne : a ≠ b) (ma : mark a) (mb : mark b)
    (ha : adj a x) (hb : adj b x) (hx : F x)
    (hna : ∀ w, adj a w → F w → w = x)
    (hnb : ∀ w, adj b w → F w → w = x) : False := by
  exact hne (hs a b ma mb (force hf ha hx hna) (force hf hb hx hnb))

/-- If every possible selected neighbor of a clone is a marked checker,
then a selected adjacent checker in a small fort forces that clone. -/
theorem checker_forces_clone {adj : V → V → Prop} {F mark : V → Prop}
    {a x : V} (hf : FortRule adj F) (hs : Small mark F)
    (ma : mark a) (ha : adj x a) (hfa : F a)
    (hn : ∀ w, adj x w → F w → mark w) : F x := by
  apply force hf ha hfa
  intro w hw hfw
  exact hs w a (hn w hw hfw) ma hfw hfa

/-- Finite walk in the equality-link relation. -/
inductive LinkPath (R : V → V → Prop) : V → V → Prop where
  | refl (u : V) : LinkPath R u u
  | step {u v w : V} : R u v → LinkPath R v w → LinkPath R u w

/-- Equality propagates over an arbitrary finite equality walk. -/
theorem equality_path {F : V → Prop} {R : V → V → Prop}
    (h : ∀ u v, R u v → (F u ↔ F v)) {u v : V}
    (hc : LinkPath R u v) : F u ↔ F v := by
  induction hc with
  | refl => exact Iff.rfl
  | step hr _ ih => exact (h _ _ hr).trans ih

#print axioms force
#print axioms shield_exclusion
#print axioms private_leaf_pair
#print axioms twin_pair
#print axioms equality_checker
#print axioms port_exclusion
#print axioms duplicate_check
#print axioms checker_forces_clone
#print axioms equality_path

end FortSubcubic22
