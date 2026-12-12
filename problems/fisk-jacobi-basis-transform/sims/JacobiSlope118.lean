import Std

namespace JacobiSlope118

-- Coefficient of x^(n-1) in the Jacobi differential equation.
theorem subleading_factor (n s : Rat) :
    n*(n+s+1)-(n-1)*(n-2)-(s+2)*(n-1)=2*n+s := by grind

-- With s=0, for n>0 the second coefficient has the constant ratio
-- (alpha-beta)/2 to the leading coefficient.
theorem subleading_sum_zero (n alpha beta l m : Rat) (hn : 0 < n)
    (h : 2*n*m=n*(alpha-beta)*l) : 2*m=(alpha-beta)*l := by
  have hn0 : n != 0 := by grind
  have hh : n*(2*m-(alpha-beta)*l)=0 := by grind
  have ht := Rat.mul_eq_zero.mp hh
  grind

-- Endpoint derivative: n(n+s+1)=(n(n-1))+(s+2)n.
theorem endpoint_euler (n s : Rat) :
    n*(n+s+1)=n*(n-1)+(s+2)*n := by grind

-- a in (1/2,5/6) means a subdominant algebraic contribution,
-- but the derivative-ratio amplification z^(1-delta) diverges.
theorem critical_exponents (a : Rat) (hlo : 1/2<a) (hhi : a<5/6) :
    0<3*a-3/2 ∧ 3*a-3/2<1 ∧ a-3/2-1 < -2*a := by grind

-- The leading algebraic exponent in the scaled symbol at infinity
-- dominates its oscillatory exponent exactly when the sum is negative.
theorem leading_exponents (s : Rat) (hlo : -1<s) (hhi : s<0) :
    0<(s+1)/2 ∧ (s+1)/2 < (1:Rat)/2 ∧
    -(s+1)> -1 := by grind

theorem infinity_nu (s : Rat) :
    (s+1)/2+(s+2)/2-(s+1)-1-1+1/2 = -1 := by grind

-- The quadratic approximation at a perturbed double zero is nonzero
-- at every real displacement if the perturbation lifts its minimum.
theorem lifted_double_zero (c d x : Rat) (hc : 0<c) (hd : 0<d) :
    0<c*x*x+d := by
  have hx : 0<=x*x := by
    by_cases h : 0<=x
    · exact Rat.mul_nonneg h h
    · have hnx : 0<=-x := by grind
      have h := Rat.mul_nonneg hnx hnx
      grind
  have hp := Rat.mul_nonneg (show 0<=c by grind) hx
  grind

#print axioms subleading_factor
#print axioms subleading_sum_zero
#print axioms endpoint_euler
#print axioms critical_exponents
#print axioms leading_exponents
#print axioms infinity_nu
#print axioms lifted_double_zero

end JacobiSlope118
