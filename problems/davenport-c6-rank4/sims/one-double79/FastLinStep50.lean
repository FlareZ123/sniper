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

/-- Scaling a row by a scalar with a multiplicative left inverse
    preserves the row space in both directions. -/
theorem scale_inverse (r : Row) (a b : F) (hba : b * a = 1) :
    scale b (scale a r) = r := by
  cases r with
  | mk rl rr =>
    rw [Row.mk.injEq]
    constructor
    · funext i
      simp only [scale]
      rw [← mul_assoc5, hba, one_mul5]
    · simp only [scale]
      rw [← mul_assoc5, hba, one_mul5]

theorem scale_row_equivalent (input : List Row) (r : Row) (a b : F)
    (hba : b * a = 1) :
    RowEquivalent (input ++ [r]) (input ++ [scale a r]) := by
  constructor
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = scale a r := List.mem_singleton.mp hq
      subst q
      have hr : r ∈ input ++ [r] := by simp
      exact Derived.scalar a (Derived.original hr)
  · intro q hq
    rcases List.mem_append.mp hq with hq | hq
    · exact Derived.original (by simp [hq])
    · have hq' : q = r := List.mem_singleton.mp hq
      subst q
      let output := input ++ [scale a r]
      have hnew : scale a r ∈ output := by simp [output]
      have hcomb : Derived output (scale b (scale a r)) :=
        Derived.scalar b (Derived.original hnew)
      change Derived output r
      exact (scale_inverse r a b hba) ▸ hcomb

theorem mul_inv_exact_right : ∀ a : F, a ≠ 0 → a * inv a = 1 := by decide

/-- Normalizing a nonzero pivot by its F5 inverse preserves row space. -/
theorem pivot_normalize_row_equivalent {input : List Row} {r : Row} {i : Nat}
    (hk : r.lhs i ≠ 0) :
    RowEquivalent (input ++ [r])
      (input ++ [scale (inv (r.lhs i)) r]) :=
  scale_row_equivalent input r (inv (r.lhs i)) (r.lhs i)
    (mul_inv_exact_right (r.lhs i) hk)

/-- The existing scalar normalization theorem and the new row-space theorem
    jointly certify the normalized pivot insertion. -/
theorem pivot_normalize_sound {input : List Row} {r : Row} {i : Nat}
    (hr : Derived input r) (hk : r.lhs i ≠ 0) :
    Derived input (scale (inv (r.lhs i)) r) ∧
      (scale (inv (r.lhs i)) r).lhs i = 1 ∧
      RowEquivalent (input ++ [r])
        (input ++ [scale (inv (r.lhs i)) r]) := by
  have hn := LinearSound79.pivot_normalize hr hk
  exact ⟨hn.1, hn.2, pivot_normalize_row_equivalent hk⟩

/-- Decode the 64 packed lanes as the 40 coefficients, affine RHS, and
    23 unused zero lanes of a scalar row. -/
def rowCoeff (r : Row) (i : Fin 64) : F :=
  if h : i.val < 40 then r.lhs i.val
  else if h40 : i.val = 40 then r.rhs else 0

def Represents (x : Packed) (r : Row) : Prop :=
  ∀ i : Fin 64, lane x i = TwoBasis79.bits (rowCoeff r i)

theorem rowCoeff_plus (r s : Row) (i : Fin 64) :
    rowCoeff (plus r s) i = rowCoeff r i + rowCoeff s i := by
  by_cases h : i.val < 40
  · simp [rowCoeff, h, plus]
  · by_cases h40 : i.val = 40
    · simp [rowCoeff, h, h40, plus]
    · simp [rowCoeff, h, h40, plus]

theorem row_mul_zero5 : ∀ a : F, a * 0 = 0 := by decide

theorem rowCoeff_scale (k : F) (r : Row) (i : Fin 64) :
    rowCoeff (scale k r) i = k * rowCoeff r i := by
  by_cases h : i.val < 40
  · simp [rowCoeff, h, scale]
  · by_cases h40 : i.val = 40
    · simp [rowCoeff, h, h40, scale]
    · simp [rowCoeff, h, h40, scale, row_mul_zero5]

/-- Packed addition represents scalar row addition at every lane. -/
theorem represents_padd {x y : Packed} {r s : Row}
    (hx : Represents x r) (hy : Represents y s) :
    Represents (padd x y) (plus r s) := by
  intro i
  rw [BitSliced79.lane_padd, hx i, hy i, TwoBasis79.plane_add_exact,
      rowCoeff_plus]

/-- Packed scalar multiplication represents scalar row scaling at every lane. -/
theorem represents_pscale {x : Packed} {r : Row}
    (hx : Represents x r) (k : F) :
    Represents (pscale x k) (scale k r) := by
  intro i
  rw [BitSliced79.lane_pscale, hx i, TwoBasis79.plane_scale_exact,
      rowCoeff_scale]

/-- The packed FastLin update is exactly the corresponding scalar row update. -/
theorem represents_pivot_update {x y : Packed} {r p : Row}
    (hx : Represents x r) (hy : Represents y p) (a : F) :
    Represents (padd x (pscale y (-a))) (pivotUpdate r p a) :=
  represents_padd hx (represents_pscale hy (-a))

/-- One packed pivot update simultaneously preserves the scalar affine
    solution set and represents the exact scalar row after the update. -/
theorem packed_update_sound {input : List Row} {x y : Packed}
    {r p : Row} {a : F} (hx : Represents x r) (hy : Represents y p)
    (hp : Derived input p) {n : Nat} {v : Vec} :
    Represents (padd x (pscale y (-a))) (pivotUpdate r p a) ∧
      ((∀ q ∈ input ++ [r], sat n q v) ↔
       (∀ q ∈ input ++ [pivotUpdate r p a], sat n q v)) :=
  ⟨represents_pivot_update hx hy a, pivot_update_sat hp⟩

/-- Scalar pivot update preserves derivability and zeros the selected coefficient. -/
theorem pivotUpdate_cancel {input : List Row} {r p : Row} {i : Nat}
    (hr : Derived input r) (hp : Derived input p) (hpi : p.lhs i = 1) :
    Derived input (pivotUpdate r p (r.lhs i)) ∧
      (pivotUpdate r p (r.lhs i)).lhs i = 0 := by
  simpa [pivotUpdate] using LinearSound79.pivot_cancel hr hp hpi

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

/-- A complete local packed pivot step: representation is preserved, the
    affine solution set is unchanged, and the selected packed/scalar pivot
    coefficient becomes zero. -/
theorem packed_pivot_step_sound {input : List Row} {x y : Packed}
    {r p : Row} {i : Nat} (hi : i < 40)
    (hx : Represents x r) (hy : Represents y p)
    (hr : Derived input r) (hp : Derived input p)
    (hpi : p.lhs i = 1) {n : Nat} {v : Vec} :
    Represents (padd x (pscale y (-(r.lhs i))))
        (pivotUpdate r p (r.lhs i)) ∧
      ((∀ q ∈ input ++ [r], sat n q v) ↔
       (∀ q ∈ input ++ [pivotUpdate r p (r.lhs i)], sat n q v)) ∧
      (pivotUpdate r p (r.lhs i)).lhs i = 0 ∧
      lane (padd x (pscale y (-(r.lhs i)))) ⟨i, hi⟩ =
        TwoBasis79.bits 0 := by
  have hscalar := pivotUpdate_cancel hr hp hpi
  have hxi : lane x ⟨i, hi⟩ = TwoBasis79.bits (r.lhs i) := by
    simpa [rowCoeff, hi] using hx ⟨i, hi⟩
  have hyi : lane y ⟨i, hi⟩ = TwoBasis79.bits 1 := by
    have h := hy ⟨i, hi⟩
    simpa [rowCoeff, hi, hpi] using h
  have hpacked := lane_pivot_cancel x y ⟨i, hi⟩ (r.lhs i) hxi hyi
  exact ⟨represents_pivot_update hx hy (r.lhs i),
    pivot_update_sat hp, hscalar.2, hpacked⟩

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

#print axioms derived_weaken
#print axioms represents_padd
#print axioms represents_pscale
#print axioms represents_pivot_update
#print axioms packed_update_sound
#print axioms negTableIndex_eq_neg
#print axioms lane_pivot_cancel_from_table
#print axioms pivotUpdate_cancel
#print axioms packed_pivot_step_sound

#print axioms scale_inverse
#print axioms scale_row_equivalent
#print axioms pivot_normalize_row_equivalent
#print axioms pivot_normalize_sound
end FastLinStep50
