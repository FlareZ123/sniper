import Std

/-! Componentwise non-strict inequalities with one strict positive factor
    imply strict product inequality.  This rational version checks the
    algebraic bridge used by the full graphon classification. -/
namespace ComponentStrictProduct1

def prod : List Rat → Rat
  | [] => 1
  | x :: xs => x * prod xs

def PositiveLE : List Rat → List Rat → Prop
  | [], [] => True
  | x :: xs, y :: ys => 0 < x ∧ x ≤ y ∧ PositiveLE xs ys
  | _, _ => False

def StrictAtSome : List Rat → List Rat → Prop
  | x :: xs, y :: ys => x < y ∨ StrictAtSome xs ys
  | _, _ => False

theorem products_pos_le (xs ys : List Rat) (h : PositiveLE xs ys) :
    0 < prod xs ∧ prod xs ≤ prod ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => change 0 < (1 : Rat) ∧ (1 : Rat) ≤ 1; decide
    | cons y ys => contradiction
  | cons x xs ih =>
    cases ys with
    | nil => contradiction
    | cons y ys =>
      obtain ⟨hx, hxy, htail⟩ := h
      obtain ⟨hp, hpl⟩ := ih ys htail
      have hy : 0 < y := by grind
      change 0 < x * prod xs ∧ x * prod xs ≤ y * prod ys
      exact ⟨Rat.mul_pos hx hp, Rat.le_trans
        (Rat.mul_le_mul_of_nonneg_right hxy (Rat.le_of_lt hp))
        (Rat.mul_le_mul_of_nonneg_left hpl (Rat.le_of_lt hy))⟩

theorem products_strict (xs ys : List Rat) (h : PositiveLE xs ys)
    (hs : StrictAtSome xs ys) : prod xs < prod ys := by
  induction xs generalizing ys with
  | nil => contradiction
  | cons x xs ih =>
    cases ys with
    | nil => contradiction
    | cons y ys =>
      obtain ⟨hx, hxy, htail⟩ := h
      obtain ⟨hp, hpl⟩ := products_pos_le xs ys htail
      have hy : 0 < y := by grind
      change x * prod xs < y * prod ys
      rcases hs with hxy' | htail'
      · have h1 := Rat.mul_lt_mul_of_pos_right hxy' hp
        have h2 := Rat.mul_le_mul_of_nonneg_left hpl (Rat.le_of_lt hy)
        grind
      · have ht := ih ys htail htail'
        have h1 := Rat.mul_le_mul_of_nonneg_right hxy (Rat.le_of_lt hp)
        have h2 := Rat.mul_lt_mul_of_pos_left ht hy
        grind

#print axioms products_pos_le
#print axioms products_strict
end ComponentStrictProduct1
