import Std
open Lean.Grind Std
set_option warningAsError true

namespace Resonance24
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Polynomial version of the sharp bound; avoids dividing by a density.
theorem resonance_square (h k x : R) (hpos : 0 < h)
    (hc : h*h + k*k = 1) : 0 ≤ (1+h)*x*x - 2*k*x + (1-h) := by
  have h1 : 0 < 1+h := by grind
  have hsq : 0 ≤ (((1+h)*x-k)^2 : R) := OrderedRing.sq_nonneg
  have he : (1+h)*((1+h)*x*x-2*k*x+(1-h)) = ((1+h)*x-k)^2 := by grind
  have hp : 0 ≤ (1+h)*((1+h)*x*x-2*k*x+(1-h)) := he.symm ▸ hsq
  rcases OrderedRing.mul_nonneg_iff.mp hp with hp | hp
  · exact hp.2
  · have := hp.1; grind

-- Exact cross-multiplied form of 2x(k-x)/D <= 1/h - 1.
theorem density_bound (h k x : R) (hpos : 0 < h)
    (hc : h*h + k*k = 1) :
    h*(2*x*(k-x)) ≤ (1-h)*(1-2*k*x+x*x) := by
  have hs := resonance_square h k x hpos hc
  have he : (1-h)*(1-2*k*x+x*x)-h*(2*x*(k-x)) = (1+h)*x*x-2*k*x+(1-h) := by grind
  have hp : 0 ≤ (1-h)*(1-2*k*x+x*x)-h*(2*x*(k-x)) := he.symm ▸ hs
  grind

#print axioms resonance_square
#print axioms density_bound
end Resonance24
