import Std
open Lean.Grind

namespace AUEvenCarrier15

theorem square_into_field {R : Type} [CommRing R]
    (a b alpha eps : R) (h2 : (2:R)=0) (he : eps^2=0) :
    (a+b*(alpha+eps))^2 = (a+b*alpha)^2 := by grind

theorem normalized_product {R : Type} [CommRing R]
    (z w eps : R) (he : eps^2=0) :
    (1+z*eps)*(1+w*eps)=1+(z+w)*eps := by grind

theorem normalized_involution {R : Type} [CommRing R]
    (z eps : R) (he : eps^2=0) (h2 : (2:R)=0) :
    (1+z*eps)^2=1 := by grind

theorem normalized_label_unique {K : Type} [Field K]
    (z w lam : K) (h0 : lam=1) (h1 : lam*z=w) : z=w := by grind

theorem two_coordinate_span {K : Type} [CommRing K]
    (a b c d u v invdet : K) (hinv : invdet*(a*d-b*c)=1) :
    a*(invdet*(d*u-c*v)) + c*(invdet*(a*v-b*u)) = u ∧
    b*(invdet*(d*u-c*v)) + d*(invdet*(a*v-b*u)) = v := by grind

theorem root_threshold (H Q q index : Nat) (hH : H>0)
    (hQ : Q=H*index) (hidx : 2*index < q-1) :
    2*(Q-1) < H*(q-1) := by
  have h := Nat.mul_lt_mul_of_pos_left hidx hH
  have h' : H*(2*index)=2*Q := by rw [hQ]; ac_rfl
  rw [h'] at h
  omega

theorem multiplier_excess (d : Nat) (hd : d≥3) : 2*d-2>d := by omega

theorem q8d3 : 2^8*(8-1) > 2*(8^3-1) := by decide
theorem q16d4 : 2^15*(16-1) > 2*(16^4-1) := by decide
theorem q32d4 : 2^20*(32-1) > 2*(32^4-1) := by decide
theorem q32d5 : 2^25*(32-1) > 2*(32^5-1) := by decide

#print axioms square_into_field
#print axioms normalized_product
#print axioms normalized_involution
#print axioms normalized_label_unique
#print axioms two_coordinate_span
#print axioms root_threshold
#print axioms multiplier_excess
#print axioms q8d3
#print axioms q16d4
#print axioms q32d4
#print axioms q32d5
end AUEvenCarrier15
