import LinearEquivalence79
import BitSliced79

open BitSliced79 TwoBasis79 LinearSound79

namespace FastLinStep50

/-- Scalar form of one packed FastLin pivot update. -/
def pivotUpdate (r p : Row) (a : F) : Row :=
  plus r (scale (-a) p)

/-- Adding back the opposite pivot multiple recovers the original row. -/
theorem pivotUpdate_inverse (r p : Row) (a : F) :
    plus (pivotUpdate r p a) (scale a p) = r := by
  cases r with
  | mk rl rr =>
    cases p with
    | mk pl pr =>
      apply Row.ext
      · funext i
        simp only [pivotUpdate, plus, scale]
        have hneg : -a + a = 0 := by
          rw [add_comm]
          exact neg_add_cancel5 a
        rw [add_assoc5, ← mul_left_add, hneg, zero_mul5, add_zero5]
      · simp only [pivotUpdate, plus, scale]
        have hneg : -a + a = 0 := by
          rw [add_comm]
          exact neg_add_cancel5 a
        rw [add_assoc5, ← mul_left_add, hneg, zero_mul5, add_zero5]

/-- Replacing a row by itself plus a multiple of an existing input row
    preserves the complete row space in both directions. -/
theorem pivot_update_row_equivalent (input : List Row) (r p : Row) (a : F)
    (hp : p ∈ input) :
    RowEquivalent (input ++ [r]) (input ++ [pivotUpdate r p a]) := by
  constructor
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = pivotUpdate r p a := List.mem_singleton.mp hq
      subst q
      have hr : r ∈ input ++ [r] := by simp
      have hp' : p ∈ input ++ [r] := by simp [hp]
      exact Derived.sum (Derived.original hr)
        (Derived.scalar (-a) (Derived.original hp'))
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = r := List.mem_singleton.mp hq
      subst q
      have hnew : pivotUpdate r p a ∈ input ++ [pivotUpdate r p a] := by simp
      have hp' : p ∈ input ++ [pivotUpdate r p a] := by simp [hp]
      rw [← pivotUpdate_inverse r p a]
      exact Derived.sum (Derived.original hnew)
        (Derived.scalar a (Derived.original hp'))

/-- The pivot update preserves the exact affine solution set. -/
theorem pivot_update_sat {input : List Row} {r p : Row} {a : F}
    (hp : p ∈ input) {n : Nat} {x : Vec} :
    (∀ q ∈ input ++ [r], sat n q x) ↔
      (∀ q ∈ input ++ [pivotUpdate r p a], sat n q x) :=
  row_equivalent_sat (pivot_update_row_equivalent input r p a hp)

/-- A single FastLin pivot update is exactly a scalar F5 row cancellation
    at the selected bit-plane lane. -/
theorem lane_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : lane x i = bits a) (hy : lane y i = bits 1) :
    lane (padd x (pscale y (-a))) i = bits 0 := by
  rw [BitSliced79.lane_padd, BitSliced79.lane_pscale, hx, hy,
      plane_scale_exact, plane_add_exact]
  simp

/-- The same update preserves the valid-lane invariant across all 64 slots. -/
theorem valid_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : Valid x) (hy : Valid y)
    (hxi : lane x i = bits a) (hyi : lane y i = bits 1) :
    Valid (padd x (pscale y (-a))) ∧
      lane (padd x (pscale y (-a))) i = bits 0 := by
  constructor
  · exact BitSliced79.valid_padd hx (BitSliced79.valid_pscale hy (-a))
  · exact lane_pivot_cancel x y i a hxi hyi

#print axioms pivotUpdate_inverse
#print axioms pivot_update_row_equivalent
#print axioms pivot_update_sat
#print axioms lane_pivot_cancel
#print axioms valid_pivot_cancel

end FastLinStep50
