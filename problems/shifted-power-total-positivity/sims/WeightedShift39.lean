import Std

namespace WeightedShift39

-- a = A/d, c = C/d, and B(u) = L_a((x-c)^2)(-u).
-- Integer-scaled source finite differences certify d^2 B(u).
def A : Int := 1
def C : Int := 4
def d : Int := 100
def delta1 : Int := (d-C)^2-C^2
def delta2 : Int := (2*d-C)^2-2*(d-C)^2+C^2
def b0 : Int := C^2
def b1 : Int := A*(d-2*C)
def b2 : Int := A*(A+d)
def scaledEval (p q : Int) : Int := b0*q^2-b1*p*q+b2*p^2

theorem coefficient_calculations :
  b0=16 ∧ b1=92 ∧ b2=101 ∧ A*delta1=d*b1 ∧ A*(A+d)*delta2=2*d^2*b2 := by decide

theorem scaled_discriminant : b1^2-4*b0*b2=2000 := by decide

theorem violates_bound : 0 < A ∧ 0 < d ∧ 2*A < C := by decide

theorem alternating_grid : 0 < scaledEval 0 1 ∧ scaledEval 1 2 < 0 ∧ 0 < scaledEval 1 1 := by decide

theorem endpoint_values : scaledEval 0 1=C^2 ∧ scaledEval 1 1=(A+C)^2 := by decide

#print axioms coefficient_calculations
#print axioms scaled_discriminant
#print axioms violates_bound
#print axioms alternating_grid
#print axioms endpoint_values

end WeightedShift39
