import Std

namespace ExceptionRational88

-- Degree and precision comparison for the full-group exceptional parameters.
theorem precision (e k m b : Nat) (hk : k ≥ 3)
    (hm : m = e+k) (hb : 2*b+k = 8*e+3)
    (h : 4*e > 11*k+3) : 3*k+3 < m ∧ 3*k+3 < b-2*m := by
  omega

theorem leadingMultiplier (e : Nat) : 0 < 5*e+4 ∧ 5*e+4 < 9*e+5 := by omega

theorem nextBranch (e : Nat) (he : e ≥ 10) : 4*e > 11*3+3 := by omega

-- This is the actual leading coefficient computation, after extracting
-- the square C_lead^2 from the common numerator.
theorem leadingIdentity (a e B : Int) :
    2*B*(-2*a) + 3*(e*B)*(-2*a) + a*(e*B) =
      -a*B*(5*e+4) := by
  grind

-- Algebra behind the second-order coefficient lifting.
theorem liftIdentity (r A B x Q Z : Int)
    (hr : r*r = B+x*Q) (hZ : r*A+1 = Z) :
    1-B*A*A = 2*Z-Z*Z+x*Q*A*A := by
  grind

-- Algebra behind the derivative of r^2 and the first Q equation.
theorem firstIdentity (J Q B DQ c R H r : Int)
    (hH : H*r = J*Q+B*DQ) (hR : R = r*r) :
    J*Q+3*c*R+2*H*r = 3*J*Q+2*B*DQ+3*c*r*r := by
  grind

#print axioms precision
#print axioms leadingMultiplier
#print axioms nextBranch
#print axioms leadingIdentity
#print axioms liftIdentity
#print axioms firstIdentity
end ExceptionRational88
