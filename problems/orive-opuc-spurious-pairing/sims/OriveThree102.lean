import Std

/-! Independent scalar checks for the three-simple-node OPUC collision.
The real/complex analytic steps, IFT, Baire and Rouche are in the manuscript.
The polynomial identities below are over Rat; they are characteristic-zero
ring identities, so their application over R/C follows by the same expansion. -/
namespace OriveThree102

-- The low block at a real node 1 and a conjugate pair. The real parts
-- of w and w*conj(a) are u and v; c = Re(a).
theorem quadraticLowBlock (z c u v : Rat) :
    z*z - 2*c*z + 1 + (z-1)*(2*u*z-2*v) =
      (1+2*u)*z*z - 2*(c+u+v)*z + (1+2*v) := by grind

-- At theta = pi/2, u^2+v^2=1. The discriminant equals 4(1-2s-s^2).
theorem baseDiscriminant (u v : Rat) (h : u*u+v*v=1) :
    4*(u+v)*(u+v)-4*(1+2*u)*(1+2*v) =
      4*(1-2*(u+v)-(u+v)*(u+v)) := by grind

-- This is d/dpsi of the discriminant at the base angle, using u'=-v,v'=u.
theorem baseDiscriminantDerivative (u v : Rat) :
    8*(u+v)*(u-v)-4*((-2*v)*(1+2*v)+(1+2*u)*(2*u)) =
      -8*(1+u+v)*(u-v) := by grind

-- Homogeneous completed-square identity: no division hypothesis needed.
theorem discriminantSquare (a b c z : Rat) :
    4*a*(a*z*z+b*z+c) = (2*a*z+b)*(2*a*z+b)-(b*b-4*a*c) := by grind

-- At a moving center r=-b/(2a), the low block has no linear term.
theorem centeredQuadratic (a b c r x : Rat) (h : 2*a*r+b=0) :
    a*(r+x)*(r+x)+b*(r+x)+c = a*x*x+(a*r*r+b*r+c) := by grind

theorem centeredValue (a b c r : Rat) (h : 2*a*r+b=0) :
    4*a*(a*r*r+b*r+c) = -(b*b-4*a*c) := by grind

-- For the double cluster, the first-order partner law is not a translation.
theorem ghostFactors (t r : Rat) : t*t-2*r*t=t*(t-2*r) := by grind

theorem ghostAtShift (r : Rat) (h : r ≠ 0) : r*r-2*r*r ≠ 0 := by
  have h1 : r*r-2*r*r= -(r*r) := by grind
  rw [h1]
  grind

-- For a linear low block with root r the partner limit is t-r.
theorem isolatedLinearShift (t r a : Rat) : a*t-r*a = a*(t-r) := by grind

-- Partner numerator cancellation; checked after clearing denominators.
theorem wronskian (N N1 L L1 F F1 q : Rat) :
    N*(F*L1-q*F*L)-(F*N1-N*F1)*L-(F1-q*F)*N*L =
      F*(N*L1-N1*L) := by grind

theorem highBlock (z q L L1 H H1 V : Rat) :
    z*((L+V*H)*L1)-(z*L1+q*V*H+z*V*H1)*L =
      V*(z*H*L1-z*H1*L-q*H*L) := by grind

-- Simplicity/nonzero constant at the coalesced one-node test f=(z-1)^3.
theorem oneNodeOrigin (n k : Int) (hk : 1 ≤ k) (hkn : k ≤ n) :
    -(k*(k-1))+(n+2)*k>0 := by
  have h : -(k*(k-1))+(n+2)*k=k*(n+3-k) := by grind
  rw [h]
  exact Int.mul_pos (by omega) (by omega)

theorem oneNodeOne (k : Int) (hk : 1 ≤ k) : k*(k-1)+7*k>0 := by
  have h : k*(k-1)+7*k=k*(k+6) := by grind
  rw [h]
  exact Int.mul_pos (by omega) (by omega)

#print axioms quadraticLowBlock
#print axioms baseDiscriminant
#print axioms baseDiscriminantDerivative
#print axioms discriminantSquare
#print axioms centeredQuadratic
#print axioms centeredValue
#print axioms ghostFactors
#print axioms ghostAtShift
#print axioms isolatedLinearShift
#print axioms wronskian
#print axioms highBlock
#print axioms oneNodeOrigin
#print axioms oneNodeOne
end OriveThree102
