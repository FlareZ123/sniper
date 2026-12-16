import LinearEquivalence79
import BitSliced79

open BitSliced79 LinearSound79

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
      rw [Row.mk.injEq]
      constructor
      · funext i
        simp only [pivotUpdate, plus, scale]
        have hneg : -a + a = 0 := by
          apply Fin.ext
          rw [Fin.val_add, Fin.val_neg]
          by_cases h : a = 0
          · simp [h]
          · simp [h]
        rw [add_assoc5, ← mul_left_add, hneg, zero_mul5, add_zero5]
      · simp only [pivotUpdate, plus, scale]
        have hneg : -a + a = 0 := by
          apply Fin.ext
          rw [Fin.val_add, Fin.val_neg]
          by_cases h : a = 0
          · simp [h]
          · simp [h]
        rw [add_assoc5, ← mul_left_add, hneg, zero_mul5, add_zero5]

/-- Replacing a row by itself plus a multiple of an existing input row
    preserves the complete row space in both directions. -/
theorem derived_weaken {input output : List Row} {r : Row}
    (h : Derived input r) (hs : ∀ q ∈ input, q ∈ output) :
    Derived output r := by
  induction h with
  | original hmem => exact Derived.original (hs _ hmem)
  | sum h1 h2 ih1 ih2 => exact Derived.sum ih1 ih2
  | scalar k h ih => exact Derived.scalar k ih

/-- Replacing a row by itself plus a multiple of any row derived from the
    existing input preserves the complete row space in both directions. -/
theorem pivot_update_row_equivalent (input : List Row) (r p : Row) (a : F)
    (hp : Derived input p) :
    RowEquivalent (input ++ [r]) (input ++ [pivotUpdate r p a]) := by
  constructor
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = pivotUpdate r p a := List.mem_singleton.mp hq
      subst q
      have hr : r ∈ input ++ [r] := by simp
      have hp' : Derived (input ++ [r]) p :=
        derived_weaken hp (by intro t ht; simp [ht])
      change Derived (input ++ [r]) (plus r (scale (-a) p))
      exact Derived.sum (Derived.original hr) (Derived.scalar (-a) hp')
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = r := List.mem_singleton.mp hq
      subst q
      let output := input ++ [pivotUpdate r p a]
      have hnew : pivotUpdate r p a ∈ output := by simp [output]
      have hp' : Derived output p :=
        derived_weaken hp (by intro t ht; simp [output, ht])
      have hcomb : Derived output
          (plus (pivotUpdate r p a) (scale a p)) :=
        Derived.sum (Derived.original hnew) (Derived.scalar a hp')
      change Derived output r
      exact (pivotUpdate_inverse r p a) ▸ hcomb

/-- The pivot update preserves the exact affine solution set. -/
theorem pivot_update_sat {input : List Row} {r p : Row} {a : F}
    (hp : Derived input p) {n : Nat} {x : Vec} :
    (∀ q ∈ input ++ [r], sat n q x) ↔
      (∀ q ∈ input ++ [pivotUpdate r p a], sat n q x) :=
  row_equivalent_sat (pivot_update_row_equivalent input r p a hp)

/-- A single FastLin pivot update is exactly a scalar F5 row cancellation
    at the selected bit-plane lane. -/
theorem lane_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : lane x i = TwoBasis79.bits a)
    (hy : lane y i = TwoBasis79.bits 1) :
    lane (padd x (pscale y (-a))) i = TwoBasis79.bits 0 := by
  rw [BitSliced79.lane_padd, BitSliced79.lane_pscale, hx, hy,
      TwoBasis79.plane_scale_exact, TwoBasis79.plane_add_exact]
  rw [TwoBasis79.one_mul5, LinearSound79.neg_add_cancel5]

/-- The C++ table index 5-k is represented by the additive inverse of
    the nonzero coefficient k in Fin 5. -/
def negTableIndex (a : F) (ha : a ≠ 0) : F :=
  ⟨5 - a.val, by
    have hv : a.val ≠ 0 := by
      intro h
      exact ha (Fin.ext h)
    have hp : 0 < a.val := Nat.pos_of_ne_zero hv
    omega⟩

theorem negTableIndex_eq_neg (a : F) (ha : a ≠ 0) :
    negTableIndex a ha = -a := by
  apply Fin.ext
  simp [negTableIndex, Fin.val_neg, ha]

/-- Abstract table semantics: slot m stores the m-fold scalar multiple. -/
def pivotMultipleTable (p : Packed) : F → Packed := fun m => pscale p m

theorem lane_pivot_cancel_from_table (x y : Packed) (i : Fin 64) (a : F)
    (ha : a ≠ 0)
    (hx : lane x i = TwoBasis79.bits a)
    (hy : lane y i = TwoBasis79.bits 1) :
    lane (padd x (pivotMultipleTable y (negTableIndex a ha))) i =
      TwoBasis79.bits 0 := by
  change lane (padd x (pscale y (negTableIndex a ha))) i =
    TwoBasis79.bits 0
  rw [negTableIndex_eq_neg a ha]
  exact lane_pivot_cancel x y i a hx hy

/-- The same update preserves the valid-lane invariant across all 64 slots. -/
theorem valid_pivot_cancel (x y : Packed) (i : Fin 64) (a : F)
    (hx : Valid x) (hy : Valid y)
    (hxi : lane x i = TwoBasis79.bits a)
    (hyi : lane y i = TwoBasis79.bits 1) :
    Valid (padd x (pscale y (-a))) ∧
      lane (padd x (pscale y (-a))) i = TwoBasis79.bits 0 := by
  constructor
  · exact BitSliced79.valid_padd hx (BitSliced79.valid_pscale hy (-a))
  · exact lane_pivot_cancel x y i a hxi hyi

#print axioms pivotUpdate_inverse
#print axioms pivot_update_row_equivalent
#print axioms pivot_update_sat
#print axioms lane_pivot_cancel
#print axioms valid_pivot_cancel

end FastLinStep50
