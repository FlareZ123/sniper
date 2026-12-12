import Std

namespace FermatWeber18
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

section Ring
variable {F : Type} [CommRing F]

-- Identities for C_i = r-b_i and epsilon_i. z = 1/d, w = W_i.
theorem distance_change (r c d h b C : F)
    (_hh : d*(h+1)=1) (hb : b=c-(c-r)*(h+1)) (hC : C=r-b) :
    C=(c-r)*h := by grind

theorem budget_identity (r d c h W : F)
    (hd : d^2=1+r^2-2*r*c) (hh : d*(h+1)=1)
    (hW : 2*r*(d+1)*W=d*((d+1)^2-r^2)) :
    2*r*d*(d+1)*((c-r)*h-W*h^2)=2*r^2*d*(d-1) := by grind

end Ring
section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]
private theorem sq (x : F) : 0 ≤ x^2 := OrderedRing.sq_nonneg

theorem projection_budget (B r A1 A2 A3 : F)
    (h : 2*r+A1+A2+A3 ≤ B) :
    2*(A1+A2+A3)+3*r ≤ 2*B-r := by grind

theorem distance_upper (B r A d : F) (hB0 : 0 ≤ B) (hB : B ≤ 1)
    (hr : 0 ≤ r) (hA : A ≤ B-2*r) (hd : d^2=1+2*r*A+r^2) :
    3*d^2 ≤ 4 := by
  have h1 := OrderedRing.mul_nonneg hr (show 0 ≤ B-2*r-A by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 1-B by grind) (show 0 ≤ 1+B by grind)
  have h3 := sq (3*r-B)
  grind

theorem upper_product (d : F) (_hd0 : 0 ≤ d) (hd : 3*d^2 ≤ 4) :
    2*(d^2+d) ≤ 5 := by
  have hle : 6*d ≤ 7 := by
    by_cases h : 6*d ≤ 7
    · exact h
    · exfalso
      have hp := OrderedRing.mul_pos (show 0 < 6*d-7 by grind) (show 0 < 6*d+7 by grind)
      grind
  grind

theorem lower_factor (r D : F) (hr0 : 0 ≤ r) (hr : 2*r ≤ 1)
    (hD : 1 ≤ 2*D) : 9*r^2 ≤ (D+1)^2 := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ D+1-3*r by grind) (show 0 ≤ D+1+3*r by grind)
  grind

theorem fraction_gain (f : F) (hf0 : 0 ≤ f) (hf1 : f ≤ 1) : f ≤ 2*f-f^2 := by
  have h := OrderedRing.mul_nonneg hf0 (show 0 ≤ 1-f by grind)
  grind

theorem harmonic_numerator (a b : F) : 4*a*b ≤ (a+b)^2 := by
  have h := sq (a-b)
  grind

theorem z_upper (r B a1 a2 a3 m : F)
    (h : 2*r+a1+a2+a3 ≤ B) (h1 : m ≤ a1) (h2 : m ≤ a2) (h3 : m ≤ a3) :
    3*(2*m+r) ≤ 2*B-r := by grind

theorem fraction_relation (x z : F) (hx : x ≤ z*(2-x)) : x*(1-z) ≤ 2*z*(1-x) := by grind

theorem D_monotone_bound (D z : F) (hD0 : 1 ≤ 2*D) (hD1 : D ≤ 1)
    (_hz0 : 0 ≤ z) (hz1 : 3*z ≤ 1) :
    4+2*z*D*(D+1) ≤ 3*(D+1) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 1-3*z by grind) (show 0 ≤ 2*D*(D+1) by
    exact OrderedRing.mul_nonneg (by grind) (by grind))
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 2*D-1 by grind) (show 0 ≤ 3-D by grind)
  grind

theorem scalar_final (z : F) (_hz0 : 0 ≤ z) (hz1 : 3*z ≤ 1) :
    45*17*z ≤ 4*32*(1+3*z) := by grind

theorem positive_excess (z Q : F) (hz0 : 0 ≤ z) (hz1 : z ≤ 1)
    (_hQ0 : 0 ≤ Q) (hQ1 : Q ≤ 1) :
    4*(2*z+z^2*Q)*(1-z)+9*z ≤ 17*z := by
  have h1 := OrderedRing.mul_nonneg (sq z) (show 0 ≤ 1-Q by grind)
  have h2 := OrderedRing.mul_nonneg (sq z) hz0
  have h3 := OrderedRing.mul_nonneg h1 (show 0 ≤ 1-z by grind)
  have h4 := sq z
  grind

end Ordered
end FermatWeber18

#print axioms FermatWeber18.distance_change
#print axioms FermatWeber18.budget_identity
#print axioms FermatWeber18.projection_budget
#print axioms FermatWeber18.distance_upper
#print axioms FermatWeber18.upper_product
#print axioms FermatWeber18.lower_factor
#print axioms FermatWeber18.fraction_gain
#print axioms FermatWeber18.harmonic_numerator
#print axioms FermatWeber18.z_upper
#print axioms FermatWeber18.fraction_relation
#print axioms FermatWeber18.D_monotone_bound
#print axioms FermatWeber18.scalar_final
#print axioms FermatWeber18.positive_excess
