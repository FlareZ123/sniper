import Std

namespace CriticalAiry20

-- Polynomial identity; substituting the invariant p,q,r,x satisfying
-- q^2 - 2*p*r + x*p^2 + 1 = 0 leaves a square modulus.
theorem modulusIdentity (p q r x : Int) :
    p^3 * (4 * ((2*r-x*p)*((r-x*p)^2+x)+q*(r-x*p)*p-2*q)+p^3)
      - (p^3-x*p^2*q+q^3-3*q)^2 - (-x*p^2+3*q^2-1)^2
    = (q^2-2*p*r+x*p^2+1) *
      (-4*p^4*x^2-2*p^3*q+8*p^3*r*x+3*p^2*q^2*x-4*p^2*r^2-p^2*x-2*p*q^2*r-2*p*r-q^4-2*q^2-1) := by grind

-- Taylor-tail arithmetic, after all positive denominator factors are cleared.
theorem tailRatio : 3 * (64 : Nat)^3 * 100^3 < 99^3 * 2398^2 := by decide
theorem cBound : 50+42 < (2 : Nat)^7 := by decide
theorem dBound : (2 : Nat)^56+42*50 < 2^57 := by decide
theorem gBound : (2 : Nat)^86 + 2^73 + 2^61 + 2^31 < 2^88 := by decide
theorem hBound : (2 : Nat)^177 + 2^176 < 2^178 := by decide
theorem localTail : (2 : Nat)^178 * 64 * 2^67 < 63 * 64^41 := by decide

#print axioms modulusIdentity
#print axioms tailRatio
#print axioms cBound
#print axioms dBound
#print axioms gBound
#print axioms hBound
#print axioms localTail

end CriticalAiry20
