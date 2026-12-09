import Lean

/- Integer certificate for the cubic theta graph with three length-32 paths.
   H(y) = (1+y)^96 - 3*(1+y)^33 + (1+y)*(2+y).
   At y=1/11, C=11^96 H, D=11^95 H', E=11^94 H''.
   The analytic manuscript derives sign(log(H/y)'') = sign(C*C+C*E-D*D).
   This file checks the integer arithmetic, not the analytic transfer. -/

def C : Int := 12^96 - 3*12^33*11^63 + 12*23*11^94
def D : Int := 96*12^95 - 99*12^32*11^63 + 35*11^94
def E : Int := 96*95*12^94 - 99*32*12^31*11^63 + 2*11^94

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem thetaCPositive : C > 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem thetaLogSecondPositive : C*C+C*E-D*D > 0 := by decide

#print axioms thetaCPositive
#print axioms thetaLogSecondPositive
