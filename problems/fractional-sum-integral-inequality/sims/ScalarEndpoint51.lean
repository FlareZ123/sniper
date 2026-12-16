import Std
import Init.Grind.Ordered.Field

/-!
Exact scalar algebra used in the fractional-inequality endpoint estimate.

The main theorem is over an arbitrary linearly ordered field, using only
Lean's standard distribution.  Thus it is not a finite numerical check and
does not assume the desired inequality.  The square-root parameter is
characterized by nonnegativity and s*s = 2, rather than represented by a
rational approximation.  No integral, fractional derivative, analytic
representation, or real-number construction is formalized here.

This source is a proof draft until Lean compilation and kernel replay pass.
-/

namespace ScalarEndpoint51

open Std Lean.Grind

section OrderedField

variable {R : Type u} [Field R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- The two elementary estimates giving the uniform endpoint margin. -/
theorem scalar_lower_bound (a c : R) (ha : 0 < a)
    (hhalf : a ≤ 1 / 2) (hc : c ≤ 34 / 9) :
    1 / 18 ≤ (1 - a) / a - c * a ^ (2 : Nat) := by
  have ha0 : 0 ≤ a := Std.le_of_lt ha
  have hratio : (1 : R) ≤ (1 - a) / a := by
    rw [Field.div_eq_mul_inv]
    apply (Field.IsOrdered.le_mul_inv_iff_mul_le 1 (1 - a) ha).2
    grind
  have hhalf0 : (0 : R) ≤ 1 / 2 := by grind
  have hsq0 : 0 ≤ a * a := OrderedRing.mul_nonneg ha0 ha0
  have hs1 := OrderedRing.mul_le_mul_of_nonneg_left hhalf ha0
  have hs2 := OrderedRing.mul_le_mul_of_nonneg_right hhalf hhalf0
  have hsq : a * a ≤ (1 : R) / 4 := by grind
  have hc0 : (0 : R) ≤ 34 / 9 := by grind
  have hcap1 := OrderedRing.mul_le_mul_of_nonneg_right hc hsq0
  have hcap2 := OrderedRing.mul_le_mul_of_nonneg_left hsq hc0
  rw [Semiring.pow_two]
  grind

/-- This applies to an actual square root in any ordered field containing it. -/
theorem sqrt_two_upper (s : R) (hs : 0 ≤ s) (hsq : s * s = 2) :
    s < 17 / 12 := by
  apply Classical.byContradiction
  intro hn
  have hlo : (17 : R) / 12 ≤ s := by grind
  have hp : (0 : R) ≤ 17 / 12 := by grind
  have hm1 := OrderedRing.mul_le_mul_of_nonneg_left hlo hs
  have hm2 := OrderedRing.mul_le_mul_of_nonneg_right hlo hp
  grind

theorem sqrt_coefficient_bound (s : R) (hs : 0 ≤ s) (hsq : s * s = 2) :
    (8 / 3) * s ≤ 34 / 9 := by
  have hu : s ≤ 17 / 12 := Std.le_of_lt (sqrt_two_upper s hs hsq)
  have hp : (0 : R) ≤ 8 / 3 := by grind
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hu hp
  grind

/-- Uniform positive scalar margin for 0<a<=1/2 and s=sqrt(2). -/
theorem scalar_sqrt_lower_bound (a s : R) (ha : 0 < a)
    (hhalf : a ≤ 1 / 2) (hs : 0 ≤ s) (hsq : s * s = 2) :
    1 / 18 ≤ (1 - a) / a - ((8 / 3) * s) * a ^ (2 : Nat) :=
  scalar_lower_bound a ((8 / 3) * s) ha hhalf
    (sqrt_coefficient_bound s hs hsq)

end OrderedField

/-- A monomorphic theorem convenient for an independent strict statement audit. -/
theorem scalar_lower_bound_rat (a c : Rat) (ha : 0 < a)
    (hhalf : a ≤ 1 / 2) (hc : c ≤ 34 / 9) :
    1 / 18 ≤ (1 - a) / a - c * a ^ (2 : Nat) :=
  scalar_lower_bound a c ha hhalf hc

theorem square_gap : (17 : Nat) ^ 2 = 2 * 12 ^ 2 + 1 := by
  decide +kernel

theorem sqrt_upper_squared : (2 : Rat) < ((17 : Rat) / 12) ^ (2 : Nat) := by
  decide +kernel

theorem coefficient_endpoint : ((8 : Rat) / 3) * (17 / 12) = 34 / 9 := by
  decide +kernel

theorem endpoint_margin :
    (1 - (1 : Rat) / 2) / ((1 : Rat) / 2) - (34 / 9) * ((1 : Rat) / 2) ^ (2 : Nat)
      = 1 / 18 := by
  decide +kernel

theorem margin_positive : (0 : Rat) < 1 / 18 := by
  decide +kernel

#print axioms scalar_lower_bound
#print axioms sqrt_two_upper
#print axioms scalar_sqrt_lower_bound
#print axioms scalar_lower_bound_rat
#print axioms square_gap
#print axioms endpoint_margin

end ScalarEndpoint51
