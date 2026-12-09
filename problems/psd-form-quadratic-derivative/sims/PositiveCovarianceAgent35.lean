import Std

/-! Rational algebra for the positive-covariance threshold equivalence,
its exact four-variable fixed-weight counterexample, and the nonregular
pair-incidence moment lift.  Real cone separation and apolar arguments
are proved in the companion manuscript. -/
namespace PositiveCovarianceAgent35

-- The sixth power contributes 6!/2! times its quartic-symbol value.
theorem sextic_factor : 6*5*4*3 = (360 : Nat) := by decide

theorem cancel_weight (b q : Rat) (hq : q ≠ 0) :
    360*q*(b/(360*q)) = b := by
  have h : (360 : Rat)*q ≠ 0 := by grind
  grind

theorem cancellation (b q r : Rat) (hq : q ≠ 0) :
    -b*r + (360*q*(b/(360*q)))*r = 0 := by
  rw [cancel_weight b q hq]
  grind

-- In the N=16 atom endpoint, the separating quadratic only needs NSD.
theorem endpoint_eval (a s : Rat) :
    360*a+24*(15*a-2*(s-a)) = 48*(16*a-s) := by grind

theorem endpoint_le (a s : Rat)
    (h : 360*a+24*(15*a-2*(s-a)) ≤ 0) : 16*a ≤ s := by grind

-- A genuine completely positive unit-diagonal Gram matrix with an
-- isolated vertex 0, c13=3/5, c23=4/5 and c12=0.
theorem gram_norm : (3/5 : Rat)^2 + (4/5 : Rat)^2 = 1 := by grind

def T (a b d c01 c02 c03 c12 c13 c23 : Rat) : Rat :=
  (2+12*c03)+a*a*(2+12*c01)+b*b*(2+12*c02)
  -4*a*(c01+c03+c13)-4*b*(c02+c03+c23)+4*a*b*(c01+c02+c12)
  +2*d*((2+12*c03)-a*(2+12*c01)-b*(2+12*c02))+30*d*d

theorem fixed_weight_failure (a b d : Rat) (h : a*a+b*b=1) :
    T a b d 0 0 0 0 a b = 4*d*(1-a-b)+30*d*d := by
  unfold T
  grind

theorem explicit_failure :
    T (3/5) (4/5) (1/50) 0 0 0 0 (3/5) (4/5) = -1/50 := by
  unfold T
  grind

theorem sphere_pairing :
    T (3/5) (4/5) (1/50) (1/3) (1/3) (1/3) (1/3) (1/3) (1/3) = 2059/250 := by
  unfold T
  grind

theorem strict_failure :
    (9999/10000 : Rat)*(-1/50) + (1/10000)*(2059/250) + 120/12000
      = -2867/312500 := by grind

-- The two-independent-incidence calculation, discarding coincident draws.
theorem pair_residual (p W c : Rat) (hp : p ≠ 0) :
    2+12*c - (2*W*c+2*p*p+4*p*c-8*c*c)/p
      = 2*(1-p)+(8-2*W/p)*c+8*c*c/p := by grind

theorem pure_consumed (m p W r s2 : Rat) (hp : p ≠ 0) :
    (2*W*p+6*p*p-8*((p-r)^2+s2))/p
      + 2*(m-1)*(1-p)+(8-2*W/p)*r+8*s2/p
      = 2*W-2*m*p+2*(m-1)+(24-2*W/p)*r-8*r*r/p := by grind

theorem pure_normalized (m p C x : Rat) (hp : p ≠ 0) :
    2*(m*p-C)-2*m*p+2*(m-1)
      +(24-2*(m*p-C)/p)*(p*x)-8*(p*x)*(p*x)/p
      = 2*(m-1)+(24-2*m)*p*x-8*p*x*x-2*C*(1-x) := by grind

theorem pure_budget (m p C x : Rat) :
    30-(2*(m-1)+(24-2*m)*p*x-8*p*x*x-2*C*(1-x))
      = 2*(16-m)*(1-p*x)+8*p*x*(1+x)+2*C*(1-x) := by grind

theorem pair_complete_square (m p y : Rat) :
    2*(1-p)+p*((10-2*m)*y+8*y*y)
      = 8*p*(y-(m-5)/8)^2+2*(1-p)-p*(m-5)^2/8 := by grind

theorem pair_endpoint (m y : Rat) :
    (10-2*m)*y+8*y*y-(18-2*m) = (1-y)*(2*m-18-8*y) := by grind

#print axioms sextic_factor
#print axioms cancel_weight
#print axioms cancellation
#print axioms endpoint_eval
#print axioms endpoint_le
#print axioms gram_norm
#print axioms fixed_weight_failure
#print axioms explicit_failure
#print axioms sphere_pairing
#print axioms strict_failure
#print axioms pair_residual
#print axioms pure_consumed
#print axioms pure_normalized
#print axioms pure_budget
#print axioms pair_complete_square
#print axioms pair_endpoint
end PositiveCovarianceAgent35
