import Lean
namespace CriticalInteger18

-- At the stationary root, the non-special successive-budget increment is positive.
theorem slope_factor (x a y : Int) (h : 2*x*y=1+y*y) :
  2*a*x-1-a*a = (a-y)*(2*x-a-y) := by grind

-- The special residue step changes sign at the indicated quadratic.
theorem special_step (q u : Int) :
  (1+u)*(1+q*u) - (2+2*(q+1)*u+u*u) = (q-1)*u*u-(q+1)*u-1 := by grind

theorem root_shift (h t : Int) :
  h*(1+t)*(1+t)-(h+2)*(1+t)-1 = h*t*(1+t)-3-2*t := by grind

-- Simplification of the derivative of the first correction; denominators cleared.
theorem rounding_derivative (h x y P : Int) (hp : P=1+y*y) (hx : 2*x*y=P) :
  2*((2*y+x+(2-h)*y)*P*P + 2*(h-1)*y*(x*y+y*y)*P
    +(h-1)*(-h*y*y*y+3*x*y*y)*P + 2*(h-1)*(h-2)*x*y*y*y*y)
    = (2*x+3*(h+1)*y)*P*P := by
  grind

-- Cross-multiplied rational brackets (all denominators positive).
theorem q4_bracket : (3:Int)*1847^2-5*1847*1000-1000000<0 ∧
  0<(3:Int)*1848^2-5*1848*1000-1000000 ∧
  (2848:Int)^3*2847 < (2000:Int)^3*8388 := by decide

theorem q5_bracket : (4:Int)*1651^2-6*1651*1000-1000000<0 ∧
  0<(4:Int)*1652^2-6*1652*1000-1000000 ∧
  (2652:Int)^4*2651 < (2000:Int)^4*9255 := by decide

theorem q6_bracket : (5:Int)*1530^2-7*1530*1000-1000000<0 ∧
  0<(5:Int)*1531^2-7*1531*1000-1000000 ∧
  (2531:Int)^5*2530 < (2000:Int)^5*10180 := by decide

theorem q7_bracket : (6:Int)*1448^2-8*1448*1000-1000000<0 ∧
  0<(6:Int)*1449^2-8*1449*1000-1000000 ∧
  (2449:Int)^6*2448 < (2000:Int)^6*11136 := by decide

theorem q3_bracket : (2:Int)*2224^2-4*2224*1000-1000000<0 ∧
  0<(2:Int)*2225^2-4*2225*1000-1000000 ∧
  (3224:Int)^2*3225 > (2000:Int)^2*7675 := by decide

#print axioms slope_factor
#print axioms special_step
#print axioms root_shift
#print axioms rounding_derivative
#print axioms q4_bracket
#print axioms q5_bracket
#print axioms q6_bracket
#print axioms q7_bracket
#print axioms q3_bracket
end CriticalInteger18
