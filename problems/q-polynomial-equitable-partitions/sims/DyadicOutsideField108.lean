import Std

namespace DyadicOutsideField108

-- At a sum that is again first, conjugating the two inputs changes
-- the sign relative to conjugating the output.  This scalar gate is
-- expressed after clearing all nonzero denominators.
theorem sign_obstruction (z : Int) (hz : z ≠ 0) (h : z = -z) : False := by omega

-- The plus-sign graph in a normalized symmetric conference matrix of
-- order n=4a would have n-1 vertices and odd degree (n-2)/2.
theorem conference_handshake (a edges : Nat)
    (ha : 1 <= a) (h : 2*edges=(4*a-1)*(2*a-1)) : False := by
  have h1 : (4*a-1)%2=1 := by omega
  have h2 : (2*a-1)%2=1 := by omega
  have hm : ((4*a-1)*(2*a-1))%2=1 := by
    rw [Nat.mul_mod,h1,h2]
  omega

-- A dyadic square root is rational at even exponent and is a rational
-- multiple of sqrt(2) at odd exponent; check the underlying factorization.
theorem power_even (u : Nat) : 2^(2*u)=(2^u)*(2^u) := by
  rw [show 2*u=u+u by omega,Nat.pow_add]

theorem power_odd (u : Nat) : 2^(2*u+1)=2*((2^u)*(2^u)) := by
  rw [Nat.pow_succ,power_even]
  omega

#print axioms sign_obstruction
#print axioms conference_handshake
#print axioms power_even
#print axioms power_odd

end DyadicOutsideField108
