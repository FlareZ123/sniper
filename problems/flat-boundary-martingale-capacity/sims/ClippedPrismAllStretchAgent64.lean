import Std

/- Scalar identities and rational inequalities for all-stretch clipped-prism
   capacity. The interval box coverage and geometric measure arguments are
   independently supplied by the Python certificate and manuscript. -/

theorem axialQDerivativeNumerator (C D b : Rat) :
  let A := 4-2*b*b
  let N := b*(8*C-C*D*b/2-4*b*b/3)
  let N' := 8*C-C*D*b-4*b*b
  N'*A+4*b*N =
  (4/3)*(-3*C*D*b+12*C*b*b+24*C+2*b^4-12*b*b) := by grind

theorem horizontalChoiceLower (C D b : Rat) :
  let N := -3*C*D*b+12*C*b*b+24*C+2*b^4-12*b*b
  let M := 3*(b*b-2)^2
  (1+b)*N-2*C*M = b*(C*(6*(-b^3+2*b*b+6*b+4)-3*D*(1+b)) - 2*b*(1+b)*(6-b*b)) := by grind

theorem horizontalChoiceUpper (C D b : Rat) :
  let N := -3*C*D*b+12*C*b*b+24*C+2*b^4-12*b*b
  let M := 3*(b*b-2)^2
  2*C*M-(1-b)*N = b*(C*(3*D*(1-b)+6*(b^3+2*b*b-6*b+4))+2*b*(1-b)*(6-b*b)) := by grind

theorem verticalChoiceNonnegative (C D b : Rat) :
  let N := -3*C*D*b+12*C*b*b+24*C+2*b^4-12*b*b
  let M := 3*(b*b-2)^2
  M-N = 12+b^4-C*(24+12*b*b-3*D*b) := by grind

theorem halfStretchSquare (a : Rat) :
  (2+2*a/3)^2-(2+4*a*a) = 2+(8/3)*a-(32/9)*a*a := by grind

theorem halfStretchSquarePositive (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1) :
  0 < 2+(8/3)*a-(32/9)*a*a := by
  have h : 0 ≤ a*(1-a) := Rat.mul_nonneg h0 (by grind)
  grind

theorem threeHalfMargin (a S : Rat) :
  8*(4-2*a*a/3)-3*(8-2*a*(2-S)+(4-2*a*a)*(2/3)) = 6*a*(2-S)-4*a*a/3 := by grind

theorem sweepBounds :
  (25 : Rat)^2 < 2*18^2 ∧
  (184 : Rat)^2 < 2*135^2 ∧
  (152 : Rat)^2 < 2*108^2 := by grind

theorem sliceAxisChoice (b theta q : Rat) :
  2*(1-b)*q*((1-b)/2+b*theta) +
  b*q*(2*(1-b)*(1-theta)+b/2) = q*(1-b*b/2) := by grind

#print axioms axialQDerivativeNumerator
#print axioms horizontalChoiceLower
#print axioms horizontalChoiceUpper
#print axioms verticalChoiceNonnegative
#print axioms halfStretchSquare
#print axioms halfStretchSquarePositive
#print axioms threeHalfMargin
#print axioms sweepBounds
#print axioms sliceAxisChoice
