import Std

/- The exact finite ordering subproblem in the cactus normalization.
   A relocation removes one chosen chunk and inserts it in another gap,
   preserving the list of all remaining chunks. The geometric realization
   of one relocation is the separate sector-insertion theorem in the manuscript. -/
namespace CactusOrder59

inductive Relocate {α : Type} : List α → List α → Prop where
  | move (a : α) (p q r s : List α) (same : p ++ q = r ++ s) :
      Relocate (p ++ a :: q) (r ++ a :: s)

inductive Reach {α : Type} : List α → List α → Prop where
  | refl (xs : List α) : Reach xs xs
  | step {xs ys zs : List α} : Relocate xs ys → Reach ys zs → Reach xs zs

theorem reach_trans {α : Type} {xs ys zs : List α}
    (h : Reach xs ys) (k : Reach ys zs) : Reach xs zs := by
  induction h with
  | refl => exact k
  | step h _ ih => exact Reach.step h (ih k)

theorem relocate_cons {α : Type} (x : α) {xs ys : List α}
    (h : Relocate xs ys) : Relocate (x :: xs) (x :: ys) := by
  cases h with
  | move a p q r s same =>
    exact Relocate.move a (x :: p) q (x :: r) s (congrArg (List.cons x) same)

theorem reach_cons {α : Type} (x : α) {xs ys : List α}
    (h : Reach xs ys) : Reach (x :: xs) (x :: ys) := by
  induction h with
  | refl => exact Reach.refl _
  | step h _ ih => exact Reach.step (relocate_cons x h) ih

theorem swap_reaches {α : Type} (a b : α) (xs : List α) :
    Reach (a :: b :: xs) (b :: a :: xs) := by
  exact Reach.step (Relocate.move a [] (b :: xs) [b] xs rfl) (Reach.refl _)

-- Keep an arbitrary anchor fixed by using reach_cons on its tail.
theorem perm_reaches {α : Type} {xs ys : List α} (h : xs.Perm ys) : Reach xs ys := by
  induction h with
  | nil => exact Reach.refl _
  | cons x h ih => exact reach_cons x ih
  | swap x y zs => exact swap_reaches y x zs
  | trans h k ih₁ ih₂ => exact reach_trans ih₁ ih₂

theorem anchored_order {α : Type} (anchor : α) {xs ys : List α}
    (h : xs.Perm ys) : Reach (anchor :: xs) (anchor :: ys) :=
  reach_cons anchor (perm_reaches h)

#print axioms reach_trans
#print axioms relocate_cons
#print axioms reach_cons
#print axioms swap_reaches
#print axioms perm_reaches
#print axioms anchored_order
end CactusOrder59
