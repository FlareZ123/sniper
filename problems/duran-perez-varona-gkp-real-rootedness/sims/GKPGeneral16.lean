import Std

namespace GKPGeneral16
open Lean.Grind Std

section Ring
variable {A : Type} [CommRing A]

-- T=2x(1+x)D+beta+(beta+gamma)x.
def a (x : A) := 2*x*(1+x)
def b (beta gamma x : A) := beta+(beta+gamma)*x

theorem reflection_a (x : A) : a (-1-x) = a x := by unfold a; grind
theorem reflection_b (beta gamma x : A) : b beta gamma (-1-x) = -b gamma beta x := by
  unfold b; grind

theorem gauge_b (beta gamma x z : A) (h : x*(1-z)=z) :
    (b beta gamma x-beta)*(1-z)=(beta+gamma)*z := by
  unfold b; grind

theorem correction (beta gamma x : A) :
    a x*(beta+gamma)-(2+4*x)*b beta gamma x =
      -2*(beta*(1+x)^2+gamma*x^2) := by
  unfold a b; grind

-- At a zero of TF, the T^2+c expression times F equals the
-- log-derivative-mass bracket times F^2. No divisions or real-root assumptions.
theorem quadratic_identity (a ap b bp f fp fpp s c : A)
    (hz : a*fp+b*f=0) (hs : fpp*f-fp^2= -f^2*s) :
    (a*(a*fpp+(ap+b)*fp+bp*f)+c*f)*f =
      (c-a^2*s+a*bp-ap*b)*f^2 := by
  have h1 := congrArg (fun z => z*(a*fp-b*f)) hz
  have h2 := congrArg (fun z => z*(ap+b)*f) hz
  have h3 := congrArg (fun z => a^2*z) hs
  grind

end Ring

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
  [IsLinearOrder A] [OrderedRing A]

-- For complex w=s+it with |s|,|t|<=1/10, the numerator n and denominator d
-- of Re(1-w)^(-2)=n/d^2 satisfy d>0 and 2n>d^2.
theorem separated_cluster (s t : A)
    (hs0 : -1 ≤ 10*s) (hs1 : 10*s ≤ 1)
    (ht0 : -1 ≤ 10*t) (ht1 : 10*t ≤ 1) :
    0 < (1-s)^2+t^2 ∧
      ((1-s)^2+t^2)^2 < 2*((1-s)^2-t^2) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 10*(1-s)-9 by grind)
    (show 0 ≤ 10*(1-s)+9 by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 11-10*(1-s) by grind)
    (show 0 ≤ 11+10*(1-s) by grind)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ 1-10*t by grind)
    (show 0 ≤ 1+10*t by grind)
  have h4 : 0 ≤ t^2 := OrderedRing.sq_nonneg
  have hn : 4 ≤ 5*((1-s)^2-t^2) := by grind
  have hd : 50*((1-s)^2+t^2) ≤ 61 := by grind
  have hp : 0 < (1-s)^2+t^2 := by grind
  have h5 := OrderedRing.mul_nonneg (show 0 ≤ 61-50*((1-s)^2+t^2) by grind)
    (show 0 ≤ 61+50*((1-s)^2+t^2) by grind)
  exact ⟨hp, by grind⟩

-- The two endpoint clusters contribute at least
-- 2J((1+x)^2+x^2), which is at least J for J>=0.
theorem two_endpoint_mass (j x : A) (hj : 0 ≤ j) :
    j ≤ 2*j*((1+x)^2+x^2) := by
  have h : 0 ≤ (1+2*x)^2 := OrderedRing.sq_nonneg
  have h' := OrderedRing.mul_nonneg hj h
  grind

theorem correction_nonpos (beta gamma x : A) (hb : 0 ≤ beta) (hg : 0 ≤ gamma) :
    a x*(beta+gamma)-(2+4*x)*b beta gamma x ≤ 0 := by
  rw [correction]
  have h1 := OrderedRing.mul_nonneg hb (show 0 ≤ (1+x)^2 from OrderedRing.sq_nonneg)
  have h2 := OrderedRing.mul_nonneg hg (show 0 ≤ x^2 from OrderedRing.sq_nonneg)
  grind

end Ordered

-- Distinct, strictly increasing spectral adjacent ratios when d>0.
-- The inequality is cross-multiplied; no accidental truncation at index zero.
theorem spectrum_ratio (d k : Rat) :
    (d+2*k)*(d+2*k+4) < (d+2*k+2)^2 := by grind

theorem root_budget (d j : Nat) (h : 2*j ≤ d) :
    2*j+(d-2*j+2)=d+2 := by omega

#print axioms reflection_a
#print axioms reflection_b
#print axioms gauge_b
#print axioms correction
#print axioms quadratic_identity
#print axioms separated_cluster
#print axioms two_endpoint_mass
#print axioms correction_nonpos
#print axioms spectrum_ratio
#print axioms root_budget
end GKPGeneral16
