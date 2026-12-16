import Std
open Lean.Grind

namespace AUMoorePoisson89

-- A three-column determinant, with rows supplied separately.
def det3 (R : Type) [CommRing R]
    (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

-- Fixed other columns, highest-row term of the last column.
theorem leading3 (R : Type) [CommRing R]
    (x y X Y XX YY z Z ZZ : R) :
    det3 R x y z X Y Z XX YY ZZ =
      (x*Y-y*X)*ZZ+(y*XX-x*YY)*Z+(X*YY-Y*XX)*z := by
  dsimp [det3]
  grind

-- Column basis change for the top and lower Moore determinants.
theorem columnAdd3 (R : Type) [CommRing R]
    (a b c d e f g h i u : R) :
    det3 R (a+u*b) b c (d+u*e) e f (g+u*h) h i =
      det3 R a b c d e f g h i := by
  dsimp [det3]
  grind

theorem columnAdd2 (R : Type) [CommRing R] (a b c d u : R) :
    (a+u*b)*d-b*(c+u*d)=a*d-b*c := by grind

-- For r=3, q=2 the subspace polynomial is
-- T(T-x)(T-y)(T-x-y), as follows from the additive recurrence.
theorem subspacePoly4 (R : Type) [CommRing R] (h2 : (2:R)=0) (T x y : R) :
    T*(T-x)*(T-y)*(T-x-y) =
      (T*T-x*T)*(T*T-x*T)-(y*y-x*y)*(T*T-x*T) := by
  have h : T*(T-x)*(T-y)*(T-x-y) -
      ((T*T-x*T)*(T*T-x*T)-(y*y-x*y)*(T*T-x*T)) =
      (T*T-x*T)*(2*y*(y-T)) := by grind
  rw [h2] at h
  grind

-- Rank-two rational parametrization, with denominators cleared.
theorem param2 (R : Type) [CommRing R] (h2 : (2:R)=0) (t : R) :
    t*t-t*t*t*t = t*t*(1-t)*(1-t) := by
  have h : t*t-t*t*t*t-t*t*(1-t)*(1-t) = 2*t*t*t*(1-t) := by grind
  rw [h2] at h
  grind

-- Exponent cancellation in the relative factorial-moment contribution.
theorem relativeExponent (r d m s ell a z t defect : Int)
    (hs : r*d=m+s) (ht : t=r*a-defect) (he : ell=a+z) :
    d*t-m*a-s*ell = -d*defect-s*z := by grind

-- Numerical exponent threshold; this is integer arithmetic only.
theorem threshold (r L : Int) (hr : 2≤r) (hL : 4≤L) :
    4*r*r*(L+1)*(L+1)-8*r*r*L*L ≤ -2*L := by
  have hr0 : 0≤r := by omega
  have hL0 : 0≤L := by omega
  have hrr : 0≤r*r := Int.mul_nonneg hr0 hr0
  have hrr1 : 1≤r*r := by
    have hr1 : 1≤r := by omega
    have h := Int.mul_le_mul hr1 hr1 (by decide : (0:Int)≤1) hr0
    simpa using h
  have h1 : 0≤L*(L-4) := Int.mul_nonneg hL0 (by omega)
  have h2 : 0≤4*(r*r) := Int.mul_nonneg (by decide) hrr
  have h3 := Int.mul_nonneg h2 h1
  have h4 := Int.mul_nonneg h2 (show 0≤L-1 by omega)
  have h5 : 0≤4*(r*r)-2 := by omega
  have h6 := Int.mul_nonneg h5 hL0
  have hid : 8*r*r*L*L-4*r*r*(L+1)*(L+1)-2*L =
      4*(r*r)*(L*(L-4))+4*(r*r)*(L-1)+(4*(r*r)-2)*L := by grind
  omega

#print axioms leading3
#print axioms columnAdd3
#print axioms columnAdd2
#print axioms subspacePoly4
#print axioms param2
#print axioms relativeExponent
#print axioms threshold
end AUMoorePoisson89
