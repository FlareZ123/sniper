import Std

/-!
A small standalone Lean formalization attempt for the combinatorial lemma used by the
 tangency-correspondence reduction. It addresses only the finite-fiber counting step; it does not
formalize the algebraic-geometric hypotheses (bounded-degree correspondence
or nonconstant source projection) from the accompanying research note.
-/

universe u v

def fiberEquiv {A : Type u} {B : Type v} [DecidableEq B] (f : A → B) :
    A ≃ (Sigma fun b : B => {a : A // f a = b}) where
  toFun a := ⟨f a, ⟨a, rfl⟩⟩
  invFun p := p.2.1
  left_inv := by
    intro a
    rfl
  right_inv := by
    intro p
    rcases p with ⟨b, ⟨a, h⟩⟩
    cases h
    rfl

theorem card_le_mul_of_bounded_fibers
    {A : Type u} {B : Type v} [Fintype A] [Fintype B] [DecidableEq B]
    (f : A → B) (D : Nat)
    (h : ∀ b : B, Fintype.card {a : A // f a = b} ≤ D) :
    Fintype.card A ≤ D * Fintype.card B := by
  calc
    Fintype.card A =
        Fintype.card (Sigma fun b : B => {a : A // f a = b}) :=
      Fintype.card_congr (fiberEquiv f)
    _ = ∑ b : B, Fintype.card {a : A // f a = b} :=
      Fintype.card_sigma
    _ ≤ ∑ _b : B, D :=
      Finset.sum_le_sum (fun b _ => h b)
    _ = D * Fintype.card B := by
      simp [Nat.mul_comm]
