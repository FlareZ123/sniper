import Std

namespace ExponentP283

-- The scaled polynomial identities used to reduce the orbit payoff.
theorem normalizer (P Q : Int) :
    P*Q - 1 = Q*(P-1)+(Q-1) := by grind

theorem boundary_identity (P Q : Int) :
    (P-1)*Q+Q-1 = P*Q-1 := by grind

theorem odds_lower (p : Int) (hp : p ≥ 3) : p*p-2 > 2*p := by
  have h : p*(p-2) ≥ p := by
    have h1 : p-2 ≥ 1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ p by omega)
    simpa using h2
  grind

-- Cubic endpoint identity, with denominators cleared.
theorem cubic_endpoint (p y : Int) :
  (2*p*p*y - 6*p*y*y + 4*y*y*y) -
  (p*p+1)*(2*y - 6*y*y + 4*y*y*y) +
  (2*y - 6*p*y*y + 4*p*p*y*y*y) =
  6*(p-1)*(p-1)*y*y := by grind

end ExponentP283
#print axioms ExponentP283.normalizer
#print axioms ExponentP283.boundary_identity
#print axioms ExponentP283.odds_lower
#print axioms ExponentP283.cubic_endpoint
