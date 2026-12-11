import Lean

/-
Finite arithmetic core of the six-cut minimal-fragment imbalance argument.
a is the number of A-vertices in the six-cut, d is the minimal component's
A-minus-B imbalance, x is the number of A-vertices in a four-terminal set,
and e is the number of A-coloured path endpoints.
-/

def sixPathDelta (x e : Int) : Int :=
  if e = 2 then 5 - 2*x else if e = 0 then 3 - 2*x else 4 - 2*x

def sixChoiceValid (a x e : Int) : Prop :=
  0 <= x ∧ x <= a ∧ 4 - x <= 6 - a ∧
  0 <= e ∧ e <= 2 ∧ e <= x ∧ 2 - e <= 4 - x

def sixResidualFits (a d x e : Int) : Prop :=
  -(a - x) <= d - sixPathDelta x e ∧
  d - sixPathDelta x e <= 2 - a + x

theorem sixCutMinimalFragmentImbalance
    (a d : Int)
    (ha0 : 0 <= a) (ha3 : a <= 3)
    (hdlo : 2 - a <= d) (hdhi : d <= 4 - a)
    (hfit : ∀ x e, sixChoiceValid a x e → sixResidualFits a d x e) :
    (a = 0 ∧ (d = 3 ∨ d = 4)) ∨
    (a = 1 ∧ (d = 2 ∨ d = 3)) ∨
    (a = 2 ∧ d = 1) ∨
    (a = 3 ∧ d = 0) := by
  have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by omega
  rcases ha with ha | ha | ha | ha
  · subst a
    have h := hfit 0 0 (by unfold sixChoiceValid; omega)
    simp [sixResidualFits, sixPathDelta] at h
    omega
  · subst a
    have h := hfit 1 1 (by unfold sixChoiceValid; omega)
    simp [sixResidualFits, sixPathDelta] at h
    omega
  · subst a
    have h1 := hfit 2 0 (by unfold sixChoiceValid; omega)
    have h2 := hfit 2 2 (by unfold sixChoiceValid; omega)
    simp [sixResidualFits, sixPathDelta] at h1 h2
    omega
  · subst a
    have h1 := hfit 3 1 (by unfold sixChoiceValid; omega)
    have h2 := hfit 2 2 (by unfold sixChoiceValid; omega)
    simp [sixResidualFits, sixPathDelta] at h1 h2
    omega

-- #print axioms reports only propext, Classical.choice, and Quot.sound.
#print axioms sixCutMinimalFragmentImbalance
