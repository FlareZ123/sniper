import Std

-- All certificates are scaled to integer inequalities. The correction handles
-- a nonexact floating search witness without trusting any solver tolerance.
theorem dualResidual (c a u v : Int) (hv : 0 ≤ v) (hu : v ≤ u) :
    c*v ≤ a*v + u*max 0 (c-a) := by
  have h₁ := Int.mul_le_mul_of_nonneg_right (Int.le_max_right 0 (c-a)) hv
  have h₂ := Int.mul_le_mul_of_nonneg_right hu (Int.le_max_left 0 (c-a))
  rw [Int.sub_mul] at h₁
  rw [Int.mul_comm (max 0 (c-a)) v] at h₁
  omega

theorem multiplyRow (x b l : Int) (h : x ≤ b) (hl : 0 ≤ l) :
    l*x ≤ l*b := Int.mul_le_mul_of_nonneg_left h hl

theorem balancingIdentity (x y : Int) :
    x*x+y*y-((x-1)*(x-1)+(y+1)*(y+1)) = 2*(x-y-1) := by grind

theorem joinStep (h a x y : Int) (ha : 0 < a) (hxy : x+y+1 ≤ h) :
    0 < 2*h+a-2*(x+y+1) := by omega

theorem independentDeficitIdentity (a h r : Int) :
    12*(a*(h-r)) + 3*(h-r)*(h-r) + 12*(h-r)*r + 4*r*r
    - (12*a*h+3*h*h) = r*(6*h-12*a-5*r) := by grind

theorem independentDeficitSign (a h r : Int) (ha : h ≤ 2*a) (hr : 0 ≤ r) :
    r*(6*h-12*a-5*r) ≤ 0 := by
  have h : 6*h-12*a-5*r ≤ 0 := by omega
  exact Int.mul_nonpos_of_nonneg_of_nonpos hr h

theorem lowDegreeContradiction (n delta alpha x : Int)
    (h : 3*n < 5*delta) (hsize : 5*delta-3*n+alpha ≤ x) (hmax : x ≤ alpha) : False := by omega

-- Literal finite integer statement including d=2, kernel decide.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem rankChordFinite : ∀ d r : Fin 63,
    2 ≤ d.val → 1 ≤ r.val → r.val < d.val →
    (d.val-2)*((r.val+1)^2/4-1) ≤ (d.val^2/4-1)*(r.val-1) := by
  decide

#print axioms dualResidual
#print axioms multiplyRow
#print axioms balancingIdentity
#print axioms joinStep
#print axioms independentDeficitIdentity
#print axioms independentDeficitSign
#print axioms lowDegreeContradiction
#print axioms rankChordFinite
