import Lean
import Std

/-- The order forced by good mixed pairs always contains a shared-centre triple. -/
theorem orderedThree (a b c d : Int) (h1 : a < d) (h2 : b < c) :
    (a ≤ b ∧ b < c) ∨ (b ≤ a ∧ a < d) := by omega

/-- Outer same-sign covariance and linear endpoint thresholds split into two
    half terms, with a nonnegative squared remainder. -/
theorem outerSplit (h delta x v : Rat) :
    2*((h+delta*x)*(h+delta*v)-x*v) -
      ((h^2+2*h*delta*x-(1-delta^2)*x^2)+
       (h^2+2*h*delta*v-(1-delta^2)*v^2)) =
      (1-delta^2)*(x-v)^2 := by grind

/-- Weighted Young splitting is a useful variant when the apex regions are asymmetric. -/
theorem outerSplitYoung (h delta x v r : Rat) (hr : r ≠ 0) :
    r*(2*((h+delta*x)*(h+delta*v)-x*v) -
      ((h^2+2*h*delta*x-(1-delta^2)*r*x^2)+
       (h^2+2*h*delta*v-(1-delta^2)*v^2/r))) =
      (1-delta^2)*(r*x-v)^2 := by grind

/-- The cubic correction cancels across the reflected central apex. -/
theorem centreOdd (k l y : Rat) :
    k*(y-1/2)+l*(y-1/2)^3 + (k*((1-y)-1/2)+l*((1-y)-1/2)^3) = 0 := by grind

/-- Exact expansion of the ordered +,-,+ witness Gram inequality. -/
theorem tripleExpansion (t A B C X Y Z J K M u v q : Rat) :
    (t*A+B+t*C)^2 - (t^2*X+Y+t^2*Z-2*t*J-2*t*K+2*t^2*M) =
    (t^2*(A^2-X+u)+(B^2-Y)/2+2*t*(A*B+J)+q)+
    (t^2*(C^2-Z+v)+(B^2-Y)/2+2*t*(B*C+K)-q)+
    t^2*(2*(A*C-M)-u-v) := by grind

/-- Clearing the reverse-endpoint denominators matches the exact checker. -/
theorem reversedNorms (a x y d : Rat) (ha : 1-a ≠ 0) (hd : d ≠ 0) :
    ((1-a)*d)^2*((x-a)*(1-x)/(1-a)+y*(d-y)/d-2*(x-a)*(d-y)/((1-a)*d)) =
      (x-a)*(1-x)*(1-a)*d^2+y*(d-y)*(1-a)^2*d-2*(x-a)*(d-y)*(1-a)*d := by grind

#print axioms orderedThree
#print axioms outerSplit
#print axioms outerSplitYoung
#print axioms centreOdd
#print axioms tripleExpansion
#print axioms reversedNorms

/-- Exact parameters of the stronger roof and its area saving. -/
theorem orderedParameters :
    let h : Rat := 21/100
    let H : Rat := 5671/20000
    let alpha : Rat := 23/100
    let eps : Rat := 3/100
    let delta := H-h
    let m := 1/(4*H)-H+delta/alpha
    0<h ∧ h<H ∧ H<1 ∧ 0<alpha ∧ alpha<1/3 ∧ 0<m ∧
    0<eps ∧ eps<h^2 ∧ eps<1/16 ∧
    4*h*(h+m) ≥ (1-eps)^2 ∧
    delta*alpha/2 = 33833/4000000 ∧
    delta*alpha/2-2373/500000 = 14849/4000000 := by
  dsimp
  repeat' first | apply And.intro | grind

#print axioms orderedParameters
