import ZeroFree112
namespace NormalizeTest112
open ZeroFree112
-- All primitive elements have exactly one of their signs in reps.
theorem sign_coverage : ∀ v : Fin 27, v.val % 3 ≠ 0 →
  ((reps.contains v.val) != (reps.contains (negP v.val))) = true := by decide
-- Negation is involutive throughout the finite group.
theorem neg_involution : ∀ v : Fin 27, negP (negP v.val) = v.val := by decide
#print axioms sign_coverage
#print axioms neg_involution
end NormalizeTest112
