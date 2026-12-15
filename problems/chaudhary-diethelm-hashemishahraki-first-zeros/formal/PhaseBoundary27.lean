import Std
namespace PhaseBoundary27

/-- Signed low-frequency cut: multiply the bracket by t, keeping terms
    through degree two in 1/t (k is the derivative index adjustment). -/
theorem signed_first (d t k : Rat) :
  -d*(t*t+k*t)+(1+d)*(t+2*k) =
  t*(1-d*t)+(1-k)*d*t+2*k*(1+d) := by grind

/-- Recenter at T, where d=1/(T+b). -/
theorem recenter (d T b x : Rat) (h : d*(T+b)=1) :
    1-d*(T+x)=d*(b-x) := by grind

/-- Exact first three coefficients in the signed tail, with t powers cleared. -/
theorem signed_second (d z : Rat) :
    -d*(1+2*z+6*z*z+24*z*z*z) +
      (1+d)*z*(1+4*z+18*z*z+96*z*z*z) =
    -d+(1-d)*z+(4-2*d)*z*z+(18-6*d)*z*z*z+
      96*(1+d)*z*z*z*z := by grind

/-- Algebra for the coefficient 4(b-x)+16 after recentering. -/
theorem second_recenter (b x z : Rat) :
    (b-x-1) + 4*(1+(b-x)*z) + 18*z*(1+(b-x)*z)-2*z =
    b+3-x+(4*(b-x)+16)*z+18*(b-x)*z*z := by grind

/-- Values of the next coefficient and its x derivative at the fold. -/
def correction (b x l : Rat) : Rat :=
    4*(b-x)+16-(b+3-x)*(9*l+b+2*x)

def correctionDx (b x l : Rat) : Rat :=
    -4+(9*l+b+2*x)-2*(b+3-x)

theorem fold_coefficient (l : Rat) : correction (-2) 0 l = 10-9*l := by
  unfold correction; grind

theorem fold_derivative (l : Rat) :
    correction (-2) 0 l + correctionDx (-2) 0 l = 2 := by
  unfold correction correctionDx; grind

/-- Tilt-covariance identity for two ordered support values. -/
theorem tilt_cross (a b p q u v : Rat) :
    (p*a+q*b)*(p*u+q*v)-(p+q)*(p*a*u+q*b*v)=p*q*(b-a)*(u-v) := by grind

/-- Its sign for increasing observable and decreasing tilt. -/
theorem tilt_nonneg (a b p q u v : Rat)
    (hab : a ≤ b) (huv : v ≤ u) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    0 ≤ (p*a+q*b)*(p*u+q*v)-(p+q)*(p*a*u+q*b*v) := by
  rw [tilt_cross]
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hp hq) (by grind)) (by grind)

end PhaseBoundary27
#print axioms PhaseBoundary27.signed_first
#print axioms PhaseBoundary27.recenter
#print axioms PhaseBoundary27.signed_second
#print axioms PhaseBoundary27.second_recenter
#print axioms PhaseBoundary27.fold_coefficient
#print axioms PhaseBoundary27.fold_derivative
#print axioms PhaseBoundary27.tilt_cross
#print axioms PhaseBoundary27.tilt_nonneg
