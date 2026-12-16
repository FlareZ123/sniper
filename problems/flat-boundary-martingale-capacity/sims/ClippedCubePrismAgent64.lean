import Std

/- Rational algebra for the clipped-cube prism theorem.
   Convexity, stochastic sweep, Efron, coarea and calculus are analytic. -/

def BA (b : Rat) := 6-9*b*b/2+b^3
def BD (b k : Rat) := k*b*b*(3-b)/2
def gapN (b : Rat) := 6-2*b^3+b^4/2
def gapD (b k : Rat) := BA b+BD b k

theorem gapNumerator (b : Rat) : BA b+(3-b)^2*b*b/2=gapN b := by
  unfold BA gapN; grind

theorem gapDenominatorLower (b k : Rat) :
  gapD b k - 2*(3-b)^3/9 =
  b*(6+(-13/2+3*k/2)*b+(11/9-k/2)*b*b) := by
  unfold gapD BA BD; grind

theorem axisAreaMomentLower (b : Rat) :
  BA b - 5*(3-b)^2/8 = (1-b)*(3/8+33*b/8-b*b) := by
  unfold BA; grind

theorem axisCapLinear (b : Rat) :
  1-b^3/6-(1/4+b/6)*3*(1-b*b/2) =
  (1-b)^2/4+b*b/8+b^3/12 := by grind

theorem axisCapQuadratic (b : Rat) :
  1-b^3/6-(1/4+b*b/5)*3*(1-b*b/2) =
  3*(b*b-47/72)^2/10+2111/17280+b*b*(1-b)/6 := by grind

theorem cumulativeSweepTail (x : Rat) :
  (2+x)^4+6*(2+x)^3-27*(2+x)^2+45 =
  1-4*x+33*x*x+14*x^3+x^4 := by grind

theorem cumulativeSweepSquare (x : Rat) :
  1-4*x+33*x*x = 33*(x-2/33)^2+29/33 := by grind

theorem gapBoundPolynomial (b : Rat) :
  (27/25)*gapD b (17/10)-gapN b =
  -b^4/2+1081*b^3/500-1053*b*b/500+12/25 := by
  unfold gapD BA BD gapN; grind

def gapP (b : Rat) := -b^4/2+1081*b^3/500-1053*b*b/500+12/25

theorem bernsteinLeft (t : Rat) :
  gapP (t/2) = (12/25)*(1-t)^4+4*(12/25)*t*(1-t)^3+
  6*(1569/4000)*t*t*(1-t)^2+4*(4549/16000)*t^3*(1-t)+(77/400)*t^4 := by
  unfold gapP; grind

theorem bernsteinRight (t : Rat) :
  gapP ((1+t)/2) = (77/400)*(1-t)^4+4*(1611/16000)*t*(1-t)^3+
  6*(1/40)*t*t*(1-t)^2+4*(7/4000)*t^3*(1-t)+(9/250)*t^4 := by
  unfold gapP; grind

def crit (b k : Rat) := (2-k)*b^5+(6*k-18)*b^4+(36-12*k)*b^3+48*b*b+(36*k-216)*b+216-72*k

theorem gapDerivative (b k : Rat) :
  (-6*b*b+2*b^3)*gapD b k-gapN b*((-9+3*k)*b+(3-3*k/2)*b*b) = b*crit b k/4 := by
  unfold gapD BA BD gapN crit; grind

theorem gapCriticalDerivativeBernstein (b k : Rat) :
  5*(2-k)*b^4+4*(6*k-18)*b^3+3*(36-12*k)*b*b+96*b+36*k-216 =
  (36*k-216)*(1-b)^4+4*(36*k-192)*b*(1-b)^3+
  6*(30*k-150)*b*b*(1-b)^2+4*(24*k-108)*b^3*(1-b)+(19*k-74)*b^4 := by grind

theorem gapCriticalEndpoints (k : Rat) : crit 0 k=216-72*k ∧ crit 1 k=68-43*k := by
  unfold crit; grind

def A (b : Rat) := 1-b^3/6
def M (b C D : Rat) := 3*C*b-C*D*b^3/3-b^4/8
def Qn (b C D : Rat) := C*(3-D*b*b+b^3)+b^6/48-b^3/2

theorem middleQNumerator (b C D : Rat) :
  (3*C-C*D*b*b-b^3/2)*A b+M b C D*b*b/2 = Qn b C D := by
  unfold A M Qn; grind

theorem middlePNumerator (b C D : Rat) :
  (A b)^2-Qn b C D = 1+C*(D*b*b-b^3-3)+b^6/144+b^3/6 := by
  unfold A Qn; grind

theorem middleResidual (b C S : Rat) :
  C*S*A b-b*A b+M b C ((3-S)/2) = C*(S+3*b-b^3/2)+b^4/24-b := by
  unfold A M; grind

theorem axisWeightDerivative (b : Rat) :
  (-b*b/2)*3*(1-b*b/2)+(1-b^3/6)*3*b = 3*b-3*b*b/2+b^4/4 := by grind

def Hn (x u : Rat) := 1-u+u*x-u*x*x/2+u*x^3/10
def Hq (x v : Rat) := 3-v+2*v*x/3-v*x*x/6
def Sextic (x u v q : Rat) := -u*v*x^6/60+2*u*v*x^5/15+
  (-7*u*v/15+9*u/10)*x^4+(2*q*u/5+2*u*v/3-3*u+v/3)*x^3+
  (-3*q*u/2-u*v/3+3*u-2*v/3)*x*x+2*q*u*x+q*(1-u)

def Phase (u v q : Rat) := v*(20+u)-54*u-q*(60-6*u)

theorem hingeSextic (x u v q : Rat) :
  x*x*((u-u*x+3*u*x*x/10)*Hq x v-Hn x u*(2*v/3-v*x/3))+
  q*(x*(u-u*x+3*u*x*x/10)+Hn x u) = Sextic x u v q := by
  unfold Hn Hq Sextic; grind

theorem hingeCrossing (u v q : Rat) :
  Hn 1 u*(3-v/3+q/2)-(1-u/4)*(Hq 1 v+q)=Phase u v q/120 := by
  unfold Hn Hq Phase; grind

theorem hingeEndpointDerivative (u v q : Rat) : Sextic 1 u v q = -Phase u v q/60 := by
  unfold Sextic Phase; grind

theorem zeroTailSlope (u v : Rat) : u*(3-v)-(1-u)*2*v/3 = 3*u-u*v/3-2*v/3 := by grind

theorem criticalCurvature (u v : Rat) (h : u*(3-v)=(1-u)*2*v/3) :
  -u*(3-v)+(1-u)*v/3 = -(1-u)*v/3 := by grind

theorem scalarBounds : (17/10 : Rat)^2<3 ∧ (5/3 : Rat)^2<3 ∧
  (27/100 : Rat)<3/11 ∧ (19 : Rat)<(9/2)^2 ∧
  (23/24 : Rat)/(29/16)>1/2 ∧ (21/13 : Rat)^2<3 ∧
  (68/43 : Rat)^2<3 := by grind

#print axioms gapNumerator
#print axioms gapDenominatorLower
#print axioms axisAreaMomentLower
#print axioms axisCapLinear
#print axioms axisCapQuadratic
#print axioms cumulativeSweepTail
#print axioms cumulativeSweepSquare
#print axioms gapBoundPolynomial
#print axioms bernsteinLeft
#print axioms bernsteinRight
#print axioms gapDerivative
#print axioms gapCriticalDerivativeBernstein
#print axioms gapCriticalEndpoints
#print axioms middleQNumerator
#print axioms middlePNumerator
#print axioms middleResidual
#print axioms axisWeightDerivative
#print axioms hingeSextic
#print axioms hingeCrossing
#print axioms hingeEndpointDerivative
#print axioms zeroTailSlope
#print axioms criticalCurvature
#print axioms scalarBounds
