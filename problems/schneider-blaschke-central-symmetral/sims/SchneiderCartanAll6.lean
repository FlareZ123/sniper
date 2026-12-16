import Std
set_option maxHeartbeats 0
namespace SchneiderCartanAll6

/- Cleared polynomial identity for the zero orbit-trace gauge. -/
theorem traceRoot (w y : Int) :
  let A := 9 - 6*w
  let D := A + 3*y
  D^2 - 2*A*D + 36*w*(w-1) = 9*(y^2+8*w-9) := by grind

/- y^2=9-8*t^2. The radial curvature after the substitution. -/
theorem radialIdentity (y : Int) :
  let q := 9-y^2
  let K := (y+1)*(y+3)
  y*K^2 + 3*q*y*K + (8-q)*(-3*y*K+q*y-3*q*(2*y+4)) =
    4*(3-y)*(y+1)*(y+3)^2 := by grind

theorem orbitSquareSum (w : Int) :
  3*w-18*w+81*w+54*(1-w)=12*w+54 := by grind

theorem denominatorLower : (4 : Nat)*3 < 7^2 := by decide
-- sqrt(3)/2 < 7/8 follows from 3*16 < 49.
theorem denominatorLowerSharp : (3 : Nat)*16 < 49 := by decide

theorem strictSigma2Margin :
  (27 : Nat)*10^12 > 16*(10^12+4*5760^2+207360*10^6) := by decide

theorem eigenvalueBound : (30 : Nat)*3 > 80 := by decide

theorem evenTailBound : (100 : Nat)*2^25*30000000^4 < 10^40 := by decide

theorem endpointBound (m : Nat) (hm : 1 <= m) :
  3*(2*m+9*(m+1)) <= 60*m := by omega

#print axioms traceRoot
#print axioms radialIdentity
#print axioms orbitSquareSum
#print axioms denominatorLowerSharp
#print axioms strictSigma2Margin
#print axioms eigenvalueBound
#print axioms evenTailBound
#print axioms endpointBound
end SchneiderCartanAll6
