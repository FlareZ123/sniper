import Std

namespace SmithBoxSound2

def Dot : List Nat → List Nat → Nat
  | [], _ => 0
  | a :: as, t :: ts => a * t + Dot as ts
  | _ :: _, [] => 0

def CoeffLE : List Nat → List Nat → Prop
  | [], [] => True
  | a :: as, b :: bs => a ≤ b ∧ CoeffLE as bs
  | _, _ => False

theorem dot_mono (a b t : List Nat) (h : CoeffLE a b) : Dot a t ≤ Dot b t := by
  induction a generalizing b t with
  | nil =>
      cases b with
      | nil => simp [Dot]
      | cons _ _ => simp [CoeffLE] at h
  | cons x xs ih =>
      cases b with
      | nil => simp [CoeffLE] at h
      | cons y ys =>
          cases t with
          | nil => simp [Dot]
          | cons z zs =>
              obtain ⟨hxy, htail⟩ := h
              simpa [Dot] using Nat.add_le_add (Nat.mul_le_mul_right z hxy) (ih ys zs htail)

structure Aff where
  c : Nat
  a : List Nat

def Aff.eval (f : Aff) (t : List Nat) : Nat := f.c + Dot f.a t
def Aff.le (f g : Aff) : Prop := f.c ≤ g.c ∧ CoeffLE f.a g.a

theorem Aff.eval_mono (f g : Aff) (t : List Nat) (h : Aff.le f g) : f.eval t ≤ g.eval t := by
  exact Nat.add_le_add h.1 (dot_mono f.a g.a t h.2)

abbrev Box (n : Nat) := Fin n → Aff
abbrev Point (n : Nat) := Fin n → Nat

def InBox {n : Nat} (x : Point n) (t : List Nat) (b : Box n) : Prop :=
  ∀ i, x i ≤ (b i).eval t

def CornerCovers {n : Nat} (u v w : Box n) : Prop :=
  ∀ i, Aff.le (u i) (w i) ∨ Aff.le (v i) (w i)

theorem corner_covers_intersection {n : Nat} (u v w : Box n)
    (x : Point n) (t : List Nat)
    (hcover : CornerCovers u v w)
    (hu : InBox x t u) (hv : InBox x t v) : InBox x t w := by
  intro i
  rcases hcover i with hleft | hright
  · exact Nat.le_trans (hu i) (Aff.eval_mono (u i) (w i) t hleft)
  · exact Nat.le_trans (hv i) (Aff.eval_mono (v i) (w i) t hright)

/-- A coefficientwise certificate on every pair of boxes covers their intersection
    by a witness box, uniformly for all nonnegative extra run lengths. -/
theorem finite_box_union_intersection {n : Nat} (A B W : List (Box n))
    (h : ∀ u ∈ A, ∀ v ∈ B, ∃ w ∈ W, CornerCovers u v w)
    (x : Point n) (t : List Nat)
    (ha : ∃ u ∈ A, InBox x t u)
    (hb : ∃ v ∈ B, InBox x t v) :
    ∃ w ∈ W, InBox x t w := by
  obtain ⟨u, huA, hu⟩ := ha
  obtain ⟨v, hvB, hv⟩ := hb
  obtain ⟨w, hwW, hw⟩ := h u huA v hvB
  exact ⟨w, hwW, corner_covers_intersection u v w x t hw hu hv⟩

#print axioms SmithBoxSound2.dot_mono
#print axioms SmithBoxSound2.Aff.eval_mono
#print axioms SmithBoxSound2.corner_covers_intersection
#print axioms SmithBoxSound2.finite_box_union_intersection

end SmithBoxSound2
