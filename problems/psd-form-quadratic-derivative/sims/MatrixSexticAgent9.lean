import Std

/-! Rational coefficient identities for the exact O(p) x O(q)-invariant
    sextic classification. All polynomial/spectral arguments in the paper. -/
namespace MatrixSexticAgent9

def lap (p q a b c u : Rat) : Rat :=
  6*(p*q+4)*a+(4*(p+q+1)+(2*p*q+16)*u)*b+(6+6*(p+q+2)*u)*c

def ray (p q j u : Rat) : Rat := lap p q 1 (-(2*j+1)) (j*(j+1)) u

def cap (p q u : Rat) : Rat := lap p q (-1) (p+1) (-p) u

theorem axisRay (p q j : Rat) :
    ray p q j 1 = 2*(j-1)*(3*j*(p+q+3)-2*p*q+2*p+2*q-2) := by
  simp [ray, lap]; grind

theorem axisThreshold (p q : Rat) :
    ray p q 2 1 = -4*(p*q-4*p-4*q-8) := by
  rw [axisRay]; grind

theorem axisRayNonneg (p q j : Rat) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hj : 2 ≤ j) (hm : p*q ≤ 4*p+4*q+8) : 0 ≤ ray p q j 1 := by
  rw [axisRay]
  have h1 : 0 ≤ 2*(j-1) := by grind
  have h2 : 0 ≤ (j-2)*(p+q+3) := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ 3*j*(p+q+3)-2*p*q+2*p+2*q-2 := by grind
  exact Rat.mul_nonneg h1 h3

theorem axisFirstRay (p q : Rat) : ray p q 1 1 = 0 := by
  rw [axisRay]; grind

theorem axisCap (p q : Rat) : cap p q 1 = 2*(p-2)*(p-1)*(q-1) := by
  simp [cap, lap]; grind

theorem fullRay (p q j u : Rat) (hu : p*u=1) :
    p*ray p q j u =
      6*(q-p)*(p-j)*(p-j-1) +
      2*((9*p+6)*j^2+(-10*p^2+5*p-10)*j+3*p^3-5*p^2+10*p-8) := by
  simp [ray, lap]; grind

theorem discriminant (p : Rat) :
    4*(9*p+6)*(3*p^3-5*p^2+10*p-8)-(-10*p^2+5*p-10)^2 =
      8*(p-3)^4+88*(p-3)^3+375*(p-3)^2+790*(p-3)+431 := by grind

theorem completeSquare (a b c j : Rat) :
    4*a*(a*j^2+b*j+c) = (2*a*j+b)^2 + (4*a*c-b^2) := by grind

theorem fullCap (p q u : Rat) (hu : p*u=1) :
    p*cap p q u = 4*(p-2)*(p-1)*(p+2) := by
  simp [cap, lap]; grind

theorem rankTwoEndpoints (q : Rat) :
    lap 2 q (-1) 2 0 1 = 4*(q+8) ∧
    lap 2 q (-1) 2 0 (1/2) = 16 ∧
    lap 2 q 1 (-1) 0 1 = 4*(q-1) ∧
    lap 2 q 1 (-1) 0 (1/2) = 2*(3*q+2) := by
  simp [lap]; grind

-- Exhaustive finite arithmetic for the smallest matrix dimension where
-- pq>4p+4q+8; the argument for p>=9 is simply pq>=p^2>=81.
theorem minimumDimension : ∀ p : Fin 9, ∀ q : Fin 81,
    p.val ≤ q.val → 0 < p.val → p.val*q.val < 81 →
      p.val*q.val ≤ 4*p.val+4*q.val+8 := by decide

theorem firstObstruction : 9*9 > 4*9+4*9+8 := by decide

#print axioms axisRay
#print axioms axisThreshold
#print axioms axisRayNonneg
#print axioms axisFirstRay
#print axioms axisCap
#print axioms fullRay
#print axioms discriminant
#print axioms completeSquare
#print axioms fullCap
#print axioms rankTwoEndpoints
#print axioms minimumDimension
#print axioms firstObstruction
end MatrixSexticAgent9
