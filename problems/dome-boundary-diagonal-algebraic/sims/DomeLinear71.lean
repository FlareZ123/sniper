import Std

namespace DomeLinear71

/-- The nearest-site inequalities force these four displacement types. -/
theorem displacement (a b c : Int) (hc : 0 ≤ c) (hcb : c ≤ b)
    (hba : b ≤ a) (hab : a+b ≤ 3) (he : (a+b+c)%2 = 0) :
    (a=0 ∧ b=0 ∧ c=0) ∨ (a=1 ∧ b=1 ∧ c=0) ∨
    (a=2 ∧ b=0 ∧ c=0) ∨ (a=2 ∧ b=1 ∧ c=1) := by omega

/-- Squared covering-radius bound, for sorted nonnegative rational coordinates.
The real argument uses the identical ordered-field inequalities. -/
theorem covering_radius_sq (a b c : Rat) (hc : 0 ≤ c) (hcb : c ≤ b)
    (hba : b ≤ a) (hab : a+b ≤ 1) : a*a+b*b+c*c ≤ 1 := by
  have hb : 0 ≤ b := Rat.le_trans hc hcb
  have ha : 0 ≤ a := Rat.le_trans hb hba
  have h1 : a ≤ 1 := by grind
  by_cases h : a ≤ 1/2
  · have h2 : a*a ≤ (1/2:Rat)*(1/2:Rat) := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right h ha) (Rat.mul_le_mul_of_nonneg_left h (by grind))
    have hb2 : b ≤ 1/2 := Rat.le_trans hba h
    have hc2 : c ≤ 1/2 := Rat.le_trans hcb hb2
    have h3 : b*b ≤ (1/2:Rat)*(1/2:Rat) := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right hb2 hb) (Rat.mul_le_mul_of_nonneg_left hb2 (by grind))
    have h4 : c*c ≤ (1/2:Rat)*(1/2:Rat) := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right hc2 hc) (Rat.mul_le_mul_of_nonneg_left hc2 (by grind))
    grind
  · have hr : 0 ≤ 1-a := by grind
    have hb1 : b ≤ 1-a := by grind
    have hc1 : c ≤ 1-a := Rat.le_trans hcb hb1
    have h2 : b*b ≤ (1-a)*(1-a) := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right hb1 hb) (Rat.mul_le_mul_of_nonneg_left hb1 hr)
    have h3 : c*c ≤ (1-a)*(1-a) := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right hc1 hc) (Rat.mul_le_mul_of_nonneg_left hc1 hr)
    have hp : 0 ≤ 3*a-1 := by grind
    have h4 : 0 ≤ (1-a)*(3*a-1) := Rat.mul_nonneg hr hp
    grind

/-- 1+1/sqrt(2) < sqrt(3), after isolating and squaring the radicals. -/
theorem cross_radius_gap : (2:Rat) < (3/2)*(3/2) := by grind

/-- Facet diagonals, scaling and fundamental-volume arithmetic: the
squared facet-area/covolume ratio is 1/4. -/
theorem facet_volume_ratio_sq : (((2:Rat)*1/4)/4)/(4/8) = 1/4 := by grind

/-- One pentagon per original edge plus one per lattice step; one
rhombus per pentagon and one per shared two-edge path. -/
theorem deterministic_budget (n l : Nat) (h : l ≤ 2*n) : 2*(n+l) ≤ 6*n := by omega

theorem averaged_budget (n l : Nat) (h : 2*l ≤ 3*n) : 2*(n+l) ≤ 5*n := by omega

#print axioms displacement
#print axioms covering_radius_sq
#print axioms cross_radius_gap
#print axioms facet_volume_ratio_sq
#print axioms deterministic_budget
#print axioms averaged_budget
end DomeLinear71
