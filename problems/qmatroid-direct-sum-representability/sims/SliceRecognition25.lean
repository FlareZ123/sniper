import Lean
open Lean.Grind

/-! Scoped scalar identities and exact point-count threshold arithmetic for
    four-way determinant slice recognition. The biform factorization and
    genus/normalization arguments remain analytic in the companion proof. -/
namespace SliceRecognition25
variable {F : Type} [CommRing F]
abbrev V (F : Type) := F × F × F × F

def plusDet (z : V F) : F := z.1*z.2.2.2 + z.2.1*z.2.2.1

def det (z : V F) : F := z.1*z.2.2.2 - z.2.1*z.2.2.1

def pure (x0 x1 y0 y1 : F) : V F := (x0*y0,x1*y0,x0*y1,x1*y1)

def model (lam : F) (z : V F) : V F :=
  (z.1,z.2.1,lam*z.2.2.1+z.2.2.2,z.1+lam*z.2.2.2)

def transposeModel (lam : F) (z : V F) : V F :=
  (z.1+z.2.2.2,z.2.1,lam*z.2.2.1,z.2.2.1+lam*z.2.2.2)

theorem pure_det (x0 x1 y0 y1 : F) : det (pure x0 x1 y0 y1) = 0 := by
  simp [det,pure]
  <;> grind

theorem charTwo_det (h : ∀ u : F, u+u=0) (z : V F) :
    det z = plusDet z := by
  unfold det plusDet
  have hz := h (z.2.1*z.2.2.1)
  grind

theorem model_quad (lam : F) (z : V F) :
    plusDet (model lam z) = z.1*z.1 + z.2.1*z.2.2.2 + lam*plusDet z := by
  simp [plusDet,model]
  <;> grind

theorem model_restrict (h : ∀ u : F, u+u=0) (lam x0 x1 y0 y1 : F) :
    plusDet (model lam (pure x0 x1 y0 y1)) =
      y0*(x0*x0*y0+x1*x1*y1) := by
  rw [model_quad]
  unfold plusDet pure
  have hz := h (x0*x1*y0*y1)
  grind

theorem transpose_restrict (h : ∀ u : F, u+u=0) (lam x0 x1 y0 y1 : F) :
    plusDet (transposeModel lam (pure x0 x1 y0 y1)) =
      y1*(x0*x0*y0+(x0*x1+lam*x1*x1)*y1) := by
  unfold plusDet transposeModel pure
  have hz := h (lam*x0*x1*y0*y1)
  grind

theorem transpose_exception_splits (h : ∀ u : F, u+u=0) (x0 x1 y0 y1 : F) :
    plusDet (transposeModel 0 (pure x0 x1 y0 y1)) =
      (x0*y1)*(x0*y0+x1*y1) := by
  rw [transpose_restrict h]
  grind

-- In the nonzero-lambda model these four scalar coordinates identify the
-- inverse after multiplying its last two coordinates by lambda^2.
theorem model_inverse_scaled (lam : F) (z : V F) :
    let w := model lam z
    lam*z.2.2.2 = w.2.2.2-w.1 ∧
    lam*lam*z.2.2.1 = lam*w.2.2.1-(w.2.2.2-w.1) := by
  dsimp [model]
  grind

-- The zero-lambda model has exactly one free input coordinate.
theorem model_zero_kernel (z : V F) :
    model 0 z = (0,0,0,0) ↔ z.1=0 ∧ z.2.1=0 ∧ z.2.2.2=0 := by
  simp [model]
  <;> grind

-- Squared Hasse--Weil contradiction: in odd characteristic a smooth
-- (2,2) double cover with every rational fiber soluble would have
-- N >= 2q-2, so (q-3)^2 <= 4q. In characteristic two, the separable
-- bound is N >= 2q, requiring (q-1)^2 <= 4q.
theorem odd_threshold (q : Int) (hq : q ≥ 11) :
    (q-3)*(q-3) > 4*q := by
  have h1 : 0 < (q-1)*(q-9) := Int.mul_pos (by omega) (by omega)
  grind

theorem even_threshold (q : Int) (hq : q ≥ 8) :
    (q-1)*(q-1) > 4*q := by
  have h1 : 0 < q*(q-6) := Int.mul_pos (by omega) (by omega)
  grind

-- Genus-zero bounds using only simple fibers, so no smoothness assumption
-- on the original (2,2) biform is needed.
theorem odd_genus_zero (q : Nat) (hq : q ≥ 11) : 2*(q-3)>q+1 := by omega

theorem even_genus_zero (q : Nat) (hq : q ≥ 8) : 2*(q-1)>q+1 := by omega

-- A (2,1) factor plus a vertical line: discard the vertical fiber and
-- at most two (odd) or one (even) repeated fibers.
theorem odd_21 (q : Nat) (hq : q ≥ 11) : 2*(q-2)>q+1 := by omega

theorem even_21 (q : Nat) (hq : q ≥ 8) : 2*(q-1)>q+1 := by omega

#print axioms pure_det
#print axioms charTwo_det
#print axioms model_quad
#print axioms model_restrict
#print axioms transpose_restrict
#print axioms transpose_exception_splits
#print axioms model_inverse_scaled
#print axioms model_zero_kernel
#print axioms odd_threshold
#print axioms even_threshold
#print axioms odd_genus_zero
#print axioms even_genus_zero
#print axioms odd_21
#print axioms even_21
end SliceRecognition25
