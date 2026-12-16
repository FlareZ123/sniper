import Std.Tactic

/-- The two singleton arms of a mixed minimum theta have complementary
slots. Every pre/post recentering has three singleton arms, hence pairwise
slot difference at most one. These inequalities force L=6h+5=11. -/
theorem mixed_phase (h i j : Int)
    (hh : 1 ≤ h) (hi0 : 0 ≤ i) (hj0 : 0 ≤ j)
    (hi : i ≤ h) (hj : j ≤ h)
    (hl : h - 1 ≤ i+j) (hu : i+j ≤ h)
    (pre : (0 < i ∨ 0 < j) → i+j ≤ 1)
    (post : (i < h ∨ j < h) → 2*h-1-(i+j) ≤ 1) : h = 1 := by
  omega

/-- After excluding a theta using all nine defects, its arms have one
or four defects, with at most one four-defect arm. -/
theorem defect_counts (a b c : Nat)
    (ha : a % 3 = 1) (hb : b % 3 = 1) (hc : c % 3 = 1)
    (hs : a+b+c ≤ 8) :
    (a=1 ∧ b=1 ∧ c=1) ∨ (a=4 ∧ b=1 ∧ c=1) ∨
    (a=1 ∧ b=4 ∧ c=1) ∨ (a=1 ∧ b=1 ∧ c=4) := by omega

/-- Weight eleven and one or four defects leave respectively three or one
TO edges. -/
theorem arm_length (a b : Nat) (h : 2*a + 3*b = 11) :
    (a=1 ∧ b=3) ∨ (a=4 ∧ b=1) := by omega

#print axioms mixed_phase
#print axioms defect_counts
#print axioms arm_length
