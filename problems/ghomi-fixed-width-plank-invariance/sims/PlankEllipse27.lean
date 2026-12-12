import Std

/-! Scalar checks for the full-support fixed-width plank counterexample.
The complex-analytic mean-value argument and Radon change of variables are
proved in the accompanying manuscript, not formalized here. -/
namespace PlankEllipse27

theorem annulusBound : (49 : Rat) / 64 < 7/9 := by decide +kernel

theorem sqrtBound : 1 + (49 : Rat)/64 < (4/3)*(4/3) := by decide +kernel

theorem tailThreshold : (64 : Rat)/81 < 15/16 := by decide +kernel

theorem widthThreshold : (3 : Rat)/2 < 2 := by decide +kernel

theorem mobiusReal (q u v : Rat) (h : u*u+v*v=1) :
  (1+2*q*u+q*q)*(1-q*u) = (1+q*u)*(1-q*q)+2*q*q*v*v := by
  have h' : q*q*(u*u+v*v) = q*q := by rw [h]; grind
  grind

theorem mobiusImag (q u v : Rat) :
  (1+2*q*u+q*q)*(-q*v) = q*v*(1-q*q)-2*q*v*(1+q*u) := by grind

theorem capSum (a x h : Rat) :
  a*(x+1)+a*(1-x-h) = a*(2-h) := by grind

theorem capUnit (a x h : Rat) (ha : a*(2-h)=1) :
  a*(x+1)+a*(1-x-h) = 1 := by rw [capSum, ha]

#print axioms annulusBound
#print axioms sqrtBound
#print axioms tailThreshold
#print axioms widthThreshold
#print axioms mobiusReal
#print axioms mobiusImag
#print axioms capSum
#print axioms capUnit
end PlankEllipse27
