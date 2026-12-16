import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace SplitRulingHeight58

-- At a zero-subset node, F - (3/2)Q has quadratic term
-- (3/2)(2x-1)y^2 after the weighted constant and linear terms cancel.
theorem nodeExpansion (x y : Int) (hx : x*x = x) :
    2*(x+y)^3 - 3*(x+y)^2 = -x + 3*(2*x-1)*y^2 + 2*y^3 := by
  have h : x=0 ∨ x=1 := by
    have hz : x*(x-1)=0 := by grind
    rcases Int.mul_eq_zero.mp hz with h | h <;> omega
  rcases h with h | h <;> rw [h] <;> grind

-- On a double-plus-simple ruling, varying only the simple factor
-- gives an affine target, including after clearing denominators.
theorem doubleRootAffine (c l m dl dm t : Int) (hl : dl=0) :
    c*(l+t*dl)^2*(m+t*dm) = c*l^2*m + t*(c*l^2*dm) := by
  subst dl
  grind

-- A rational ruling direction remains isotropic under arbitrary affine variation.
theorem fixedRuling (u v r s dr ds t : Int) :
    (u*(r+t*dr))*(v*(s+t*ds))-(u*(s+t*ds))*(v*(r+t*dr)) = 0 := by
  grind

-- If the adjugate identity gives h | D times each coordinate,
-- a Bezout witness for primitive coordinates gives h | D.
theorem primitiveDivisor (h D a b c d p q r s : Int)
    (hp : a*p+b*q+c*r+d*s=1)
    (ha : h ∣ D*a) (hb : h ∣ D*b) (hc : h ∣ D*c) (hd : h ∣ D*d) : h ∣ D := by
  obtain ⟨i,hi⟩ := ha
  obtain ⟨j,hj⟩ := hb
  obtain ⟨k,hk⟩ := hc
  obtain ⟨l,hl⟩ := hd
  refine ⟨i*p+j*q+k*r+l*s, ?_⟩
  calc
    D = D*(a*p+b*q+c*r+d*s) := by rw [hp]; omega
    _ = (D*a)*p+(D*b)*q+(D*c)*r+(D*d)*s := by grind
    _ = h*(i*p+j*q+k*r+l*s) := by rw [hi,hj,hk,hl]; grind

-- Distinct rationals with positive denominator have nonzero integer
-- cross determinant. In a dyadic denominator shell its absolute
-- numerator is at least one, producing separation >= 1/(4U^2).
theorem crossGap (p q r s : Int) (h : p*s ≠ r*q) :
    p*s-r*q ≥ 1 ∨ p*s-r*q ≤ -1 := by omega

-- Cubic scaling is compatible with biform scaling after exact normalization.
theorem scaledTarget (k z h F : Int) (hn : h^3*z=F) :
    h^3*(k^3*z)=k^3*F := by rw [←hn]; grind

#print axioms nodeExpansion
#print axioms doubleRootAffine
#print axioms fixedRuling
#print axioms primitiveDivisor
#print axioms crossGap
#print axioms scaledTarget

end SplitRulingHeight58
