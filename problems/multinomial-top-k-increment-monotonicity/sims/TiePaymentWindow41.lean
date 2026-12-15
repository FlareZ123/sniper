import Std

/-! Arithmetic of the dimension-free Muirhead payment window.
The manuscript proves the symmetrization and exact tuple allocation. -/
namespace TiePaymentWindow41
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false

-- Paired terms after extracting the common nonnegative monomial factor.
theorem pair_payment (a b U V W : F) (hab : b ≤ a) (hUV : V ≤ U)
    (hW : 0 ≤ W) : W*(b*U+a*V) ≤ W*(a*U+b*V) := by
  have h := OrderedRing.mul_nonneg (a := a-b) (b := U-V) (by grind) (by grind)
  have h' := OrderedRing.mul_nonneg (a := W) (b := (a-b)*(U-V)) hW h
  grind

-- Sum of raised high counts at an inverse target.
theorem inverse_sum (z d e : F) (hz : 0 ≤ z) (hde : d ≤ e) :
    (z+1)*(d+1)+e+1 ≤ (z+2)*(e+1) := by
  have h := OrderedRing.mul_nonneg (a := z+1) (b := e-d) (by grind) (by grind)
  grind

-- Transfer the window criterion at the smallest tie height to all greater heights.
theorem scale (m z z0 M K : F) (hz0 : 0 < z0) (hz : z0 ≤ z)
    (hK : 0 ≤ K) (hKM : K ≤ M) (hpay : (z0+2)*M ≤ m*z0) :
    (z+2)*K ≤ m*z := by
  have hM : 0 ≤ M := by grind
  have h1 := OrderedRing.mul_nonneg (a := 2) (b := M) (by grind) hM
  have h2 : 0 ≤ (m-M)*z0 := by grind
  have hm : 0 ≤ m-M := by
    by_cases hn : 0 ≤ m-M
    · exact hn
    · have h3 := OrderedRing.mul_pos (a := M-m) (b := z0) (by grind) hz0
      grind
  have h4 := OrderedRing.mul_nonneg (a := m-M) (b := z-z0) hm (by grind)
  have h5 := OrderedRing.mul_nonneg (a := z+2) (b := M-K) (by grind) (by grind)
  grind

-- The quadratic bound underlying floor((E+2)^2/4) at r=0.
theorem rank_zero_product (E s : F) : 4*(s+1)*(E+1-s) ≤ (E+2)^2 := by
  by_cases h : 0 ≤ E-2*s
  · have h' := OrderedRing.mul_nonneg (a := E-2*s) (b := E-2*s) h h
    grind
  · have h' := OrderedRing.mul_nonneg (a := 2*s-E) (b := 2*s-E) (by grind) (by grind)
    grind

-- Monotone positive and decreasing silent masses imply the desired determinant.
theorem determinant (A A1 D D1 : F) (hA : 0 ≤ A) (hD : 0 ≤ D)
    (ha : A ≤ A1) (hd : D1 ≤ D) : A*D1 ≤ A1*D := by
  have h := OrderedRing.mul_nonneg (a := A1-A) (b := D) (by grind) hD
  have h' := OrderedRing.mul_nonneg (a := A) (b := D-D1) hA (by grind)
  grind

#print axioms pair_payment
#print axioms inverse_sum
#print axioms scale
#print axioms rank_zero_product
#print axioms determinant
end TiePaymentWindow41
