import Std

/-! Abstract support-level and gap-witness calculus for the connected-shell
construction. Points and translations are arbitrary. No assertion about
Banach-space geometry, compactness, or functional existence is axiomatized. -/
namespace SpectreShell102

universe u v
variable {X : Type u} {Y : Type v}

def Central (plus minus : X → X → X) (B : X → Prop) (a : X) : Prop :=
  ∀ x, B x → B (plus x a) ∨ B (minus x a)

def Union3 (C T H : X → Prop) (x : X) : Prop := C x ∨ T x ∨ H x

def Witness (plus minus : X → X → X) (B : X → Prop) (a x : X) : Prop :=
  B x ∧ ¬ B (plus x a) ∧ ¬ B (minus x a)

theorem witness_excludes (plus minus : X → X → X) (B : X → Prop)
    (a x : X) (h : Witness plus minus B a x) : ¬ Central plus minus B a := by
  intro hc
  rcases hc x h.1 with hp | hm
  · exact h.2.1 hp
  · exact h.2.2 hm

theorem union3_preserves (plus minus : X → X → X) (C T H : X → Prop) (a : X)
    (hc : Central plus minus C a) (ht : Central plus minus T a)
    (hh : Central plus minus H a) : Central plus minus (Union3 C T H) a := by
  intro x hx
  rcases hx with hx | hx | hx
  · rcases hc x hx with hp | hm
    · exact Or.inl (Or.inl hp)
    · exact Or.inr (Or.inl hm)
  · rcases ht x hx with hp | hm
    · exact Or.inl (Or.inr (Or.inl hp))
    · exact Or.inr (Or.inr (Or.inl hm))
  · rcases hh x hx with hp | hm
    · exact Or.inl (Or.inr (Or.inr hp))
    · exact Or.inr (Or.inr (Or.inr hm))

/-- A witness on the shell's maximal support level remains a witness after
adding a lower-support core and a connecting bridge whose points at that
level already lie in the shell. -/
theorem shell_witness (plus minus : X → X → X) (C T H : X → Prop)
    (f : X → Y) (m : Y) (a x : X)
    (h : Witness plus minus H a x) (hx : f x = m)
    (hp : f (plus x a) = f x) (hm : f (minus x a) = f x)
    (hc : ∀ y, C y → f y ≠ m)
    (ht : ∀ y, T y → f y = m → H y) :
    Witness plus minus (Union3 C T H) a x := by
  refine ⟨Or.inr (Or.inr h.1), ?_, ?_⟩
  · intro hn
    rcases hn with hn | hn | hn
    · exact hc _ hn (hp.trans hx)
    · exact h.2.1 (ht _ hn (hp.trans hx))
    · exact h.2.1 hn
  · intro hn
    rcases hn with hn | hn | hn
    · exact hc _ hn (hm.trans hx)
    · exact h.2.2 (ht _ hn (hm.trans hx))
    · exact h.2.2 hn

/-- Gap witnesses in the core survive a bridge missing the exposed level
and a shell not containing either candidate neighbour. -/
theorem gap_witness (plus minus : X → X → X) (C T H : X → Prop)
    (f : X → Y) (m : Y) (a x : X)
    (h : Witness plus minus C a x) (hx : f x = m)
    (hp : f (plus x a) = f x) (hm : f (minus x a) = f x)
    (ht : ∀ y, T y → f y ≠ m)
    (hsp : ¬ H (plus x a)) (hsm : ¬ H (minus x a)) :
    Witness plus minus (Union3 C T H) a x := by
  refine ⟨Or.inl h.1, ?_, ?_⟩
  · intro hn
    rcases hn with hn | hn | hn
    · exact h.2.1 hn
    · exact ht _ hn (hp.trans hx)
    · exact hsp hn
  · intro hn
    rcases hn with hn | hn | hn
    · exact h.2.2 hn
    · exact ht _ hn (hm.trans hx)
    · exact hsm hn

/-- With one family of witnesses for the complement of the radial hull R,
and one for its internal gaps, the union has exactly the desired spectre A. -/
theorem exact_spectre (plus minus : X → X → X) (A R C T H : X → Prop)
    (hc : ∀ a, A a → Central plus minus C a)
    (ht : ∀ a, A a → Central plus minus T a)
    (hh : ∀ a, A a → Central plus minus H a)
    (houter : ∀ a, ¬ R a → ∃ x, Witness plus minus (Union3 C T H) a x)
    (hgap : ∀ a, R a → ¬ A a → ∃ x, Witness plus minus (Union3 C T H) a x) :
    ∀ a, Central plus minus (Union3 C T H) a ↔ A a := by
  classical
  intro a
  constructor
  · intro hs
    apply Classical.byContradiction
    intro ha
    by_cases hr : R a
    · obtain ⟨x, hx⟩ := hgap a hr ha
      exact witness_excludes plus minus _ a x hx hs
    · obtain ⟨x, hx⟩ := houter a hr
      exact witness_excludes plus minus _ a x hx hs
  · intro ha
    exact union3_preserves plus minus C T H a (hc a ha) (ht a ha) (hh a ha)

/-- Abstract layer uniqueness: after exposing all coefficients except the
height and tested direction, injectivity of the two remaining coordinates
prevents any other layer (including height zero) from repairing a gap. -/
theorem layer_neighbour_excluded
    (P Q : Type) (rep : P → Q → X) (valid : P → Q → Prop)
    (hinj : ∀ p q p' q', rep p q = rep p' q' → p = p' ∧ q = q')
    (p : P) (q : Q) (hbad : ¬ valid p q) :
    ¬ ∃ p' q', valid p' q' ∧ rep p' q' = rep p q := by
  rintro ⟨p', q', hv, he⟩
  obtain ⟨hp, hq⟩ := hinj p' q' p q he
  subst p'
  subst q'
  exact hbad hv

#print axioms witness_excludes
#print axioms union3_preserves
#print axioms shell_witness
#print axioms gap_witness
#print axioms exact_spectre
#print axioms layer_neighbour_excluded
end SpectreShell102
