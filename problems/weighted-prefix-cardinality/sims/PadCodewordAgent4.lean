import Std

namespace MixedCore

/-- Expansion in the original codeword-index alphabet. The index zero is the
singleton b. Padding each chosen codeword on its right cannot introduce a
new collision: the first index identifies its entire expansion block. -/
def expand (pad : Nat → Nat) (xs : List Nat) : List Nat :=
  xs.flatMap (fun x => x :: List.replicate (pad x) 0)

theorem expand_injective (pad : Nat → Nat) (xs ys : List Nat)
    (h : expand pad xs = expand pad ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp [expand] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [expand] at h
    | cons y ys =>
      simp only [expand, List.flatMap_cons, List.cons_append, List.cons.injEq] at h
      obtain ⟨rfl, h⟩ := h
      congr 1
      apply ih
      unfold expand
      exact List.append_cancel_left h

end MixedCore
#print axioms MixedCore.expand_injective
