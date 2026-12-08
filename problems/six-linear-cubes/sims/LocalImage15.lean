import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

-- Scalar Euler identity for two homogeneous gradients after gauge elimination.
theorem euler_minor_int (q f q1 f1 q2 f2 q3 f3 q4 f4 x1 x2 x3 x4 : Int)
    (hq : x1*q1+x2*q2+x3*q3+x4*q4=2*q)
    (hf : x1*f1+x2*f2+x3*f3+x4*f4=3*f) :
    x1*(q1*f1-f1*q1)+x2*(q1*f2-f1*q2)+
    x3*(q1*f3-f1*q3)+x4*(q1*f4-f1*q4)=q1*(3*f)-f1*(2*q) := by
  grind

-- Determinant of the three rows at a normalized pair 0,1.
theorem normalized_vandermonde_int (a b c y : Int) :
    a*(2*b*(3*c*y*y)-2*c*y*(3*b)) = 6*a*b*c*y*(y-1) := by
  grind

-- Tangent vector supported on a pair of indices.
theorem pair_tangent_int (a b g r s : Int) (ha : a=g*r) (hb : b=g*s) :
    a*s+b*(-r)=0 ∧
    a*s^2+b*(-r)^2=g*r*s*(r+s) := by
  grind

-- Expansion around the binary indicator, after eliminating the quadratic equation.
theorem node_expansion_int (s l qplus qminus c : Int)
    (hq : s+2*l+qplus+qminus=0) :
    2*(s+3*l+3*qplus+c) = -s+3*(qplus-qminus)+2*c := by
  omega

-- The exact cubic and quadratic expansions on one coordinate.
theorem coordinate_expansion_int (w z : Int) :
    w*(1+z)^2=w+2*w*z+w*z^2 ∧
    w*(1+z)^3=w+3*w*z+3*w*z^2+w*z^3 := by
  grind

-- Three perturbation exponents cover the valuation classes modulo three.
theorem residue_coverage_nat (e d n : Nat) :
    (2*e+d)%3=n%3 ∨ (2*(e+1)+d)%3=n%3 ∨ (2*(e+2)+d)%3=n%3 := by
  omega

-- Quantitative arithmetic: the uniform parameter bounds imply all local margins.
theorem local_margins_nat (h v2 v3 c e d beta : Nat)
    (hc : 1 ≤ c)
    (he : 3*h+v2+v3+c ≤ e)
    (he' : e ≤ 3*h+v2+v3+c+2)
    (hd : d ≤ 3*h+v2)
    (hb : beta ≤ 3*h+v2) :
    2*beta < 2*e+d ∧
    beta+c ≤ e ∧
    d+v3+c ≤ e ∧
    v3+2*e+d+c ≤ 9*h+3*v2+3*v3+3*c+4 ∧
    2*(v2+v3+6*h+(9*h+3*v2+3*v3+3*c+4)-1)+1 =
      30*h+8*(v2+v3)+6*c+7 := by
  omega

#print axioms euler_minor_int
#print axioms normalized_vandermonde_int
#print axioms pair_tangent_int
#print axioms node_expansion_int
#print axioms coordinate_expansion_int
#print axioms residue_coverage_nat
#print axioms local_margins_nat
