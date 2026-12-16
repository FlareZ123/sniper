import Std

namespace AnchorWidth
structure Shape where
  x : Nat
  r : Nat
  h : Nat
  deriving DecidableEq

def Forward (u v : Shape) : Prop := u.x < v.x ∧ v.x < u.r ∧ u.h < v.h

def Adj (u v : Shape) : Prop := Forward u v ∨ Forward v u

structure Edge where
  u : Shape
  v : Shape
  deriving DecidableEq

def Valid (e : Edge) : Prop := Forward e.u e.v

def Next (e f : Edge) : Prop :=
  f.u.x < e.u.x ∧ e.u.r ≤ f.v.x ∧ e.v.h ≤ f.u.h

def StrongNext (e f : Edge) : Prop := Next e f ∧ e.v.r ≤ f.v.x

def Cross (t : Nat) (e : Edge) : Prop := e.u.x ≤ t ∧ t < e.v.x

theorem next_trans (e f g : Edge) (hf : Valid f)
    (a : Next e f) (b : Next f g) : Next e g := by
  unfold Next at *
  unfold Valid Forward at hf
  omega

theorem strong_trans (e f g : Edge) (hf : Valid f)
    (a : StrongNext e f) (b : StrongNext f g) : StrongNext e g := by
  rcases a with ⟨a, a'⟩
  rcases b with ⟨b, b'⟩
  refine ⟨next_trans e f g hf a b, ?_⟩
  unfold Next at b
  unfold Valid Forward at hf
  omega

theorem next_sound (e f : Edge) (he : Valid e) (hf : Valid f)
    (hn : Next e f) :
    e.u.r < f.u.r ∧ e.u.h < f.u.h ∧ e.v.x < f.v.x ∧ e.v.h < f.v.h ∧
    (∀ t, Cross t e → Cross t f) ∧
    ¬ Adj e.u f.u ∧ ¬ Adj e.u f.v ∧ ¬ Adj f.u e.v := by
  unfold Valid Forward at he hf
  unfold Next at hn
  unfold Adj Forward Cross
  refine ⟨by omega, by omega, by omega, by omega, ?_, by omega, by omega, by omega⟩
  intro t ht
  omega

theorem strong_right (e f : Edge) (he : Valid e) (hf : Valid f)
    (hn : StrongNext e f) : ¬ Adj e.v f.v := by
  unfold StrongNext Next at hn
  unfold Valid Forward at he hf
  unfold Adj Forward
  omega

theorem next_complete (e f : Edge) (t : Nat)
    (he : Valid e) (hf : Valid f) (ce : Cross t e) (cf : Cross t f)
    (hr : e.u.r ≤ f.u.r) (hd : e.u.x ≠ f.u.x)
    (ni : ¬ Adj e.u f.u) (nx : ¬ Adj e.u f.v) (ny : ¬ Adj f.u e.v) :
    Next e f := by
  unfold Valid Forward at he hf
  unfold Cross at ce cf
  unfold Adj Forward at ni nx ny
  unfold Next
  omega

theorem strong_complete (e f : Edge) (t : Nat)
    (he : Valid e) (hf : Valid f) (ce : Cross t e) (cf : Cross t f)
    (hr : e.u.r ≤ f.u.r) (hd : e.u.x ≠ f.u.x)
    (ni : ¬ Adj e.u f.u) (nx : ¬ Adj e.u f.v) (ny : ¬ Adj f.u e.v)
    (nr : ¬ Adj e.v f.v) : StrongNext e f := by
  have hn := next_complete e f t he hf ce cf hr hd ni nx ny
  refine ⟨hn, ?_⟩
  unfold Valid Forward at he hf
  unfold Next at hn
  unfold Adj Forward at nr
  omega

-- A vertex that cannot be deleted from a neighborhood generator has a private witness.
theorem private_witness {V : Type} (S R : V → Prop) (E : V → V → Prop)
    (u : V) (essential : ¬ ∀ v, R v →
      (∃ z, S z ∧ E z v) → (∃ z, S z ∧ z ≠ u ∧ E z v)) :
    ∃ v, R v ∧ E u v ∧ (∀ z, S z → E z v → z = u) := by
  classical
  apply Classical.byContradiction
  intro hn
  apply essential
  intro v hv hN
  obtain ⟨z, hz, he⟩ := hN
  by_cases h : z = u
  · subst z
    apply Classical.byContradiction
    intro hh
    apply hn
    refine ⟨v, hv, he, ?_⟩
    intro z hz' he'
    apply Classical.byContradiction
    intro hne
    exact hh ⟨z, hz', hne, he'⟩
  · exact ⟨z, hz, h, he⟩

-- Exact union transition: once v leaves the suffix, only its own color changes.
theorem union_update {V C : Type} (P : V → Prop) (E : V → V → Prop)
    (col : V → C) (v w : V) (c : C) :
    (∃ z, (P z ∨ z = v) ∧ col z = c ∧ E z w) ↔
    (∃ z, P z ∧ col z = c ∧ E z w) ∨ (col v = c ∧ E v w) := by
  constructor
  · rintro ⟨z, hz, hc, he⟩
    rcases hz with hp | hv
    · exact Or.inl ⟨z, hp, hc, he⟩
    · subst z
      exact Or.inr ⟨hc, he⟩
  · rintro (⟨z, hp, hc, he⟩ | ⟨hc, he⟩)
    · exact ⟨z, Or.inl hp, hc, he⟩
    · exact ⟨v, Or.inr rfl, hc, he⟩

#print axioms next_trans
#print axioms strong_trans
#print axioms next_sound
#print axioms strong_right
#print axioms next_complete
#print axioms strong_complete
#print axioms private_witness
#print axioms union_update
end AnchorWidth
