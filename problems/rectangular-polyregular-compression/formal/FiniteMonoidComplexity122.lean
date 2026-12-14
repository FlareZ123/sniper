import Std

namespace FiniteMonoidComplexity122

def count11 : List Bool → Nat
  | a :: b :: xs => (if a && b then 1 else 0) + count11 (b :: xs)
  | _ => 0

theorem append_ge (u v : List Bool) :
    count11 u + count11 v ≤ count11 (u ++ v) := by
  induction u with
  | nil => simp [count11]
  | cons a xs ih =>
    cases xs with
    | nil =>
      cases v with
      | nil => simp [count11]
      | cons b ys => simp [count11]
    | cons b ys =>
      simp only [List.cons_append, count11] at *
      omega

def encode : List Bool → List Bool
  | [] => []
  | b :: bs => false :: b :: encode bs

theorem encode_zero (w : List Bool) : count11 (encode w) = 0 := by
  induction w with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => cases a <;> rfl
    | cons b ys =>
      simpa [encode, count11] using ih

theorem code_one (w : List Bool) :
    count11 ([true, true, false] ++ encode w) = 1 := by
  cases w with
  | nil => rfl
  | cons a xs =>
    have h := encode_zero (a :: xs)
    simp [encode, count11] at h ⊢
    exact h

theorem sandwich_not_code (u v : List Bool) (h : count11 u = 1) :
    count11 (u ++ v ++ u) ≥ 2 := by
  have h1 := append_ge u v
  have h2 := append_ge (u ++ v) u
  omega

#print axioms append_ge
#print axioms encode_zero
#print axioms code_one
#print axioms sandwich_not_code
end FiniteMonoidComplexity122
