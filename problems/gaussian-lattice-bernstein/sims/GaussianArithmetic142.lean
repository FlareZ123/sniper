import Std

/-!
Kernel-checked scalar identities supporting Agent142's real-polynomial lattice
packing and translated cubic classification. Lean 4.36.0-rc2 with Std.
These are not a formalization of rational integer-node interpolation,
p-adic valuation, or the Fock correspondence; those are analytical proofs
in the linked research manuscript.
-/

namespace GaussianArithmetic142

/-- Vandermonde numerator identity for three quadratic sample values. -/
theorem quadratic_vandermonde (a b c x y z : Int) :
    (a*x*x+b*x+c)*(y-z)
      +(a*y*y+b*y+c)*(z-x)
      +(a*z*z+b*z+c)*(x-y)
      = a*(x-y)*(x-z)*(y-z) := by
  grind

/-- Denominator-free polynomial identity underlying cubic depression. -/
theorem cubic_depressed_clear_denominators
    (a b c D sigma : Int) :
    3*a*(c*D*D+2*b*sigma*D+3*a*sigma*sigma)
      -(b*D+3*a*sigma)*(b*D+3*a*sigma)
      =D*D*(3*a*c-b*b) := by
  grind

/-- Exact rational cubic depressed-linear-coefficient invariance. -/
theorem cubic_depressed_invariant
    (a b c D sigma : Rat) (ha : a != 0) (hD : D != 0) :
    (c+2*b*sigma/D+3*a*sigma*sigma/(D*D))
      - ((b/D+3*a*sigma/(D*D))*(b/D+3*a*sigma/(D*D)))
        / (3*(a/(D*D)))
      =c-b*b/(3*a) := by
  grind

/-- Exact rational arithmetic for the constructive cubic lattice labels. -/
theorem cubic_sample_lattice_identity
    (N j q : Int) (hN : (N:Rat) != 0) :
    (N:Rat)^3 *
      (((j:Rat)/(N:Rat))^3
        + ((q:Rat)/(N:Rat)^2)*((j:Rat)/(N:Rat)))
      = (j:Rat)^3+(q:Rat)*(j:Rat) := by
  grind

/-- The matching first-coordinate label is an integer square multiple. -/
theorem cubic_sample_first_label
    (N j : Int) (hN : (N:Rat) != 0) :
    (N:Rat)^3 * ((j:Rat)/(N:Rat)) = (N:Rat)^2*(j:Rat) := by
  grind

end GaussianArithmetic142

#print axioms GaussianArithmetic142.quadratic_vandermonde
#print axioms GaussianArithmetic142.cubic_depressed_clear_denominators
#print axioms GaussianArithmetic142.cubic_depressed_invariant
#print axioms GaussianArithmetic142.cubic_sample_lattice_identity
#print axioms GaussianArithmetic142.cubic_sample_first_label
