import Std

set_option autoImplicit false
set_option cbv.maxSteps 100000000

-- Cross-multiplied conditional drift of m(m+n-2) under the normalized
-- Gegenbauer up/down chain. Here degree=m+1 and dimension=k+2.
theorem drift_numerator (m k : Nat) :
    (m + 1 + k) * (2 * (m + 1) + k + 1) =
      (m + 1) * (2 * m + k + 1) + (k + 1) * (2 * (m + 1) + k) := by
  grind

-- First-order generating-function summation, after clearing r^2:
-- e*((r^3-r)-2*(r-1))-(r^3-r)+e = -3*e*(r-1), e=1-1/r^2.
theorem asymptotic_polynomial (r : Int) :
    (r*r-1)*(r*r*r-3*r+3)-r*r*(r*r*r-r) =
      -3*(r*r-1)*(r-1) := by
  grind

#print axioms drift_numerator
#print axioms asymptotic_polynomial

-- Cross-multiplied Jacobi up/down derivative identity; k=t+1.
theorem jacobi_drift_numerator (t p q : Nat) :
    (2*t+p+q)*(2*t+2+q) =
      (2*t+2)*(2*t+p) + q*(4*t+2+p+q) := by
  grind

-- Algebra behind the angular expectation bound; z stands for n*p_{j,0}.
theorem angular_upper_margin (j p q z : Int) :
    (2*j-1)*(q+2) - (2*q*j+q+2-2*(p+q)+2*z) =
      2*p+4*j-4-2*z := by
  grind

theorem fixed_p_limit_constant (p : Int) :
    3*(3*p+7)-4*(3*p+9) = -3*(p+5) := by
  grind

-- Proportional-dimension threshold factor, after clearing denominators.
theorem limit_factor (r w : Int) :
    r*r*(w*w+1-2*w)-w*w =
      (r*(w-1)-w)*(r*(w-1)+w) := by
  grind

-- The balanced half-long case reduces to a reciprocal quartic.
theorem balanced_quartic (r : Int) :
    (r*r+1)*(r-1)*(r-1)-2*r*r =
      r*r*r*r-2*r*r*r-2*r+1 := by
  grind

#print axioms jacobi_drift_numerator
#print axioms angular_upper_margin
#print axioms fixed_p_limit_constant
#print axioms limit_factor
#print axioms balanced_quartic

namespace JacobiReplay

def weights (p q k : Nat) : Rat × Rat × Rat := Id.run do
  let n := p+q
  if k == 0 then
    return ((q : Rat)/(n : Rat), (p : Rat)/(n : Rat), 0)
  let a := (↑((2*k+n-2)*(2*k+q)) : Rat) / ↑((4*k+n-2)*(4*k+n))
  let c := (↑(2*k*(2*k+p-2)) : Rat) / ↑((4*k+n-4)*(4*k+n-2))
  return (a, 1-a-c, c)

def interval (p q : Nat) (r : Rat) (J : Nat) : Rat × Rat := Id.run do
  let e := 1-1/(r*r)
  let mut prev : Rat × Rat × Rat := (0,0,0)
  let mut cur : Rat × Rat × Rat := (1,0,0)
  let mut P : Array Rat := #[1]
  for k in [:J] do
    let (a,b,c) := weights p q k
    let (R,R1,R2) := cur
    let (S,S1,S2) := prev
    let nxt := (((1-b*e)*R-c*e*e*S)/a,
      ((1-b*e)*R1-b*R-c*(2*e*S+e*e*S1))/a,
      ((1-b*e)*R2-2*b*R1-c*(2*S+4*e*S1+e*e*S2))/a)
    let l : Rat := ↑(k+1)
    let W := l*nxt.1-e*nxt.2.1
    let Wp := (l-1)*nxt.2.1-e*nxt.2.2
    P := P.push (2*l-1-2*e*Wp/W)
    prev := cur
    cur := nxt
  let mut prob : Array Rat := #[1]
  let mut total : Rat := 0
  let mut majorant : Rat := 0
  let mut d : Rat := 1/2
  let mut power := e
  for i in [:J] do
    let j := i+1
    let mut nxt : Array Rat := Array.replicate (j+1) 0
    for k in [:j] do
      let (a,b,c) := weights p q k
      nxt := nxt.modify (k+1) (· + a*prob[k]!)
      nxt := nxt.modify k (· + b*prob[k]!)
      if k > 0 then
        nxt := nxt.modify (k-1) (· + c*prob[k]!)
    prob := nxt
    let mut val : Rat := 0
    for k in [:j+1] do
      val := val + prob[k]! * P[k]!
    total := total+d*power*val
    majorant := majorant+d*power*(↑(2*j-1) : Rat)
    power := power*e
    d := d*(↑(2*j-1) : Rat)/↑(2*j+2)
  let tail := r-1-majorant
  return (total,total+tail)

-- The analytic manuscript proves that the true series lies in interval.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem two_long10_lower : (interval 2 8 (21/10) 5).2 < 1 := by decide_cbv
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem two_long10_upper : 1 < (interval 2 8 3 5).1 := by decide_cbv

#print axioms two_long10_lower
#print axioms two_long10_upper
end JacobiReplay
