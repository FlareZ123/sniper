import Lean
import Std

/-- The scalar inequality controlling the error in replacing a truncated
bridge by the normalized full bridge. Here a is the squared norm ratio. -/
theorem projectionProductIdentity (a t : Rat) :
    a*(1-t)^2-(a-t^2)*(1-a)=(a-t)^2 := by grind

/-- Exact discriminant for the weakened pointwise envelope. -/
theorem shallowLineIdentity (h m k x : Rat) :
    4*(m^2+k^2)*((h+m*x)^2-k^2*x*(1-x)) =
      (2*(m^2+k^2)*x+2*h*m-k^2)^2 +
      k^2*(4*h*(h+m)-k^2) := by grind

/-- If x<=1/3 and y>=2/3, the squared full-bridge correlation is <=1/4.
This identity exposes the two nonnegative terms after clearing denominators. -/
theorem separatedCorrelationIdentity (x y : Rat) :
    (1-x)*y-4*x*(1-y)=(y-2/3)*(1+3*x)+2*(1/3-x) := by grind

/-- All rational constants used by the alignment and reverse-endpoint proofs. -/
theorem shallowParameters :
    let h : Rat := 61/250
    let H : Rat := 5671/20000
    let alpha : Rat := 6/25
    let s : Rat := 1029/2000
    let eps : Rat := 1/50
    let delta := H-h
    let m := 1/(4*H)-H+delta/alpha
    0<h ∧ h<H ∧ 0<alpha ∧ alpha<1/3 ∧ 0<m ∧
    4*h*(h+m) ≥ (1-eps)^2 ∧ eps<h^2 ∧ eps<1/16 ∧
    1/2≤s ∧ s≤1 ∧ H+h≥1/2 ∧ H+h-delta*(1-s)≥1/2 ∧
    16*h*h*(1+delta*delta)≥(1-4*h*delta)^2 ∧
    delta*alpha/2 = 2373/500000 ∧
    delta*alpha/2-21627/5000000 = 2103/5000000 ∧
    (h+m/5)^2 < (1/5)*(1-1/5) := by
  dsimp
  repeat' first | apply And.intro | grind

#print axioms projectionProductIdentity
#print axioms shallowLineIdentity
#print axioms separatedCorrelationIdentity
#print axioms shallowParameters
