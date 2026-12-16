import Std
set_option maxHeartbeats 2000000
namespace MiddleShell77

def Q (a b : Rat) := a+2*b-2*a*b
def N (a b : Rat) := 3*a*a*b-2*a*a-6*a*b+3*a+3*b
def P (a b : Rat) := a*a*b*b-2*a*a*b+a*a-4*a*b*b+2*a*b+3*b*b
def P1 (a b : Rat) := 3*(1-a)*(1-a)*b*b+a*(2-3*a)*b+a*a
def U (a b : Rat) := b*(1-a)*(1-a)+2*a-a*a

-- Numerators of q-r and q-2/3 are manifestly positive.
theorem q_minus_r (a b : Rat) :
  2*N a b-3*Q a b*(1-a)=a*(3-a) := by
  unfold N Q
  grind

theorem q_minus_two_thirds (a b : Rat) :
  2*N a b-2*Q a b=2*(1-a)*(2*a*(1-b)+b*(1-a)) := by
  unfold N Q
  grind

theorem radial_margin (a b : Rat) :
  P a b-a*b*Q a b=P1 a b := by
  unfold P Q P1
  grind

-- Cross-multiplied positive mass for the low-side power slice.
-- q=2N/(3Q), sigma=(3qb/2-(b-a))/(3a).
theorem slice_mass (a b : Rat) :
  let r := 1-a
  let t := 1-b
  let qn := 2*N a b
  let qd := 3*Q a b
  let sigN := qn*b-2*Q a b*(b-a)
  -- sigma = sigN/(6*a*Q), equivalently denominator 2*a*qd.
  12*(qn-r*qd)*sigN*r + 2*a*t*(3*qn*qn-12*qn*r*qd+8*r*r*qd*qd)
    = 24*a*U a b*P1 a b := by
  unfold N Q U P1
  grind

-- Matching the general stress coefficients from the rational formulas.
theorem constant_match (a b : Rat) :
  let r := 1-a
  let qn := 2*N a b
  let d := 3*Q a b
  let ln := a*P a b
  3*((-2)*b*r*r*d+(3*qn*b/2+(b-a)*d)*r-qn*(b-a)/2)=3*ln-b*a*a*d := by
  unfold N Q P
  grind

theorem linear_match (a b : Rat) :
  let r := 1-a
  let qn := 2*N a b
  let d := 3*Q a b
  let ln := a*P a b
  a*((-4)*b*r*d+3*qn*b/2+(b-a)*d)=2*b*a*a*d-3*ln := by
  unfold N Q P
  grind

theorem shell_decomp (a b q h p : Rat) :
  let R := 1-a+a*h
  let D := b-a
  let z := q*b*R/2
  let c := R*D/3
  let f0 := (-2)*b*R*R+(3*q*b/2+D)*R-q*D/2
  (q-4*R*p)*(b*R-D*p)=2*p*f0+2*z-6*(z+c)*p+12*c*p*p := by
  grind

-- Derivative numerator of B=2N/(aP), in b.
theorem derivative_b (a b : Rat) :
  let nb := 3*a*a-6*a+3
  let pb := 2*a*a*b-2*a*a-8*a*b+2*a+6*b
  nb*P a b-N a b*pb =
    -(3-a)*(1-a)*(3*(1-a)*(1-a)*b*b+a*(6-4*a)*b+a*a) := by
  unfold N P
  grind

#print axioms q_minus_r
#print axioms q_minus_two_thirds
#print axioms radial_margin
#print axioms slice_mass
#print axioms constant_match
#print axioms linear_match
#print axioms shell_decomp
#print axioms derivative_b
end MiddleShell77
