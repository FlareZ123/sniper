import Std

/-! Solver-free soundness of the arithmetic used by review_smith136.py.
    No formalization of the permutation encoding or of the finite certificate. -/
namespace SmithBox136

def Dot : List Nat → List Nat → Nat
  | a :: as, t :: ts => a * t + Dot as ts
  | _, _ => 0

def CoeffLE : List Nat → List Nat → Prop
  | [], [] => True
  | a :: as, b :: bs => a ≤ b ∧ CoeffLE as bs
  | _, _ => False

theorem dot_mono (as bs ts : List Nat) (h : CoeffLE as bs) : Dot as ts ≤ Dot bs ts := by
  induction as generalizing bs ts with
  | nil =>
    cases bs with
    | nil => simp [Dot]
    | cons b bs => simp [CoeffLE] at h
  | cons a as ih =>
    cases bs with
    | nil => simp [CoeffLE] at h
    | cons b bs =>
      cases ts with
      | nil => simp [Dot]
      | cons t ts =>
        obtain ⟨hab, habs⟩ := h
        exact Nat.add_le_add (Nat.mul_le_mul_right t hab) (ih bs ts habs)

structure Aff where
  constant : Nat
  coeffs : List Nat

def Aff.eval (a : Aff) (t : List Nat) : Nat := a.constant + Dot a.coeffs t

def Aff.LE (a b : Aff) : Prop := a.constant ≤ b.constant ∧ CoeffLE a.coeffs b.coeffs

def Aff.Strict (a b : Aff) : Prop := a.constant < b.constant ∧ CoeffLE a.coeffs b.coeffs

theorem affine_mono (a b : Aff) (t : List Nat) (h : Aff.LE a b) : a.eval t ≤ b.eval t :=
  Nat.add_le_add h.1 (dot_mono _ _ _ h.2)

theorem affine_strict (a b : Aff) (t : List Nat) (h : Aff.Strict a b) : a.eval t < b.eval t :=
  Nat.add_lt_add_of_lt_of_le h.1 (dot_mono _ _ _ h.2)

abbrev Box (d : Nat) := Fin d → Aff
abbrev Point (d : Nat) := Fin d → Nat

def InBox {d : Nat} (p : Point d) (t : List Nat) (u : Box d) : Prop :=
  ∀ i, p i ≤ (u i).eval t

def CoverMin {d : Nat} (u v z : Box d) : Prop :=
  ∀ i, Aff.LE (u i) (z i) ∨ Aff.LE (v i) (z i)

theorem corner_sound {d : Nat} (u v z : Box d) (p : Point d) (t : List Nat)
    (h : CoverMin u v z) (hu : InBox p t u) (hv : InBox p t v) : InBox p t z := by
  intro i
  cases h i with
  | inl ha => exact Nat.le_trans (hu i) (affine_mono _ _ _ ha)
  | inr hb => exact Nat.le_trans (hv i) (affine_mono _ _ _ hb)

def InUnion {d : Nat} (p : Point d) (t : List Nat) (A : List (Box d)) : Prop :=
  ∃ u ∈ A, InBox p t u

/-- The finite pair-of-corners test implies every lower point in the intersection
    of the two box unions belongs to the witness union, for all extra lengths. -/
theorem union_intersection_sound {d : Nat} (A B Z : List (Box d))
    (h : ∀ u ∈ A, ∀ v ∈ B, ∃ z ∈ Z, CoverMin u v z)
    (p : Point d) (t : List Nat) (ha : InUnion p t A) (hb : InUnion p t B) :
    InUnion p t Z := by
  obtain ⟨u, hu, hup⟩ := ha
  obtain ⟨v, hv, hvp⟩ := hb
  obtain ⟨z, hz, hcov⟩ := h u hu v hv
  exact ⟨z, hz, corner_sound u v z p t hcov hup hvp⟩

end SmithBox136
#print axioms SmithBox136.dot_mono
#print axioms SmithBox136.affine_mono
#print axioms SmithBox136.affine_strict
#print axioms SmithBox136.corner_sound
#print axioms SmithBox136.union_intersection_sound
