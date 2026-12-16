import Std

theorem merge_monotone (x1 y1 dx dy X1 Y1 DX DY : Nat)
    (hx : x1 <= X1) (hy : y1 <= Y1) (hdx : dx <= DX) (hdy : dy <= DY) :
    x1 * dy + y1 * dx <= X1 * DY + Y1 * DX :=
  Nat.add_le_add (Nat.mul_le_mul hx hdy) (Nat.mul_le_mul hy hdx)

theorem double_merge_monotone (x1 y1 dx dy X1 Y1 DX DY f F c C : Nat)
    (hx : x1 <= X1) (hy : y1 <= Y1) (hdx : dx <= DX) (hdy : dy <= DY)
    (hf : f <= F) (hc : c <= C) :
    4 * (x1 * dy + y1 * dx) + c * f <=
      4 * (X1 * DY + Y1 * DX) + C * F := by
  exact Nat.add_le_add (Nat.mul_le_mul_left 4 (merge_monotone _ _ _ _ _ _ _ _ hx hy hdx hdy))
    (Nat.mul_le_mul hc hf)

theorem average_choice (a b c : Nat) (h : b+c <= 2*a) : b <= a ∨ c <= a := by omega

#print axioms merge_monotone
#print axioms double_merge_monotone
#print axioms average_choice
