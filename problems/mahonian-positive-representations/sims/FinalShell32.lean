import Std

-- All-order identities below are polynomial identities in abstract q and q^i.
-- No claim of a formalized permutation or Laurent-polynomial transfer theorem.
theorem twoCutPlus (q u z : Int) :
    q*(1-u)*(1+z)*(1+q*q*u*z)
      +(1-q)*(1+q*u*z)*(1+q*q*u*z)
      +(1-q)*q*u*(1+z)*(1+q*z)
    = (1-q*q*u)*(1+q*z)*(1+q*u*z) := by grind

theorem twoCutMinus (q u z : Int) :
    q*q*((q*q+z)*(1+z)*(1+q*u*z)
      -q*(q+z)*(1+u*z)*(1+q*q*u*z))
      +q*(1-q)*z*(q*q+z)*(1+q*q*q*q*u*u*z)
      +(1-q)*z*(q*q*q*q*u+z)*(1+q*q*u*z)
    = (1-q*q*q*q*u)*z*(q*q+z)*(1+q*q*u*z) := by grind

-- [i], q^i and [i+1] are represented by a, 1+(q-1)*a, a+q^i.
theorem oneCutBase (q a z : Int) :
    let u := 1+(q-1)*a
    q*a*(1+q*u*z)+q*u*(1+z)+(1+u*z)
      = (a+u+q*u)*(1+u*z) := by grind

#print axioms twoCutPlus
#print axioms twoCutMinus
#print axioms oneCutBase
