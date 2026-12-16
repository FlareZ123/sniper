import Std

namespace HuttonGrade57

/-- One-grade endpoint model, below or at grade 1/2. Rational scalar
    inequalities are formalized; the manuscript handles the real topology. -/
structure Endpoints (X : Type) where
  low : X → Rat
  high : X → Rat
  ordered : ∀ x, low x ≤ high x

def Sep {X : Type} (e : Endpoints X) (x y : X) (s : Rat) : Prop :=
  s ≤ e.high x - e.low y ∨ s ≤ e.high y - e.low x

def OpenAt {X : Type} (e : Endpoints X) (A : X → Prop) : Prop :=
  ∀ x, A x → ∃ s : Rat, 0 < s ∧ ∀ y, ¬ A y → Sep e x y s

/-- Positive intrinsic width separates this point uniformly from every point. -/
theorem width_sep {X : Type} (e : Endpoints X) {x : X}
    (hx : e.low x < e.high x) :
    ∃ s : Rat, 0 < s ∧ ∀ y, Sep e x y s := by
  refine ⟨(e.high x - e.low x)/2, by grind, ?_⟩
  intro y
  unfold Sep
  have hy := e.ordered y
  grind

/-- Both sides of a positive-width singleton are open at this grade. -/
theorem singleton_both {X : Type} (e : Endpoints X) {z : X}
    (hz : e.low z < e.high z) :
    OpenAt e (fun x => x = z) ∧ OpenAt e (fun x => x ≠ z) := by
  obtain ⟨s, hs, hsep⟩ := width_sep e hz
  constructor
  · intro x hx
    subst x
    exact ⟨s, hs, fun y _ => hsep y⟩
  · intro x _
    refine ⟨s, hs, ?_⟩
    intro y hy
    have heq : y = z := Classical.byContradiction hy
    subst y
    exact (hsep x).symm

/-- A threshold on either endpoint is open at every ordered grade. -/
theorem lower_threshold {X : Type} (e : Endpoints X) (t : Rat) :
    OpenAt e (fun x => e.high x < t) := by
  intro x hx
  change e.high x < t at hx
  refine ⟨t - e.high x, by grind, ?_⟩
  intro y hy
  have h := e.ordered x
  change ¬ e.high y < t at hy
  unfold Sep
  grind

theorem upper_threshold {X : Type} (e : Endpoints X) (t : Rat) :
    OpenAt e (fun x => t < e.low x) := by
  intro x hx
  change t < e.low x at hx
  refine ⟨e.low x - t, by grind, ?_⟩
  intro y hy
  have h := e.ordered x
  change ¬ t < e.low y at hy
  unfold Sep
  grind

/-- A scalar modulus of continuity sufficient for transporting grade openness. -/
def SectionModulus (f : Rat → Rat) : Prop :=
  ∀ s : Rat, 0 < s → ∃ t : Rat, 0 < t ∧
    ∀ a b : Rat, s ≤ f a - f b → t ≤ a - b

/-- A cross-grade endpoint sandwich transports openness. The inequality
    expresses precisely the conclusion of the real raw-product argument. -/
theorem transfer {X Y : Type} (e : Endpoints X) (d : Endpoints Y)
    (F : X → Y) (f : Rat → Rat) (hf : SectionModulus f)
    (hlo : ∀ x, f (e.low x) ≤ d.low (F x))
    (hhi : ∀ x, d.high (F x) ≤ f (e.high x))
    (A : Y → Prop) (hA : OpenAt d A) :
    OpenAt e (fun x => A (F x)) := by
  intro x hx
  obtain ⟨s, hs, hsep⟩ := hA (F x) hx
  obtain ⟨t, ht, hmod⟩ := hf s hs
  refine ⟨t, ht, ?_⟩
  intro y hy
  have h := hsep (F y) hy
  unfold Sep at h ⊢
  rcases h with h | h
  · left
    apply hmod (e.high x) (e.low y)
    have h1 := hhi x
    have h2 := hlo y
    grind
  · right
    apply hmod (e.high y) (e.low x)
    have h1 := hhi y
    have h2 := hlo x
    grind

/-- If two inputs are collapsed to the same scalar at a grade, no positive
    separation at that grade is possible. -/
theorem collapsed_no_sep {X : Type} (e : Endpoints X) (x y : X)
    (c s : Rat) (hs : 0 < s)
    (hx1 : e.low x = c) (hx2 : e.high x = c)
    (hy1 : e.low y = c) (hy2 : e.high y = c) : ¬ Sep e x y s := by
  unfold Sep
  grind

/-- A close sequence on the sharp axis obstructs grade openness of a preimage.
    Connectedness supplies the crossing sequence in the analytic proof. -/
theorem crossing_obstructs {X : Type} (e : Endpoints X) (j : Rat → X)
    (hjlo : ∀ c, e.low (j c) = c) (hjhi : ∀ c, e.high (j c) = c)
    (A : X → Prop) (c : Rat) (hc : A (j c))
    (hcross : ∀ s : Rat, 0 < s → ∃ b : Rat,
      c - b < s ∧ b - c < s ∧ ¬ A (j b)) : ¬ OpenAt e A := by
  intro ho
  obtain ⟨s, hs, hsep⟩ := ho (j c) hc
  obtain ⟨b, hb1, hb2, hbA⟩ := hcross s hs
  have h := hsep (j b) hbA
  unfold Sep at h
  rw [hjhi, hjlo, hjhi, hjlo] at h
  grind

#print axioms width_sep
#print axioms singleton_both
#print axioms lower_threshold
#print axioms upper_threshold
#print axioms transfer
#print axioms collapsed_no_sep
#print axioms crossing_obstructs

end HuttonGrade57
