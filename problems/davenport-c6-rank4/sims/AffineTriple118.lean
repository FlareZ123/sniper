import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

private def f (a k c x y : Int) : Int :=
  -2*a^3-a^2*(x+y)+a*(x^2-3*x*y+y^2)+c+x^3-x^2*y-x*y^2+y^3+k*(-a+x+y)
private def d (a k x y z : Int) : Int :=
  -a^2-3*a*x+a*(y+z)+k-x^2-x*(y+z)+y^2+y*z+z^2

theorem omissionPolynomial (a k c x y : Int) :
  12*k*(a-x-y)+3*(a-x-y)^3+
  7*(a-x-y)*(-2*k-a^2-x^2-y^2)+2*(c-x^3-y^3)-24*x*y*a =
  2*f a k c x y := by unfold f; grind

theorem differenceFactor (a k c x y z : Int) :
  f a k c x y-f a k c x z = (y-z)*d a k x y z := by
  unfold f d; grind

theorem threeValues (a k x y z : Int) :
  d a k x y z-d a k y x z = -2*(x-y)*(2*a+x+y+z) := by
  unfold d; grind

theorem repeatedValue (a k x y z : Int) :
  d a k x x y-d a k x y z = (x-z)*(a+y+z) := by
  unfold d; grind

theorem twoValues (a k x y : Int) :
  d a k x x y-d a k y x y = -(x-y)*(3*a+2*x+2*y) := by
  unfold d; grind

private def bitDot (w g : Nat) : Nat :=
  ((List.range 4).filter (fun i => w.testBit i && g.testBit i)).length % 2
private def U : List Nat := (List.range 16).filter (fun g => g >= 4 && !([4,8,13].contains g))
private def gap (w : Nat) : Int :=
  Int.ofNat ((U.filter (fun g => bitDot w g == 1)).length) -
  2 * Int.ofNat (([5,6,7].filter (fun g => bitDot w g == 1)).length)
private def mask (w : Nat) : Nat := bitDot w 4 + 2*bitDot w 8 + 4*bitDot w 13

theorem badCrossMinimum : (List.range 16).all (fun w => decide (gap w >= 0)) = true := by decide
theorem badCrossMissingMode :
  ((List.range 16).filter (fun w => gap w == 1)).map mask = [4,4,2,2,7,7] := by decide

#print axioms omissionPolynomial
#print axioms differenceFactor
#print axioms threeValues
#print axioms repeatedValue
#print axioms twoValues
#print axioms badCrossMinimum
#print axioms badCrossMissingMode
