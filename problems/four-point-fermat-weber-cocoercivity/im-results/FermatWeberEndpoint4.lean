import Std

namespace FermatWeberEndpoint4
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

section Ring
variable {F : Type} [CommRing F]

theorem matching_difference (a b c d : F) :
  a*b+c*d-a*d-b*c=(c-a)*(d-b) := by grind

theorem matching_order (a b c d : F) :
  a*c+b*d-a*d-b*c=(b-a)*(d-c) := by grind

theorem minimum_bracket (a b c d : F)
    (h : a^2+b^2+c^2+d^2=4) :
  4*(a*d+b*c-2*a*b*c*d)=
  2*(a*d-b*c)^2+(a*d+b*c)*((d-a)^2+(c-b)^2) := by grind

theorem polynomial_scaling (a b c d : F) (h : a*a+b*b+c*c+d*d=4) :
  (a*b+c*d)^2*((a*d+b*c)*(a*a+b*b+c*c+d*d)-8*a*b*c*d)^2-
    16*(a*a+b*b+c*c+d*d)*a*b*b*c*d*d*(c-a)^2*(d-b)^2 =
  16*((a*b+c*d)^2*(a*d+b*c-2*a*b*c*d)^2-4*a*b*b*c*d*d*(c-a)^2*(d-b)^2) := by grind

theorem block_product (a c H : F) :
  (a^2+H)*(c^2+H)-(a*c+H)^2=H*(a-c)^2 := by grind

theorem cone_square (a b s t : F) (h1 : a^2+s^2=1) (h2 : b^2+t^2=1) :
  a^2+b^2-2*a*b*(a*b-s*t)=(a*t+b*s)^2 := by grind

theorem cone_amgm (u v X Y : F) (h1 : u^2+X^2=1) (h2 : v^2+Y^2=1) :
  2*(1+u*v-X*Y)-(u+v)^2=(X-Y)^2 := by grind

end Ring
section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

private theorem sq (x : F) : 0 ≤ x^2 := OrderedRing.sq_nonneg

theorem amgm_midpoint (M u v : F) (hM : 0 ≤ M) :
  0 ≤ M*(u^2+v^2-2*u*v) := by
  have h := OrderedRing.mul_nonneg hM (sq (u-v))
  grind

theorem block_lower (a c H rho : F) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hH : 0 ≤ H) (hr : 0 ≤ rho)
    (h : (a^2+H)*(c^2+H) ≤ (rho+H)^2) : a*c ≤ rho := by
  have h1 := OrderedRing.mul_nonneg hH (sq (a-c))
  by_cases hh : a*c ≤ rho
  · exact hh
  · exfalso
    have h2 := OrderedRing.mul_nonneg ha hc
    have h3 := OrderedRing.mul_pos (show 0 < a*c-rho by grind)
        (show 0 < a*c+rho+2*H by grind)
    grind

-- If rho >= A and rho >= B, then rho^2 >= A*B.
theorem max_ge_geom (rho A B : F) (hr : 0 ≤ rho) (hA : 0 ≤ A)
    (h1 : A ≤ rho) (h2 : B ≤ rho) : A*B ≤ rho^2 := by
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h2 hA
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right h1 hr
  grind

theorem signed_matching (H q s rho C Cp Cq : F) (hq : 0 ≤ q)
    (_hs : 0 ≤ s) (_hC : 0 ≤ C) (hmin : C ≤ Cq)
    (hR : q+s=rho+H) (h : H*(Cp-C) ≤ rho*C) :
    0 ≤ -H*Cp+q*Cq+s*C := by
  have h1 := OrderedRing.mul_nonneg hq (show 0 ≤ Cq-C by grind)
  have he : (q+s)*C=(rho+H)*C := congrArg (fun x => x*C) hR
  grind

end Ordered
end FermatWeberEndpoint4
#print axioms FermatWeberEndpoint4.matching_difference
#print axioms FermatWeberEndpoint4.matching_order
#print axioms FermatWeberEndpoint4.minimum_bracket
#print axioms FermatWeberEndpoint4.polynomial_scaling
#print axioms FermatWeberEndpoint4.block_product
#print axioms FermatWeberEndpoint4.cone_square
#print axioms FermatWeberEndpoint4.cone_amgm
#print axioms FermatWeberEndpoint4.amgm_midpoint
#print axioms FermatWeberEndpoint4.block_lower
#print axioms FermatWeberEndpoint4.max_ge_geom
#print axioms FermatWeberEndpoint4.signed_matching
