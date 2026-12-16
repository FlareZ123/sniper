import Std

namespace TwinSaturation48

universe u v w z

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {a b}, adj a b → adj b a
  loopless : ∀ a, ¬ adj a a

structure Emb {V : Type u} {W : Type v} (H : Graph V) (G : Graph W) where
  fn : V → W
  inj : ∀ {a b}, fn a = fn b → a = b
  adj_iff : ∀ a b, H.adj a b ↔ G.adj (fn a) (fn b)

/-- The nontrivial colored twin relation. -/
def CTwin {V : Type u} (H : Graph V) (c : Bool) (a b : V) : Prop :=
  a ≠ b ∧ (H.adj a b ↔ c = true) ∧
  ∀ x, x ≠ a → x ≠ b → (H.adj a x ↔ H.adj b x)

/-- A homogeneous fiber map, permitting singleton root/protected fibers and
    arbitrary nonempty or empty fibers. Colors may vary by base vertex. -/
structure Fibers {V : Type u} {W : Type v} (G : Graph V) (J : Graph W) where
  p : V → W
  color : W → Bool
  cross : ∀ a b, p a ≠ p b → (G.adj a b ↔ J.adj (p a) (p b))
  same : ∀ a b, a ≠ b → p a = p b → (G.adj a b ↔ color (p a) = true)

theorem collision_is_colored_twin {U : Type u} {V : Type v} {W : Type w}
    {H : Graph U} {G : Graph V} {J : Graph W} (e : Emb H G) (q : Fibers G J)
    {a b : U} (hab : a ≠ b) (h : q.p (e.fn a) = q.p (e.fn b)) :
    CTwin H (q.color (q.p (e.fn a))) a b := by
  refine ⟨hab, (e.adj_iff a b).trans (q.same _ _ (fun h' => hab (e.inj h')) h), ?_⟩
  intro x hxa hxb
  have hax : e.fn a ≠ e.fn x := fun he => hxa (e.inj he).symm
  have hbx : e.fn b ≠ e.fn x := fun he => hxb (e.inj he).symm
  by_cases hx : q.p (e.fn a) = q.p (e.fn x)
  · have hy : q.p (e.fn b) = q.p (e.fn x) := h.symm.trans hx
    have ha := q.same _ _ hax hx
    have hb := q.same _ _ hbx hy
    rw [← h] at hb
    exact (e.adj_iff a x).trans (ha.trans (hb.symm.trans (e.adj_iff b x).symm))
  · have hy : q.p (e.fn b) ≠ q.p (e.fn x) := fun he => hx (h.trans he)
    have ha := q.cross _ _ hx
    have hb := q.cross _ _ hy
    rw [← h] at hb
    exact (e.adj_iff a x).trans (ha.trans (hb.symm.trans (e.adj_iff b x).symm))

/-- If H admits a self-copy transverse to every allowed colored twin pair,
    an embedding into an expansion projects to an embedding into its base. -/
theorem project_transversal_copy {U : Type u} {V : Type v} {W : Type w}
    {H : Graph U} {G : Graph V} {J : Graph W} (e : Emb H G) (q : Fibers G J)
    (s : Emb H H)
    (avoid : ∀ a b, a ≠ b → ¬ CTwin H (q.color (q.p (e.fn (s.fn a)))) (s.fn a) (s.fn b)) :
    Nonempty (Emb H J) := by
  have hi : ∀ a b, a ≠ b → q.p (e.fn (s.fn a)) ≠ q.p (e.fn (s.fn b)) := by
    intro a b hab he
    exact avoid a b hab (collision_is_colored_twin e q (fun h => hab (s.inj h)) he)
  refine ⟨⟨fun a => q.p (e.fn (s.fn a)), ?_, ?_⟩⟩
  · intro a b h
    exact Classical.byContradiction (fun hn => hi a b hn h)
  · intro a b
    by_cases hab : a = b
    · subst b
      exact ⟨fun ha => False.elim (H.loopless a ha), fun hj => False.elim (J.loopless _ hj)⟩
    · exact (s.adj_iff a b).trans ((e.adj_iff _ _).trans (q.cross _ _ (hi a b hab)))

theorem uniform_blowup_preserves_free {U : Type u} {V : Type v} {W : Type w}
    {H : Graph U} {G : Graph V} {J : Graph W} (q : Fibers G J) (c : Bool)
    (hc : ∀ x, q.color x = c) (s : Emb H H)
    (avoid : ∀ a b, a ≠ b → ¬ CTwin H c (s.fn a) (s.fn b))
    (free : ¬ Nonempty (Emb H J)) : ¬ Nonempty (Emb H G) := by
  intro ⟨e⟩
  apply free
  apply project_transversal_copy e q s
  intro a b hab ht
  rw [hc] at ht
  exact avoid a b hab ht

theorem mixed_blowup_preserves_free {U : Type u} {V : Type v} {W : Type w}
    {H : Graph U} {G : Graph V} {J : Graph W} (q : Fibers G J) (s : Emb H H)
    (avoid : ∀ c a b, a ≠ b → ¬ CTwin H c (s.fn a) (s.fn b))
    (free : ¬ Nonempty (Emb H J)) : ¬ Nonempty (Emb H G) := by
  intro ⟨e⟩
  apply free
  exact project_transversal_copy e q s (fun a b hab => avoid _ a b hab)

/-- An incompatible pair in the branching chart has no common nonneighbor
    outside the jointly compatible vertices. -/
theorem common_nonneighbor_compatible {V : Type u} (G : Graph V)
    (compat : V → V → Prop) (edge : ∀ a b, ¬ compat a b → G.adj a b)
    {a b x : V} (ha : ¬ G.adj a x) (hb : ¬ G.adj b x) :
    compat a x ∧ compat b x := by
  constructor
  · exact Classical.byContradiction (fun h => ha (edge a x h))
  · exact Classical.byContradiction (fun h => hb (edge b x h))

/-- The common triple makes local container membership global even when an
    infinite graph has no latest attachment stage. -/
theorem common_triple_container {V : Type u} {I : Type v}
    (inside : I → V → Prop) (a b c : V)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (small : ∀ i j x y z, x ≠ y → x ≠ z → y ≠ z →
      inside i x → inside i y → inside i z →
      inside j x → inside j y → inside j z → i = j)
    (hull : ∀ x, ∃ i, inside i a ∧ inside i b ∧ inside i c ∧ inside i x) :
    ∃ i, ∀ x, inside i x := by
  obtain ⟨i, ia, ib, ic, _⟩ := hull a
  refine ⟨i, ?_⟩
  intro x
  obtain ⟨j, ja, jb, jc, jx⟩ := hull x
  have h := small i j a b c hab hac hbc ia ib ic ja jb jc
  simpa [h] using jx

#print axioms collision_is_colored_twin
#print axioms project_transversal_copy
#print axioms uniform_blowup_preserves_free
#print axioms mixed_blowup_preserves_free
#print axioms common_nonneighbor_compatible
#print axioms common_triple_container

end TwinSaturation48
