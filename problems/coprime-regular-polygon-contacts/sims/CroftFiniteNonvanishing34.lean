import CroftMannExceptions34
import CroftCyclotomicBezout34

/-!
# Complete finite nonvanishing after the Mann reduction

This module combines the unbounded arithmetic classification with the explicit
Bezout/primitive-root certificates.  No finite enumeration or cyclotomic-root
nonvanishing assumption remains in its statement.

External: Mann's theorem and the argument yielding n dividing 60 from a putative
zero gap; the exact multiplicative order of exp(i*j*pi/n); and the trigonometric
identity translating the gap to orientationPolynomial.  This is not a proof of
the unresolved all-residue orientation-persistence assertion.
-/

namespace CroftFiniteNonvanishing34

open Lean.Grind
open CroftMannExceptions34 CroftCyclotomicBezout34

/-- Every arithmetic case left by the Mann reduction has a nonzero six-term
orientation polynomial at every root of the actual required exact order. -/
theorem mann_reduced_orientation_nonzero {R : Type} [Field R] [IsCharP R 0]
    (n j K : Nat) (heligible : Eligible n j K) (zeta : R)
    (horder : PrimitiveOrder (2*n / Nat.gcd j (2*n)) zeta) :
    orientationPolynomial K zeta ≠ 0 := by
  have hrows := complete_exception_classification n j K heligible
  rcases hrows with h1 | h2 | h3 | h4
  · obtain ⟨hn,hj,hK,_⟩ := h1
    subst n; subst j; subst K
    change PrimitiveOrder 40 zeta at horder
    exact primitive40_orientation7_nonzero zeta horder
  · obtain ⟨hn,hj,hK,_⟩ := h2
    subst n; subst j; subst K
    change PrimitiveOrder 60 zeta at horder
    exact primitive60_orientation5_nonzero zeta horder
  · obtain ⟨hn,hj,hK,_⟩ := h3
    subst n; subst j; subst K
    change PrimitiveOrder 120 zeta at horder
    exact primitive120_orientation9_nonzero zeta horder
  · obtain ⟨hn,hj,hK,_⟩ := h4
    subst n; subst j; subst K
    change PrimitiveOrder 120 zeta at horder
    exact primitive120_orientation5_nonzero zeta horder

end CroftFiniteNonvanishing34

#print axioms CroftFiniteNonvanishing34.mann_reduced_orientation_nonzero
#check CroftFiniteNonvanishing34.mann_reduced_orientation_nonzero
