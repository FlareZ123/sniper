import Std

/-! Independent graph-interface verification of the final multi-cycle
rotation argument for Buyukcolak-Kuenzel Conjecture 5.6. No finite order
bound on the graph or number of cycles is imposed. The upstream graph
lemmas are explicit hypotheses, not axioms. -/
namespace RotationClosure24

abbrev Pos := Fin 7

def selected (h a : Pos) : Prop :=
  a.val = (h.val + 2) % 7 ∨ a.val = (h.val + 5) % 7
instance (h a : Pos) : Decidable (selected h a) := inferInstanceAs (Decidable (_ ∨ _))

def dist3 (a b : Pos) : Prop :=
  (a.val + 3) % 7 = b.val ∨ (b.val + 3) % 7 = a.val
instance (a b : Pos) : Decidable (dist3 a b) := inferInstanceAs (Decidable (_ ∨ _))

theorem dist3_ne : ∀ a b : Pos, dist3 a b → a ≠ b := by decide

theorem no_three : ∀ a b c : Pos, dist3 a b → dist3 a c → dist3 b c → False := by decide

theorem select_one : ∀ a : Pos, ∃ h : Pos, selected h a := by decide

theorem avoid_one : ∀ a : Pos, ∃ h : Pos, ¬ selected h a := by decide

theorem select_pair : ∀ a b : Pos, dist3 a b → ∃ h : Pos, selected h a ∧ selected h b := by decide

theorem select_avoid_pair : ∀ a b : Pos, dist3 a b → ∃ h : Pos, ¬ selected h a ∧ selected h b := by decide

variable {V I : Type}

-- X represents all vertices outside the fixed family of pairwise disjoint
-- tight cycles. Each boundary vertex has a unique attachment to each cycle.
structure Model (V I : Type) where
  adj : V → V → Prop
  R : V → Prop
  Z : V → Prop
  att : I → V → Option Pos
  r_not_attached : ∀ r, R r → ∀ i, att i r = none
  port_separation : ∀ i r u v a b, R r → adj r u → adj r v → u ≠ v →
    att i u = some a → att i v = some b → dist3 a b

abbrev Rotation (I : Type) := I → Pos

variable (M : Model V I)

namespace Model

def attached (i : I) (x : V) : Prop := ∃ a : Pos, M.att i x = some a

def hits (f : Rotation I) (i : I) (x : V) : Prop :=
  ∃ a : Pos, M.att i x = some a ∧ selected (f i) a

def externalCovered (f : Rotation I) (x : V) : Prop :=
  M.R x ∨ (∃ r, M.R r ∧ M.adj r x) ∨ ∃ i, M.hits f i x

def privateR (r x : V) : Prop :=
  M.R r ∧ ¬ M.R x ∧ M.adj r x ∧ ∀ s, M.R s → M.adj s x → s = r

-- K = D with the two selected vertices of cycle c removed.
def privateK (c : I) (f : Rotation I) (r x : V) : Prop :=
  M.privateR r x ∧ ∀ i, i ≠ c → ¬ M.hits f i x

def privateD (f : Rotation I) (r x : V) : Prop :=
  M.privateR r x ∧ ∀ i, ¬ M.hits f i x

def touchesExternalHole (x : V) : Prop := ∃ z, M.Z z ∧ M.adj x z

def marked (c : I) (f : Rotation I) (x : V) : Prop :=
  M.touchesExternalHole x ∨ ∃ i, i ≠ c ∧ M.att i x = some (f i)

-- These are exactly the graph-interface consequences needed after proving
-- independent rotations and choosing a maximum possible number of tight cycles.
structure ClosureConditions : Prop where
  fixed_coverage : ∀ f g : Rotation I, ∀ x, M.externalCovered f x ↔ M.externalCovered g x
  no_new_tight : ∀ f r x, M.privateD f r x → ¬ M.touchesExternalHole x
  no_usable : ∀ c f r b, M.privateK c f r b → M.attached c b →
    ∃ p, p ≠ b ∧ M.privateK c f r p ∧ M.marked c f p
  neutral_coverage : ∀ c f b, M.attached c b →
    (∀ i, i ≠ c → ¬ M.hits f i b) →
    (∃ r s, M.R r ∧ M.R s ∧ r ≠ s ∧ M.adj r b ∧ M.adj s b) →
    ∃ r p, M.R r ∧ M.adj r b ∧ M.privateK c f r p ∧ M.marked c f p

end Model

variable {M}

theorem attachment_not_selected_outside {i : I} {x : V} (hx : M.attached i x) : ¬ M.R x := by
  intro hr
  obtain ⟨a, ha⟩ := hx
  rw [M.r_not_attached x hr i] at ha
  contradiction

theorem avoid_attachment (i : I) (x : V) : ∃ h : Pos,
    ∀ a, M.att i x = some a → ¬ selected h a := by
  cases e : M.att i x with
  | none => exact ⟨0, by simp⟩
  | some a =>
    obtain ⟨h, hh⟩ := avoid_one a
    refine ⟨h, ?_⟩
    intro b hb
    have hab : a = b := Option.some.inj hb
    simpa [← hab] using hh

theorem avoid_every_cycle (x : V) : ∃ f : Rotation I, ∀ i, ¬ M.hits f i x := by
  let f : Rotation I := fun i => Classical.choose (avoid_attachment (M := M) i x)
  refine ⟨f, ?_⟩
  intro i hi
  obtain ⟨a, ha, hs⟩ := hi
  exact Classical.choose_spec (avoid_attachment (M := M) i x) a ha hs

theorem boundary_has_R_neighbor (H : M.ClosureConditions) {i : I} {x : V}
    (hx : M.attached i x) : ∃ r, M.R r ∧ M.adj r x := by
  obtain ⟨a, ha⟩ := hx
  obtain ⟨h, hh⟩ := select_one a
  let f : Rotation I := fun _ => h
  have covered : M.externalCovered f x := Or.inr (Or.inr ⟨i, a, ha, hh⟩)
  obtain ⟨g, hg⟩ := avoid_every_cycle (M := M) x
  have covered' := (H.fixed_coverage f g x).mp covered
  rcases covered' with hr | hr | hcyc
  · exact False.elim (attachment_not_selected_outside (M := M) ⟨a, ha⟩ hr)
  · exact hr
  · obtain ⟨j, hj⟩ := hcyc
    exact False.elim (hg j hj)

-- A rotation can select every attachment of neighbors of r except for b,
-- while avoiding b's attachment. This is stronger than the two-port facts
-- alone: it quantifies over all neighbors of a vertex in an arbitrary graph.
theorem choose_ports (i : I) (r b : V) (hr : M.R r) (hb : M.adj r b) :
    ∃ h : Pos, (∀ a, M.att i b = some a → ¬ selected h a) ∧
      (∀ p a, M.adj r p → p ≠ b → M.att i p = some a → selected h a) := by
  classical
  by_cases hex : ∃ p a, M.adj r p ∧ p ≠ b ∧ M.att i p = some a
  · obtain ⟨p, a, hp, hpb, hpa⟩ := hex
    cases e : M.att i b with
    | some z =>
      have hza := M.port_separation i r b p z a hr hb hp (Ne.symm hpb) e hpa
      obtain ⟨h, hnot, hyes⟩ := select_avoid_pair z a hza
      refine ⟨h, ?_, ?_⟩
      · intro w hw
        have he : z = w := Option.some.inj hw
        simpa [← he] using hnot
      · intro q w hq hqb hqw
        by_cases eq : q = p
        · subst q
          have he : a = w := Option.some.inj (hpa.symm.trans hqw)
          simpa [← he] using hyes
        · have hz := M.port_separation i r b q z w hr hb hq (Ne.symm hqb) e hqw
          have haw := M.port_separation i r p q a w hr hp hq (Ne.symm eq) hpa hqw
          exact False.elim (no_three z a w hza hz haw)
    | none =>
      by_cases hex2 : ∃ q w, M.adj r q ∧ q ≠ b ∧ q ≠ p ∧ M.att i q = some w
      · obtain ⟨q, w, hq, hqb, hqp, hqw⟩ := hex2
        have haw := M.port_separation i r p q a w hr hp hq (Ne.symm hqp) hpa hqw
        obtain ⟨h, ha, hw⟩ := select_pair a w haw
        refine ⟨h, by simp, ?_⟩
        intro u z hu hub huz
        by_cases eup : u = p
        · subst u
          have he : a = z := Option.some.inj (hpa.symm.trans huz)
          simpa [← he] using ha
        · by_cases euq : u = q
          · subst u
            have he : w = z := Option.some.inj (hqw.symm.trans huz)
            simpa [← he] using hw
          · have haz := M.port_separation i r p u a z hr hp hu (Ne.symm eup) hpa huz
            have hwz := M.port_separation i r q u w z hr hq hu (Ne.symm euq) hqw huz
            exact False.elim (no_three a w z haw haz hwz)
      · obtain ⟨h, ha⟩ := select_one a
        refine ⟨h, by simp, ?_⟩
        intro q w hq hqb hqw
        by_cases eq : q = p
        · subst q
          have he : a = w := Option.some.inj (hpa.symm.trans hqw)
          simpa [← he] using ha
        · exact False.elim (hex2 ⟨q, w, hq, hqb, eq, hqw⟩)
  · obtain ⟨h, hh⟩ := avoid_attachment (M := M) i b
    refine ⟨h, hh, ?_⟩
    intro p a hp hpb hpa
    exact False.elim (hex ⟨p, a, hp, hpb, hpa⟩)

-- Simultaneous choice of all other rotations, leaving c fixed.
theorem choose_other_ports (c : I) (f : Rotation I) (r b : V)
    (hr : M.R r) (hb : M.adj r b) :
    ∃ g : Rotation I, g c = f c ∧
      (∀ i, i ≠ c → ¬ M.hits g i b) ∧
      (∀ i p, i ≠ c → M.adj r p → p ≠ b → M.attached i p → M.hits g i p) := by
  classical
  let g : Rotation I := fun i => if i = c then f c else Classical.choose (choose_ports (M := M) i r b hr hb)
  refine ⟨g, by simp [g], ?_, ?_⟩
  · intro i hic hi
    obtain ⟨a, ha, hs⟩ := hi
    have hs' : selected (Classical.choose (choose_ports (M := M) i r b hr hb)) a := by
      simpa [g, hic] using hs
    exact (Classical.choose_spec (choose_ports (M := M) i r b hr hb)).1 a ha hs'
  · intro i p hic hp hpb ha
    obtain ⟨a, ha⟩ := ha
    refine ⟨a, ha, ?_⟩
    have hs := (Classical.choose_spec (choose_ports (M := M) i r b hr hb)).2 p a hp hpb ha
    simpa [g, hic] using hs

-- A K-private vertex can be made D-private by choosing c's hole so that
-- its attachment to c (if any) is not selected.
theorem privateK_to_privateD (c : I) (f : Rotation I) (r p : V)
    (hp : M.privateK c f r p) : ∃ g : Rotation I, M.privateD g r p := by
  classical
  obtain ⟨h, hh⟩ := avoid_attachment (M := M) c p
  let g : Rotation I := fun i => if i = c then h else f i
  refine ⟨g, hp.1, ?_⟩
  intro i hi
  obtain ⟨a, ha, hs⟩ := hi
  by_cases hic : i = c
  · subst i
    exact hh a ha (by simpa [g] using hs)
  · exact hp.2 i hic ⟨a, ha, by simpa [g, hic] using hs⟩

theorem no_external_mark_on_privateK (H : M.ClosureConditions) {c : I}
    {f : Rotation I} {r p : V} (hp : M.privateK c f r p) :
    ¬ M.touchesExternalHole p := by
  obtain ⟨g, hg⟩ := privateK_to_privateD c f r p hp
  exact H.no_new_tight g r p hg

-- No outside selected center can have a private K-boundary leaf, even
-- when the vertex touches several other tight cycles.
theorem no_private_boundary (H : M.ClosureConditions) (c : I) (f : Rotation I)
    (r b : V) (hb : M.privateK c f r b) (ha : M.attached c b) : False := by
  obtain ⟨g, _, havoid, hall⟩ := choose_other_ports c f r b hb.1.1 hb.1.2.2.1
  have hb' : M.privateK c g r b := ⟨hb.1, havoid⟩
  obtain ⟨p, hpb, hp, hm⟩ := H.no_usable c g r b hb' ha
  rcases hm with hext | hcyc
  · exact no_external_mark_on_privateK H hp hext
  · obtain ⟨i, hic, hatt⟩ := hcyc
    exact hp.2 i hic (hall i p hic hp.1.2.2.1 hpb ⟨g i, hatt⟩)

-- All K-private leaves of an outside selected center are unmarked. Any
-- attachment to another cycle would be private relative to that cycle
-- after making the first cycle's attachment unselected.
theorem every_privateK_unmarked (H : M.ClosureConditions) {c : I}
    {f : Rotation I} {r p : V} (hp : M.privateK c f r p) : ¬ M.marked c f p := by
  intro hm
  rcases hm with hext | hcyc
  · exact no_external_mark_on_privateK H hp hext
  · obtain ⟨i, hic, hatt⟩ := hcyc
    obtain ⟨g, hg⟩ := privateK_to_privateD c f r p hp
    have hip : M.privateK i g r p := ⟨hg.1, fun j _ => hg.2 j⟩
    exact no_private_boundary H i g r p hip ⟨f i, hatt⟩

-- Global closure: every tight cycle has empty external boundary.
-- Quantification over arbitrary V and I: not a bounded graph-order search.
theorem empty_boundary (H : M.ClosureConditions) (c : I) (b : V) : ¬ M.attached c b := by
  classical
  intro ha
  obtain ⟨r, hr, hrb⟩ := boundary_has_R_neighbor H ha
  obtain ⟨f, hf⟩ := avoid_every_cycle (M := M) b
  by_cases hunique : ∀ s, M.R s → M.adj s b → s = r
  · have hb : M.privateK c f r b :=
      ⟨⟨hr, attachment_not_selected_outside ha, hrb, hunique⟩, fun i _ => hf i⟩
    exact no_private_boundary H c f r b hb ha
  · have hex : ∃ s, M.R s ∧ M.adj s b ∧ s ≠ r := by
      apply Classical.byContradiction
      intro h
      apply hunique
      intro s hs hsb
      apply Classical.byContradiction
      intro hsr
      exact h ⟨s, hs, hsb, hsr⟩
    obtain ⟨s, hs, hsb, hsr⟩ := hex
    obtain ⟨t, p, _, _, hp, hm⟩ := H.neutral_coverage c f b ha (fun i _ => hf i)
      ⟨r, s, hr, hs, Ne.symm hsr, hrb, hsb⟩
    exact every_privateK_unmarked H hp hm

#print axioms dist3_ne
#print axioms no_three
#print axioms select_one
#print axioms avoid_one
#print axioms select_pair
#print axioms select_avoid_pair
#print axioms attachment_not_selected_outside
#print axioms avoid_attachment
#print axioms avoid_every_cycle
#print axioms boundary_has_R_neighbor
#print axioms choose_ports
#print axioms choose_other_ports
#print axioms privateK_to_privateD
#print axioms no_external_mark_on_privateK
#print axioms no_private_boundary
#print axioms every_privateK_unmarked
#print axioms empty_boundary

end RotationClosure24
