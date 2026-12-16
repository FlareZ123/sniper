import Std

/-! Physical-arc projection lemma for the cyclic input adapter.
    Edge labels are separate from endpoint pairs, so parallel input arcs are permitted.
    A selected reversed interface ends in a sink; the projection therefore uses only
    forward selected interfaces.  Residual connectivity uses a different edge set.
    No finiteness hypothesis is required for this direction. -/
namespace PhysicalProjectionAgent3
universe u v w x

structure Graph (V : Type u) (E : Type v) where
  tail : E → V
  head : E → V

def Graph.dir {V : Type u} {E : Type v} (G : Graph V E) (B : E → Prop)
    (a b : V) : Prop := ∃ e, B e ∧ G.tail e = a ∧ G.head e = b

def Graph.weak {V : Type u} {E : Type v} (G : Graph V E) (B : E → Prop)
    (a b : V) : Prop := ∃ e, B e ∧
      ((G.tail e = a ∧ G.head e = b) ∨ (G.tail e = b ∧ G.head e = a))

inductive Reach {V : Type u} (R : V → V → Prop) (s : V) : V → Prop
  | refl : Reach R s s
  | step {a b} : Reach R s a → R a b → Reach R s b

theorem Reach.mono {V : Type u} {R S : V → V → Prop} {s t : V}
    (h : Reach R s t) (hRS : ∀ a b, R a b → S a b) : Reach S s t := by
  induction h with
  | refl => exact .refl
  | step h₁ h₂ ih => exact .step ih (hRS _ _ h₂)

inductive Walk {V : Type u} (R : V → V → Prop) (s : V) : Nat → V → Prop
  | nil : Walk R s 0 s
  | snoc {n a b} : Walk R s n a → R a b → Walk R s (n+1) b

theorem Reach.hasLength {V : Type u} {R : V → V → Prop} {s t : V}
    (h : Reach R s t) : ∃ n, Walk R s n t := by
  induction h with
  | refl => exact ⟨0, .nil⟩
  | step h₁ h₂ ih =>
    obtain ⟨n, hw⟩ := ih
    exact ⟨n+1, .snoc hw h₂⟩

theorem Walk.last {V : Type u} {R : V → V → Prop} {s t : V} {n : Nat}
    (h : Walk R s n t) (hne : t ≠ s) :
    ∃ m a, n = m+1 ∧ Walk R s m a ∧ R a t := by
  cases h with
  | nil => exact False.elim (hne rfl)
  | snoc h₁ h₂ => exact ⟨_, _, rfl, h₁, h₂⟩

theorem minimalNat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, m < n → ¬ P m := by
  classical
  obtain ⟨n, hn⟩ := h
  suffices hh : ∀ k, P k → ∃ j, P j ∧ ∀ m, m < j → ¬ P m by
    exact hh n hn
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk
    by_cases hm : ∃ m, m < k ∧ P m
    · obtain ⟨m, hmk, hp⟩ := hm
      exact ih m hmk hp
    · exact ⟨k, hk, fun m hmk hp => hm ⟨m, hmk, hp⟩⟩

def Graph.branching {V : Type u} {E : Type v} (G : Graph V E)
    (s : V) (T : E → Prop) : Prop :=
  (∀ e, T e → G.head e ≠ s) ∧
  (∀ a, a ≠ s → ∃ e, T e ∧ G.head e = a ∧
    ∀ f, T f → G.head f = a → f = e) ∧
  (∀ a, Reach (G.dir T) s a)

def Graph.nonseparating {V : Type u} {E : Type v} (G : Graph V E)
    (s : V) (T : E → Prop) : Prop :=
  G.branching s T ∧ ∀ a, Reach (G.weak (fun e => ¬ T e)) s a

/-- A spanning reachable directed arc set has a branching subfamily; physical
    arc uniqueness, not just predecessor-vertex uniqueness, is established. -/
theorem extractBranching {V : Type u} {E : Type v} (G : Graph V E)
    (s : V) (F : E → Prop) (hReach : ∀ a, Reach (G.dir F) s a) :
    ∃ T : E → Prop, (∀ e, T e → F e) ∧ G.branching s T := by
  classical
  have hm : ∀ a, ∃ n, Walk (G.dir F) s n a ∧
      ∀ m, m < n → ¬ Walk (G.dir F) s m a := fun a =>
    minimalNat (fun n => Walk (G.dir F) s n a) (hReach a).hasLength
  let d : V → Nat := fun a => Classical.choose (hm a)
  have hd : ∀ a, Walk (G.dir F) s (d a) a :=
    fun a => (Classical.choose_spec (hm a)).1
  have hmin : ∀ a n, Walk (G.dir F) s n a → d a ≤ n := by
    intro a n hn
    by_cases hlt : n < d a
    · exact False.elim ((Classical.choose_spec (hm a)).2 n hlt hn)
    · omega
  have hp : ∀ a, a ≠ s → ∃ e, F e ∧ G.head e = a ∧ d (G.tail e) < d a := by
    intro a ha
    obtain ⟨n, b, heq, hw, hArc⟩ := (hd a).last ha
    obtain ⟨e, hF, ht, hh⟩ := hArc
    refine ⟨e, hF, hh, ?_⟩
    rw [ht, heq]
    have hb := hmin b n hw
    omega
  let p : (a : V) → a ≠ s → E := fun a ha => Classical.choose (hp a ha)
  have hps : ∀ a (ha : a ≠ s), F (p a ha) ∧ G.head (p a ha) = a ∧
      d (G.tail (p a ha)) < d a := fun a ha => Classical.choose_spec (hp a ha)
  let T : E → Prop := fun e => ∃ a, ∃ ha : a ≠ s, p a ha = e
  refine ⟨T, ?_, ?_, ?_, ?_⟩
  · intro e he
    obtain ⟨a, ha, rfl⟩ := he
    exact (hps a ha).1
  · intro e he
    obtain ⟨a, ha, rfl⟩ := he
    simpa [(hps a ha).2.1] using ha
  · intro a ha
    refine ⟨p a ha, ⟨a, ha, rfl⟩, (hps a ha).2.1, ?_⟩
    intro f hf hhead
    obtain ⟨b, hb, rfl⟩ := hf
    have heq : b = a := (hps b hb).2.1.symm.trans hhead
    subst b
    rfl
  · have aux : ∀ n a, d a = n → Reach (G.dir T) s a := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro a heq
        by_cases ha : a = s
        · subst a; exact .refl
        · let e := p a ha
          have hlt : d (G.tail e) < n := by
            rw [← heq]
            exact (hps a ha).2.2
          exact .step (ih _ hlt _ rfl) ⟨e, ⟨a, ha, rfl⟩, rfl, (hps a ha).2.1⟩
    exact fun a => aux (d a) a rfl

/-- Every inter-fiber physical edge is one of the source-arc interfaces.
    Each interface may point forward or backward. A backward interface ends at
    an output port having no outgoing edge in the *full* completion.
    The representative of each fiber is a terminal rather than an output port.
    No connectedness assumption is made about fibers in the reverse direction. -/
structure Projection {V : Type u} {E : Type v} {U : Type w} {I : Type x}
    (G : Graph V E) (D : Graph U I) where
  fiber : V → U
  rep : U → V
  iface : I → E
  port : I → V
  terminal : I → V
  forward : I → Bool
  rep_fiber : ∀ a, fiber (rep a) = a
  rep_not_port : ∀ a i, rep a ≠ port i
  port_fiber : ∀ i, fiber (port i) = D.tail i
  terminal_fiber : ∀ i, fiber (terminal i) = D.head i
  forward_tail : ∀ i, forward i = true → G.tail (iface i) = port i
  forward_head : ∀ i, forward i = true → G.head (iface i) = terminal i
  reverse_tail : ∀ i, forward i = false → G.tail (iface i) = terminal i
  reverse_head : ∀ i, forward i = false → G.head (iface i) = port i
  reverse_sink : ∀ i, forward i = false → ∀ e, G.tail e ≠ port i
  crossing : ∀ e, fiber (G.tail e) ≠ fiber (G.head e) → ∃ i, iface i = e
  iface_injective : ∀ i j, iface i = iface j → i = j

variable {V : Type u} {E : Type v} {U : Type w} {I : Type x}
variable {G : Graph V E} {D : Graph U I}

def Projection.forwardSet (P : Projection G D) (B : E → Prop) (i : I) : Prop :=
  B (P.iface i) ∧ P.forward i = true

def Projection.bad (P : Projection G D) (a : V) : Prop :=
  ∃ i, P.forward i = false ∧ a = P.port i

/-- A selected path to a non-backward-port projects to a directed walk using
    selected forward input interfaces, regardless of multiple selected inputs
    into a single fiber. -/
theorem projectSelected (P : Projection G D) (B : E → Prop) (s : U) {a : V}
    (h : Reach (G.dir B) (P.rep s) a) :
    ¬ P.bad a → Reach (D.dir (P.forwardSet B)) s (P.fiber a) := by
  induction h with
  | refl => intro _; rw [P.rep_fiber]; exact .refl
  | @step a b _ hArc ih =>
    intro hb
    obtain ⟨e, he, ht, hh⟩ := hArc
    have ha : ¬ P.bad a := by
      rintro ⟨i, hi, hport⟩
      exact P.reverse_sink i hi e (ht.trans hport)
    have hr := ih ha
    by_cases hsame : P.fiber a = P.fiber b
    · rw [← hsame]; exact hr
    · obtain ⟨i, hi⟩ := P.crossing e (by simpa [ht, hh] using hsame)
      have hf : P.forward i = true := by
        cases hdir : P.forward i with
        | true => rfl
        | false =>
          exact False.elim (hb ⟨i, hdir, hh.symm.trans (hi ▸ P.reverse_head i hdir)⟩)
      have htail : P.fiber a = D.tail i := by
        rw [← ht, ← hi, P.forward_tail i hf, P.port_fiber]
      have hhead : P.fiber b = D.head i := by
        rw [← hh, ← hi, P.forward_head i hf, P.terminal_fiber]
      exact .step hr ⟨i, ⟨hi.symm ▸ he, hf⟩, htail.symm, hhead.symm⟩

/-- Every crossing residual edge comes from a source arc outside the selected
    forward set; its direction is immaterial for weak connectivity. -/
theorem projectResidualArc (P : Projection G D) (B : E → Prop) (e : E)
    (he : ¬ B e) (hne : P.fiber (G.tail e) ≠ P.fiber (G.head e)) :
    D.weak (fun i => ¬ P.forwardSet B i) (P.fiber (G.tail e)) (P.fiber (G.head e)) := by
  obtain ⟨i, hi⟩ := P.crossing e hne
  subst e
  refine ⟨i, fun hf => he hf.1, ?_⟩
  cases hdir : P.forward i with
  | true =>
    left
    rw [P.forward_tail i hdir, P.forward_head i hdir, P.port_fiber, P.terminal_fiber]
    exact ⟨rfl, rfl⟩
  | false =>
    right
    rw [P.reverse_tail i hdir, P.reverse_head i hdir, P.port_fiber, P.terminal_fiber]
    exact ⟨rfl, rfl⟩

theorem Graph.weak_symm {V : Type u} {E : Type v} (G : Graph V E)
    {B : E → Prop} {a b : V} (h : G.weak B a b) : G.weak B b a := by
  obtain ⟨e, he, h⟩ := h
  exact ⟨e, he, h.elim Or.inr Or.inl⟩

theorem projectResidual (P : Projection G D) (B : E → Prop) (s : U) {a : V}
    (h : Reach (G.weak (fun e => ¬ B e)) (P.rep s) a) :
    Reach (D.weak (fun i => ¬ P.forwardSet B i)) s (P.fiber a) := by
  induction h with
  | refl => rw [P.rep_fiber]; exact .refl
  | @step a b _ hArc ih =>
    by_cases hsame : P.fiber a = P.fiber b
    · rw [← hsame]; exact ih
    · apply Reach.step ih
      obtain ⟨e, he, hor⟩ := hArc
      rcases hor with ⟨ht, hh⟩ | ⟨ht, hh⟩
      · simpa [ht, hh] using projectResidualArc P B e he (by simpa [ht, hh] using hsame)
      · apply D.weak_symm
        simpa [ht, hh] using projectResidualArc P B e he (by simpa [ht, hh] using Ne.symm hsame)

/-- Exact reverse soundness of the physical-arc reduction (in fact from a
    reachable selected subgraph, not necessarily a branching). The result is
    an actual source branching with a connected residual, with edge labels
    retained. No acyclicity premise and no unique fiber-entry premise. -/
theorem reverseSound (P : Projection G D) (B : E → Prop) (s : U)
    (hSelected : ∀ a, Reach (G.dir B) (P.rep s) a)
    (hResidual : ∀ a, Reach (G.weak (fun e => ¬ B e)) (P.rep s) a) :
    ∃ T : I → Prop, D.nonseparating s T := by
  have hF : ∀ a, Reach (D.dir (P.forwardSet B)) s a := by
    intro a
    have hgood : ¬ P.bad (P.rep a) := by
      rintro ⟨i, _, heq⟩
      exact P.rep_not_port a i heq
    have h := projectSelected P B s (hSelected (P.rep a)) hgood
    simpa [P.rep_fiber] using h
  obtain ⟨T, hTF, hT⟩ := extractBranching D s (P.forwardSet B) hF
  refine ⟨T, hT, ?_⟩
  intro a
  have h := projectResidual P B s (hResidual (P.rep a))
  rw [P.rep_fiber] at h
  exact h.mono (by
    intro u v hv
    obtain ⟨i, hi, hor⟩ := hv
    exact ⟨i, fun hT => hi (hTF i hT), hor⟩)

#print axioms extractBranching
#print axioms projectSelected
#print axioms projectResidualArc
#print axioms projectResidual
#print axioms reverseSound
end PhysicalProjectionAgent3
