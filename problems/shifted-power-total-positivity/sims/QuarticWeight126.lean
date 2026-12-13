import Std
namespace QuarticWeight126
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def g1 (c : Rat) : Rat := 4*c^3-6*c^2+4*c-1
def g2 (c : Rat) : Rat := 6*c^2-12*c+7
def g3 (c : Rat) : Rat := 4*c-6
def A3 (c : Rat) : Rat := c^4+4*c^3-4*c+1
def A2 (c : Rat) : Rat := 9*c^4+24*c^3-12*c^2-12*c+7
def A1 (c : Rat) : Rat := 27*c^4+36*c^3-36*c^2+8*c+2

theorem tilt_identity (a c : Rat) :
  8*(a+3)^2*g1 c-4*(a+1)*(a+3)*g3 c*g2 c+(a+1)*(a+2)*(g3 c)^3 =
  8*(a+2*c)*(8*a*c-7*a+8*c^2-3) := by
  unfold g1 g2 g3
  grind
#print axioms tilt_identity

theorem separator_identity (a c : Rat) :
  (a+3)^3*c^4+a*(a+3)^2*g1 c+a*(a+1)*(a+3)*g2 c+
  a*(a+1)*(a+2)*g3 c+a*(a+1)*(a+2) =
  a^3*A3 c+a^2*A2 c+a*A1 c+27*c^4 := by
  unfold g1 g2 g3 A1 A2 A3
  grind
#print axioms separator_identity

theorem reciprocal_identity (c : Rat) :
  g2 c + 7*g1 c = 4*c*(4-9*c+7*c^2) := by
  unfold g1 g2
  grind
#print axioms reciprocal_identity

def disc (b c d e : Rat) : Rat :=
  256*e^3-192*b*d*e^2-128*c^2*e^2+144*c*d^2*e-27*d^4+
  144*b^2*c*e^2-6*b^2*d^2*e-80*b*c^2*d*e+18*b*c*d^3+
  16*c^4*e-4*c^3*d^2-27*b^4*e^2+18*b^3*c*d*e-4*b^3*d^3-
  4*b^2*c^3*e+b^2*c^2*d^2

theorem poisson_discriminant :
  disc (g3 (27/100)) (g2 (27/100)) (g1 (27/100)) (((27:Rat)/100)^4) =
    -(390064211:Rat)/488281250 := by decide +kernel
#print axioms poisson_discriminant

theorem poisson_negative :
  disc (g3 (27/100)) (g2 (27/100)) (g1 (27/100)) (((27:Rat)/100)^4) < 0 := by decide +kernel
#print axioms poisson_negative

theorem positivity_margins :
  0 < A3 (27/100) ∧
  0 < (7:Rat)-12*(27/100)^2-12*(27/100) ∧
  0 < (2:Rat)+8*(27/100)-36*(27/100)^2 ∧
  4*(27:Rat)^3/100^3+12*(27:Rat)^2/100^2 < 4 ∧
  (27:Rat)/100 < 1/2 ∧
  (8:Rat)*(27/100) < 7 ∧ 8*(27:Rat)^2/100^2 < 3 := by decide +kernel
#print axioms positivity_margins
end QuarticWeight126
