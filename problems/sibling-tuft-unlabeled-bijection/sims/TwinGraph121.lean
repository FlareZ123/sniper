import Std

/-! Graph-semantic and exceptional-state obligations of both twin/tuft
bijections.  Vertices are arbitrary types; no finite graph census. -/
namespace TwinGraph121

structure Graph (V : Type) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

namespace Graph
variable {V : Type} (G : Graph V)

def closed (x y : V) : Prop := x = y ∨ G.adj x y
def trueTwin (x y : V) : Prop := ∀ z, G.closed x z ↔ G.closed y z
def falseTwin (x y : V) : Prop := ∀ z, G.adj x z ↔ G.adj y z

theorem closed_refl (x : V) : G.closed x x := Or.inl rfl

theorem closed_symm {x y : V} (h : G.closed x y) : G.closed y x := by
  rcases h with h | h
  · exact Or.inl h.symm
  · exact Or.inr (G.symm h)

theorem closed_comm (x y : V) : G.closed x y ↔ G.closed y x :=
  ⟨G.closed_symm,G.closed_symm⟩

theorem true_refl (x : V) : G.trueTwin x x := fun _ => Iff.rfl

theorem true_symm {x y : V} (h : G.trueTwin x y) : G.trueTwin y x :=
  fun z => (h z).symm

theorem true_trans {x y z : V} (h : G.trueTwin x y) (k : G.trueTwin y z) :
    G.trueTwin x z := fun w => (h w).trans (k w)

theorem true_adj {x y : V} (h : G.trueTwin x y) (hne : x ≠ y) : G.adj x y := by
  rcases (h y).mpr (G.closed_refl y) with he | ha
  · exact False.elim (hne he)
  · exact ha

theorem false_nonadj {x y : V} (h : G.falseTwin x y) : ¬ G.adj x y := by
  intro ha
  exact G.loopless y ((h y).mp ha)

theorem true_external {x y z : V} (h : G.trueTwin x y)
    (hx : x ≠ z) (hy : y ≠ z) : G.adj x z ↔ G.adj y z := by
  simpa [closed,hx,hy] using h z

-- A vertex cannot belong to nontrivial twin classes of both kinds.
theorem twin_types_disjoint {x y z : V} (ht : G.trueTwin x y) (hx : x ≠ y)
    (hf : G.falseTwin x z) (hz : x ≠ z) : False := by
  have hxy := G.true_adj ht hx
  have hzy := (hf y).mp hxy
  have hyz := G.symm hzy
  have hclosed : G.closed x z := (ht z).mpr (Or.inr hyz)
  rcases hclosed with he | ha
  · exact hz he
  · exact G.false_nonadj hf ha

-- Pairwise uniform external adjacency of a class implies every permutation
-- within the class is interchangeable with respect to the outside.
theorem true_cross_uniform {x x' y y' : V} (hx : G.trueTwin x x')
    (hy : G.trueTwin y y') (hxy : x ≠ y) (hx'y : x' ≠ y) (hx'y' : x' ≠ y') :
    G.adj x y ↔ G.adj x' y' := by
  exact (G.true_external hx hxy hx'y).trans
    (Iff.trans ⟨G.symm,G.symm⟩
      (Iff.trans (G.true_external hy (Ne.symm hx'y) (Ne.symm hx'y')) ⟨G.symm,G.symm⟩))

def twinSetoid : Setoid V where
  r := G.trueTwin
  iseqv := ⟨G.true_refl,G.true_symm,G.true_trans⟩

abbrev Q := Quotient G.twinSetoid

def q (x : V) : G.Q := Quotient.mk _ x

theorem q_eq {x y : V} : G.q x = G.q y ↔ G.trueTwin x y :=
  ⟨fun h => Quotient.exact h, fun h => @Quotient.sound V G.twinSetoid x y h⟩

def qRel (x y : V) : Prop := ¬G.trueTwin x y ∧ G.closed x y

theorem qRel_congr (x y x' y' : V) (hx : G.trueTwin x x') (hy : G.trueTwin y y') :
    G.qRel x y = G.qRel x' y' := by
  apply propext
  have ht : G.trueTwin x y ↔ G.trueTwin x' y' :=
    ⟨fun h => G.true_trans (G.true_symm hx) (G.true_trans h hy),
     fun h => G.true_trans hx (G.true_trans h (G.true_symm hy))⟩
  have hc : G.closed x y ↔ G.closed x' y' :=
    (hx y).trans ((G.closed_comm x' y).trans ((hy x').trans (G.closed_comm y' x')))
  exact and_congr (not_congr ht) hc

def qAdj : G.Q → G.Q → Prop := Quotient.lift₂ G.qRel (G.qRel_congr)

def quotientGraph : Graph G.Q where
  adj := G.qAdj
  symm := by
    intro x y
    induction x,y using Quotient.inductionOn₂ with
    | _ a b =>
      intro h
      change G.qRel a b at h
      exact ⟨fun ht => h.1 (G.true_symm ht), G.closed_symm h.2⟩
  loopless := by
    intro x
    induction x using Quotient.inductionOn with
    | _ a =>
      intro h
      change G.qRel a a at h
      exact h.1 (G.true_refl a)

theorem q_closed (x y : V) : G.quotientGraph.closed (G.q x) (G.q y) ↔ G.closed x y := by
  change (G.q x = G.q y ∨ G.qRel x y) ↔ G.closed x y
  constructor
  · rintro (he | h)
    · exact ((G.q_eq.mp he) y).mpr (G.closed_refl y)
    · exact h.2
  · intro h
    classical
    by_cases ht : G.trueTwin x y
    · exact Or.inl (G.q_eq.mpr ht)
    · exact Or.inr ⟨ht,h⟩

-- Contracting maximal closed-neighborhood classes yields a graph with no
-- remaining distinct true twins, not just a graph with fewer vertices.
theorem quotient_twinfree (x y : G.Q) (ht : G.quotientGraph.trueTwin x y) : x = y := by
  induction x,y using Quotient.inductionOn₂ with
  | _ a b =>
    apply G.q_eq.mpr
    intro z
    exact (G.q_closed a z).symm.trans ((ht (G.q z)).trans (G.q_closed b z))

-- Expansion of each root to a nonempty clique or independent set, with
-- complete joins on root edges, as in the marked twin-block space.
variable (size : V → Nat) (clique : V → Prop)
abbrev EV := Sigma (fun v : V => Fin (size v))

def expansion : Graph (EV size) where
  adj x y := (x.1 = y.1 ∧ x ≠ y ∧ clique x.1) ∨ (x.1 ≠ y.1 ∧ G.adj x.1 y.1)
  symm := by
    intro x y h
    rcases h with ⟨he,hne,hc⟩ | ⟨hne,ha⟩
    · exact Or.inl ⟨he.symm,Ne.symm hne,he ▸ hc⟩
    · exact Or.inr ⟨Ne.symm hne,G.symm ha⟩
  loopless := by
    intro x h
    rcases h with h | h
    · exact h.2.1 rfl
    · exact h.1 rfl

theorem expand_cross (x y : EV size) (h : x.1 ≠ y.1) :
    (G.expansion size clique).adj x y ↔ G.adj x.1 y.1 := by
  change ((x.1=y.1 ∧ x≠y ∧ clique x.1) ∨ (x.1≠y.1 ∧ G.adj x.1 y.1)) ↔ _
  simp [h]

theorem clique_closed (x z : EV size) (hc : clique x.1) :
    (G.expansion size clique).closed x z ↔
    x.1 = z.1 ∨ G.adj x.1 z.1 := by
  change (x=z ∨ (x.1=z.1 ∧ x≠z ∧ clique x.1) ∨ (x.1≠z.1 ∧ G.adj x.1 z.1)) ↔ _
  classical
  by_cases he : x = z
  · subst z
    simp
  · by_cases hv : x.1 = z.1
    · simp [hv,he,show clique z.1 from hv ▸ hc]
    · simp [hv,he]

theorem clique_block_twins (x y : EV size) (h : x.1 = y.1) (hc : clique x.1) :
    (G.expansion size clique).trueTwin x y := by
  intro z
  rw [G.clique_closed size clique x z hc,G.clique_closed size clique y z (h ▸ hc),h]

theorem independent_block_twins (x y : EV size) (h : x.1 = y.1) (hc : ¬clique x.1) :
    (G.expansion size clique).falseTwin x y := by
  intro z
  change ((x.1=z.1 ∧ x≠z ∧ clique x.1) ∨ (x.1≠z.1 ∧ G.adj x.1 z.1)) ↔
    ((y.1=z.1 ∧ y≠z ∧ clique y.1) ∨ (y.1≠z.1 ∧ G.adj y.1 z.1))
  have hy : ¬clique y.1 := h ▸ hc
  simp [hy,h]

inductive Reach : V → V → Prop where
  | refl (x) : Reach x x
  | step {x y z} : G.adj x y → Reach y z → Reach x z

theorem Reach.trans {x y z : V} (h : G.Reach x y) (k : G.Reach y z) : G.Reach x z := by
  induction h with
  | refl => exact k
  | step e _ ih => exact Reach.step e (ih k)

def Connected : Prop := ∀ x y, G.Reach x y

def rep (pos : ∀ v, 0 < size v) (v : V) : EV size := ⟨v,⟨0,pos v⟩⟩

theorem rep_reach (pos : ∀ v, 0 < size v) {x y : V} (h : G.Reach x y) :
    (G.expansion size clique).Reach (rep size pos x) (rep size pos y) := by
  induction h with
  | refl => exact Reach.refl _
  | @step a b c e _ ih =>
    have hne : a ≠ b := fun he => G.loopless b (he ▸ e)
    apply Reach.step ((G.expand_cross size clique _ _ hne).mpr e) ih

theorem expansion_connected (pos : ∀ v, 0 < size v) (conn : G.Connected)
    (nbr : ∀ v, ∃ w, G.adj v w) : (G.expansion size clique).Connected := by
  intro x y
  obtain ⟨u,hu⟩ := nbr x.1
  obtain ⟨v,hv⟩ := nbr y.1
  have hx : x.1 ≠ u := fun h => G.loopless u (h ▸ hu)
  have hy : y.1 ≠ v := fun h => G.loopless v (h ▸ hv)
  have e1 : (G.expansion size clique).adj x (rep size pos u) :=
    (G.expand_cross size clique _ _ hx).mpr hu
  have e2 : (G.expansion size clique).adj (rep size pos v) y :=
    (G.expand_cross size clique _ _ (Ne.symm hy)).mpr (G.symm hv)
  exact Reach.step e1 ((G.rep_reach size clique pos (conn u v)).trans _
    (Reach.step e2 (Reach.refl y)))

end Graph

-- Deleting an isolated exceptional two-state component from a finite
-- alternating-path model preserves the domain of both involutions.
variable {A : Type}

def outsidePair (e s x : A) : Prop := x ≠ e ∧ x ≠ s

theorem pair_J_preserves (J : A → A) (inv : ∀ x, J (J x) = x)
    (e s : A) (he : J e = s) (hs : J s = e) (x : A) (h : outsidePair e s x) :
    outsidePair e s (J x) := by
  constructor
  · intro hx
    have hh := congrArg J hx
    rw [inv,he] at hh
    exact h.2 hh
  · intro hx
    have hh := congrArg J hx
    rw [inv,hs] at hh
    exact h.1 hh

theorem pair_K_preserves (K : A → A) (inv : ∀ x, K (K x) = x)
    (e s : A) (he : K e = e) (hs : K s = s) (x : A) (h : outsidePair e s x) :
    outsidePair e s (K x) := by
  constructor
  · intro hx
    have hh := congrArg K hx
    rw [inv,he] at hh
    exact h.1 hh
  · intro hx
    have hh := congrArg K hx
    rw [inv,hs] at hh
    exact h.2 hh

theorem single_preserves (F : A → A) (inv : ∀ x, F (F x) = x)
    (s x : A) (hs : F s = s) (hx : x ≠ s) : F x ≠ s := by
  intro he
  have h := congrArg F he
  rw [inv,hs] at h
  exact hx h

#print axioms Graph.twin_types_disjoint
#print axioms Graph.quotient_twinfree
#print axioms Graph.clique_block_twins
#print axioms Graph.independent_block_twins
#print axioms Graph.expansion_connected
#print axioms pair_J_preserves
#print axioms pair_K_preserves
#print axioms single_preserves
end TwinGraph121
