import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RobustPlaneUniform41
variable {R : Type} [CommRing R]

-- Four marked line labels and one outlier. The sum of line coefficients
-- is t; the marked line singleton has coefficient zero.
def fz (e a k t : R) : R := 4*e*a*a+2*t*e*a*k

def fa (e a k s t : R) : R := fz e a k t+2*e*a*s

theorem outlierTransport (e a k s t : R) (h : e*k*s=0) :
  fz e a k t*(a+s)-fa e a k s t*a=2*e*a*a*s := by
  unfold fa fz
  have hz : a*t*(e*k*s)=0 := by rw [h]; grind
  grind

theorem outlierContraction (e a k s t : R) (h : e*k*s=0) :
  fz e a k t*s=2*(fz e a k t*(a+s)-fa e a k s t*a) := by
  rw [outlierTransport e a k s t h]
  unfold fz
  have hz : a*t*(e*k*s)=0 := by rw [h]; grind
  grind

theorem lineContraction (e a k t : R) (h : e*k*k=0) :
  fz e a k t*k=4*e*k*a*a := by
  unfold fz
  have hz : a*t*(e*k*k)=0 := by rw [h]; grind
  grind

-- The actual two equal projected pair factors give a centered second difference.
def f (x : R) : R := (x*x-1)*(x*x-9)

theorem centeredSecondDifference (x : R) : f (x+2)-2*f x+f (x-2)=48*(x*x-1) := by
  unfold f; grind

theorem centralShift (x : R) : f (x+1)-f (x-1)=8*x*(x*x-4) := by
  unfold f; grind

-- The scalar pair comparison behind the four-point signed-sum classification.
theorem unequalPair (a b : R) : (a+b)^2-(a-b)^2=4*a*b := by grind

theorem exceptionalMagnitude (a b : R) (h : b+a=2*a ∨ b+a= -2*a ∨ b-a=2*a ∨ b-a= -2*a) :
  b=a ∨ b= -a ∨ b=3*a ∨ b= -3*a := by grind

theorem tripleCenter (a b c : R) :
  (a+b+c)^2-(a+b-c)^2=4*c*(a+b) := by grind

#print axioms outlierTransport
#print axioms outlierContraction
#print axioms lineContraction
#print axioms centeredSecondDifference
#print axioms centralShift
#print axioms unequalPair
#print axioms exceptionalMagnitude
#print axioms tripleCenter
end RobustPlaneUniform41
