import Std
import Lean

namespace SunTwist111
open Lean.Grind

-- Algebraic identities hold over the actual arbitrary field, not just integers.
def det3 {F : Type} [CommRing F] (a b c d e f g h i : F) : F :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem vandermonde3 {F : Type} [CommRing F] (x y z : F) :
    det3 (x*x) x 1 (y*y) y 1 (z*z) z 1 = (x-y)*(x-z)*(y-z) := by
  unfold det3; grind

theorem row_replacement_sum {F : Type} [CommRing F]
    (a b c d e f g h i u v w : F) :
    det3 (a*u) (b*v) (c*w) d e f g h i +
    det3 a b c (d*u) (e*v) (f*w) g h i +
    det3 a b c d e f (g*u) (h*v) (i*w) =
    (u+v+w)*det3 a b c d e f g h i := by
  unfold det3; grind

theorem row_replacement_nonzero {F : Type} [Field F]
    (a b c d e f g h i u v w : F)
    (hdet : det3 a b c d e f g h i ≠ 0) (hs : u+v+w ≠ 0) :
    det3 (a*u) (b*v) (c*w) d e f g h i ≠ 0 ∨
    det3 a b c (d*u) (e*v) (f*w) g h i ≠ 0 ∨
    det3 a b c d e f (g*u) (h*v) (i*w) ≠ 0 := by
  have h := row_replacement_sum a b c d e f g h i u v w
  grind

theorem pair_saturation_numerator {F : Type} [CommRing F] (h x : F)
    (hc : 2*h+1 = 0) (hx : x+1 ≠ 0) : (h+1)*x-h ≠ 0 := by
  grind

theorem trace_saturation_numerator {F : Type} [CommRing F] (d : F)
    (hc : 3*d=1) (hd : d-1 ≠ 0) : 3*d*d-1 ≠ 0 := by
  grind

theorem trace_three_reciprocals {F : Type} [Field F] (d : F)
    (h0 : d ≠ 0) (h1 : d+1 ≠ 0) (h2 : d-1 ≠ 0) :
    ((d+1)⁻¹ + d⁻¹ + (d-1)⁻¹)*(d*(d+1)*(d-1)) = 3*d*d-1 := by
  have ha := Field.mul_inv_cancel h0
  have hb := Field.mul_inv_cancel h1
  have hc := Field.mul_inv_cancel h2
  grind

theorem trace_saturation_nonzero {F : Type} [Field F] (d : F)
    (h0 : d ≠ 0) (h1 : d+1 ≠ 0) (h2 : d-1 ≠ 0) (hc : 3*d=1) :
    (d+1)⁻¹+d⁻¹+(d-1)⁻¹ ≠ 0 := by
  have ht := trace_three_reciprocals d h0 h1 h2
  have hn := trace_saturation_numerator d hc h2
  grind

def geom {F : Type} [CommRing F] (x : F) : Nat → F
  | 0 => 0
  | n+1 => geom x n + x^n

theorem geom_identity {F : Type} [CommRing F] (x : F) (m : Nat) :
    (x-1)*geom x m=x^m-1 := by
  induction m with
  | zero => simp [geom]; grind
  | succ m ih =>
    simp only [geom]
    have hp := Semiring.pow_succ x m
    grind

theorem geom_nonzero {F : Type} [CommRing F] (x : F) (m : Nat)
    (h : x^m ≠ 1) : geom x m ≠ 0 := by
  have he := geom_identity x m
  grind

theorem translated_pair_new {F : Type} [CommRing F] (a b : F)
    (ha : a ≠ 0) (hb : b ≠ 0) (h2 : a+a ≠ 0) :
    (b ≠ 0 ∧ b ≠ a) ∨ (a+b ≠ 0 ∧ a+b ≠ a) := by
  grind

theorem twisted_odd_three_large (m s t w : Int)
    (hm : 3 ≤ m) (hs : 2 ≤ s) (ht : t ≤ s) (hw : 1 ≤ w) :
    (2*m+1)*(s+t+w-2)-2 ≤
      (1+m*(s-1))*(m+1)+(m+1)*(m+1)*(w-1)+m*(t-w) := by
  have h0 : 0 ≤ m*(m-3) := Int.mul_nonneg (by omega) (by omega)
  have he0 : m*(m-3)=m*m-3*m := by grind
  have h1 : 0 ≤ (s-2)*(m*m-2*m-2) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (w-1)*(m*m-m) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ (s-t)*(m+1) := Int.mul_nonneg (by omega) (by omega)
  have he : (1+m*(s-1))*(m+1)+(m+1)*(m+1)*(w-1)+m*(t-w)-
      ((2*m+1)*(s+t+w-2)-2) =
      m*(m-3)+(s-2)*(m*m-2*m-2)+(w-1)*(m*m-m)+(s-t)*(m+1) := by grind
  omega

theorem twisted_five_three_repair (s t w : Int) (hw : w ≤ s) :
    5*(s+t+w-2)-2 ≤ 2*(2*s+2*t+w-4)+(2*s+t+2*w-4) := by omega

theorem twisted_three_large (s t w d r : Int)
    (hs : 2 ≤ s) (ht : t ≤ s) (hd : 3 ≤ d) (hr : w-1 ≤ r) :
    3*(s+t+d+r)-8 ≤ 2*d*s+4*r+t-w := by
  have h : 0 ≤ (2*d-5)*(s-2) := Int.mul_nonneg (by omega) (by omega)
  have he : 2*d*s+4*r+t-w-(3*(s+t+d+r)-8) =
      (2*d-5)*(s-2)+2*(s-t)+(r-w+1)+(d-3) := by grind
  omega

theorem twisted_odd_two_labels (m s t : Int) (ht : t ≤ s) :
    (2*m+1)*(s+t-2)-2 ≤ 2*(m*(s+t-2)+s-2) := by
  have he : 2*(m*(s+t-2)+s-2)-((2*m+1)*(s+t-2)-2)=s-t := by grind
  omega

-- Genuine obstruction to relying solely on the top cycle coefficient.
-- n=4,k=3,lambda=24 in F_53 has order 13; u=lambda+lambda^{-1}.
theorem top_coefficient_can_vanish :
    (24 : Int)^13 % 53 = 1 ∧ (24 : Int) ≠ 1 ∧
    (24 * 42 : Int) % 53 = 1 ∧
    let u : Int := (24+42)%53
    (-2*u^3+5*u^2-2)%53=0 := by decide

#print axioms vandermonde3
#print axioms row_replacement_sum
#print axioms row_replacement_nonzero
#print axioms pair_saturation_numerator
#print axioms trace_saturation_numerator
#print axioms trace_three_reciprocals
#print axioms trace_saturation_nonzero
#print axioms geom_identity
#print axioms geom_nonzero
#print axioms translated_pair_new
#print axioms twisted_odd_three_large
#print axioms twisted_five_three_repair
#print axioms twisted_three_large
#print axioms twisted_odd_two_labels
#print axioms top_coefficient_can_vanish
end SunTwist111
