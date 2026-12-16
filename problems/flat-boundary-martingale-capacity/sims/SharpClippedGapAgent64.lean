import Std

/- Rational algebra supporting the exact planar clipped-square gap theorem.
   The radial/sweep convexity argument and calculus are analytic. -/

def gpN (h : Rat) := (3-h)*h*h-1
def gpD (h k : Rat) := h*h-1+k*h*(2-h)
def gpW (h k : Rat) := (k-1)*h^4-4*k*h^3+(6*k+3)*h*h-(2*k+4)*h+2*k

theorem plusSweepBalance (h k : Rat) :
  gpN h-gpD h k = (h-k)*(2-h)*h := by
  unfold gpN gpD
  grind

theorem plusDerivativeIdentity (h k : Rat) :
  (6*h-3*h*h)*gpD h k-gpN h*(2*h+2*k-2*k*h) = gpW h k := by
  unfold gpN gpD gpW
  grind

theorem plusDerivativeDerivative (h k : Rat) :
  4*(k-1)*h^3-12*k*h*h+2*(6*k+3)*h-(2*k+4) =
  -6*(h-1)*gpD h k+2*(k-1)*gpN h := by
  unfold gpN gpD
  grind

theorem plusEndpointRight (k : Rat) : gpW 2 k=6*(k-2) := by
  unfold gpW
  grind

theorem plusEndpointLeft (k : Rat) (hk : k*k=2) : gpW k k=14*k-18 := by
  unfold gpW
  grind

theorem minusSweepBalance (h k : Rat) :
  (2*(h-1)+k*(1-h*h/4))-(2*(h-1)+h*(1-h*h/4)) =
  (k-h)*(1-h*h/4) := by grind

theorem rootBracket :
  let kl : Rat := 1414213562373/1000000000000
  let ku : Rat := 1414213562374/1000000000000
  let lo : Rat := 17091/10000
  let hi : Rat := 17092/10000
  kl*kl<2 ∧ 2<ku*ku ∧
  0<gpW lo kl ∧ 0<gpW lo ku ∧ gpW hi kl<0 ∧ gpW hi ku<0 := by
  dsimp only; unfold gpW; grind

theorem sharpCoefficientUpper :
  gpN (17092/10000)/(3*gpD (17091/10000) (1414213562373/1000000000000)) < (44/125 : Rat) := by
  unfold gpN gpD; grind

theorem improvedStretchMargin (a d : Rat) :
  17*(4-2*a*a/3)-6*(8-d/2+(4-2*a*a)*(5/6))=3*d-4*a*a/3 := by grind

theorem stretchComparisons :
  (2 : Rat)+25/36 < (5/3)^2 ∧ (44/125 : Rat) < 6/17 ∧
  (5/4 : Rat)^2<2 ∧ (5/8 : Rat)^2<1/2 := by grind

#print axioms plusSweepBalance
#print axioms plusDerivativeIdentity
#print axioms plusDerivativeDerivative
#print axioms plusEndpointRight
#print axioms plusEndpointLeft
#print axioms minusSweepBalance
#print axioms rootBracket
#print axioms sharpCoefficientUpper
#print axioms improvedStretchMargin
#print axioms stretchComparisons
