import Std

namespace FermatWeberInterior4
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

section Ring
variable {F : Type} [CommRing F]

theorem reciprocal_expansion (q m : F) (h : 2*q-1=2*m*q^2) :
  8*q=4+2*m+4*m^2*q^2*(2*q+1) := by grind

theorem centered_second_moment (a r c1 c2 c3 c4 : F)
    (h : c1+c2+c3+c4=2*a) :
    (2*c1-r)^2+(2*c2-r)^2+(2*c3-r)^2+(2*c4-r)^2 =
    4*(c1^2+c2^2+c3^2+c4^2-2*a*r+r^2) := by grind

theorem chord_constant_factor (r : F) :
  7*(2-r)^3-9*(4-r)*(1-r^2)=(1-2*r)*(8*r^2-35*r+20) := by grind

theorem time_margin (t : F) :
  7-9*t+2*t^2=(1-t)*(7-2*t) := by grind

theorem spectral_error_margin (g : F) :
  25*g-20*g-g^2=g*(5-g) := by grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

theorem chord_constant (r : F) (_hr : 0 ≤ r) (h : 2*r ≤ 1) :
    9*(4-r)*(1-r^2) ≤ 7*(2-r)^3 := by
  have h1 : 0 ≤ 1-2*r := by grind
  have h2 : 0 ≤ 8*r^2-35*r+20 := by
    have hs : 0 ≤ r^2 := OrderedRing.sq_nonneg
    grind
  have hm := OrderedRing.mul_nonneg h1 h2
  have hf := chord_constant_factor r
  grind

theorem moment_lower (a r k M : F) (ha : 0 ≤ a) (_hr : 0 ≤ r)
    (hr2 : r^2 ≤ 1/4) (hk : k ≤ 7/18)
    (hM : a*(1-r^2/4-r^2*k/2) ≤ M) : 8*a/9 ≤ M := by
  have hp := OrderedRing.mul_le_mul_of_nonneg_left hk (show 0 ≤ r^2 from OrderedRing.sq_nonneg)
  have ht := OrderedRing.mul_le_mul_of_nonneg_right hr2 (show 0 ≤ (4:F)/9 by grind)
  have h0 : 0 ≤ 1-r^2/4-r^2*k/2-8/9 := by grind
  have h1 := OrderedRing.mul_nonneg ha h0
  grind

theorem time_bound (t : F) (_ht : 0 ≤ t) (h1 : t ≤ 1) :
    t-2*t^2/9 ≤ 7/9 := by
  have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 7-2*t by grind)
  have hf := time_margin t
  grind

theorem spectral_bound (g E : F) (hg : 0 ≤ g) (hg4 : g ≤ 4)
    (hE : 0 ≤ E) (h : 5*E ≤ g) : 4*E+E^2 ≤ g := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h hE
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h hg
  have h3 := OrderedRing.mul_nonneg hg (show 0 ≤ 5-g by grind)
  grind

end Ordered

-- Denominator-cleared rational comparisons for the printed constants.
theorem taylor_constant :
    (64*50309120+99*4879681 : Nat) < 768*4879681 := by decide

theorem threshold_constant : (5*48^2 : Nat) ≤ 4*3000 := by decide

theorem near_collinear_constant : (5*(80*96+15*3000) : Nat) < 3000*96 := by decide

theorem away_collinear_constant : (5*(256+24*3000) : Nat) < 3000^2 := by decide

theorem gain_margin : (64*9 : Nat) > 7*81 := by decide

end FermatWeberInterior4
#print axioms FermatWeberInterior4.reciprocal_expansion
#print axioms FermatWeberInterior4.centered_second_moment
#print axioms FermatWeberInterior4.chord_constant_factor
#print axioms FermatWeberInterior4.time_margin
#print axioms FermatWeberInterior4.spectral_error_margin
#print axioms FermatWeberInterior4.chord_constant
#print axioms FermatWeberInterior4.moment_lower
#print axioms FermatWeberInterior4.time_bound
#print axioms FermatWeberInterior4.spectral_bound
#print axioms FermatWeberInterior4.taylor_constant
#print axioms FermatWeberInterior4.threshold_constant
#print axioms FermatWeberInterior4.near_collinear_constant
#print axioms FermatWeberInterior4.away_collinear_constant
#print axioms FermatWeberInterior4.gain_margin
