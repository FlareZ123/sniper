import Std

/-! Exact scalar components of the quartic metric theorem. The analytic
implicit-function, measure, and dimension steps are not formalized here. -/
namespace OriveMetric105

def distSq (x c : Rat) : Rat := x*x-2*x*c+1

theorem distanceDifference (x a b : Rat) :
    distSq x a-distSq x b = 2*x*(b-a) := by
  simp [distSq]
  grind

theorem unequalDistances (x a b : Rat) (hx : x ≠ 0) (hab : a ≠ b) :
    distSq x a ≠ distSq x b := by
  intro h
  have hz : 2*x*(b-a) = 0 := by rw [← distanceDifference, h]; grind
  have hba : b-a ≠ 0 := by grind
  grind

theorem phaseGradientObstruction (u v A B : Rat)
    (huv : u+v=0) (hu : A*u*u=1) (hv : B*v*v=1) : A=B := by
  have hn : u ≠ 0 := by intro h; rw [h] at hu; grind
  have hprod : (A-B)*u*u=0 := by grind
  grind

theorem pairCenterValue (x hsq a b : Rat) :
    ((x-x)*(x-x)-hsq)*(a*x+b) = -hsq*(a*x+b) := by grind
theorem pairCenterDerivative (x hsq a b : Rat) :
    2*(x-x)*(a*x+b)+((x-x)*(x-x)-hsq)*a = -hsq*a := by grind

theorem tripleCenterValue (x y v a : Rat) :
    a*(x-x)*((x-y)*(x-y)+v*v)=0 := by grind
theorem tripleCenterDerivative (x y v a : Rat) :
    a*((x-y)*(x-y)+v*v)+a*(x-x)*2*(x-y)=
      a*((x-y)*(x-y)+v*v) := by grind

theorem nonzeroImplicitDerivative (a b c : Rat) (h : a*b+c=0)
    (hc : c ≠ 0) : b ≠ 0 := by intro hz; rw [hz] at h; grind

#print axioms distanceDifference
#print axioms unequalDistances
#print axioms phaseGradientObstruction
#print axioms pairCenterValue
#print axioms pairCenterDerivative
#print axioms tripleCenterValue
#print axioms tripleCenterDerivative
#print axioms nonzeroImplicitDerivative
end OriveMetric105
