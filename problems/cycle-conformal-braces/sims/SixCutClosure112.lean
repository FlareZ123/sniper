import Lean

namespace SixCutClosure112

-- A path through four boundary vertices, x of color A, e A endpoints.
def fUsed (x e : Int) : Int := 3 - 2*x + e
-- A closing path through an additional boundary vertex of color r (A=1).
def rUsed (e r : Int) : Int := 2 - e - 2*r

-- Each component surplus must be absorbed by remaining opposite boundary vertices.
def fits (d a b : Int) : Prop := -a <= d ∧ d <= b

theorem mixed_three_components :
    ¬ fits (2 - fUsed 0 0) 0 1 ∧
    ¬ fits (0 - 1) 0 1 := by
  simp [fits, fUsed]

theorem a2_a3_force_unique_B (a d : Int)
    (h : (a = 2 ∧ d = 1) ∨ (a = 3 ∧ d = 0)) :
    ¬ fits (d - fUsed 2 0) (a-2) (3-a) := by
  unfold fits fUsed
  omega

theorem a2_a3_unique_B_blocked (a d : Int)
    (h : (a = 2 ∧ d = 1) ∨ (a = 3 ∧ d = 0)) :
    ¬ fits (d - (1-2)) (a-2) (3-a) := by
  unfold fits
  omega

theorem a1_31_force_unique_B :
    ¬ fits (3 - fUsed 1 0) 0 1 := by
  simp [fits, fUsed]

theorem a1_22_force_unique_A :
    ¬ fits (2 - fUsed 0 0) 0 1 := by
  simp [fits, fUsed]

theorem a1_22_block_unique_B :
    ¬ fits (2 - (1-0)) 1 0 := by
  simp [fits]

theorem two_blocked_B (d e : Int)
    (h : (d = 1 ∧ e = 1) ∨ (d = 2 ∧ e = 0)) :
    ¬ fits (d - (1-e)) 0 0 := by
  unfold fits
  omega

theorem a0_33_block_one_B : ¬ fits (3 - 1) 0 1 := by
  simp [fits]

-- If a cycle uses x A and y B boundary vertices, its component interior
-- has A-minus-B imbalance y-x.  Its residual fits imply y <= d+a.
theorem cycle_B_bound (d a x y b : Int)
    (h : fits (d - (y-x)) (a-x) b) : y <= d+a := by
  unfold fits at h
  omega

theorem unique_A_blocked (y : Int) (h : 3 <= y) :
    ¬ fits (2-y) 0 6 := by
  unfold fits
  omega

theorem disjoint_shores (k z n : Int)
    (h1 : k-z <= n) (h2 : n+n <= k) (h3 : 2*z < k) : False := by
  omega

theorem six_cut_four_private (n m : Int) (h1 : 4 <= n) (h2 : 2*n <= m)
    (h3 : m <= 6) : False := by
  omega

theorem apex_at_most_two (n : Int) (h : 2*n <= 4) : n <= 2 := by omega

#print axioms mixed_three_components
#print axioms a2_a3_force_unique_B
#print axioms a2_a3_unique_B_blocked
#print axioms a1_31_force_unique_B
#print axioms a1_22_force_unique_A
#print axioms a1_22_block_unique_B
#print axioms two_blocked_B
#print axioms a0_33_block_one_B
#print axioms cycle_B_bound
#print axioms unique_A_blocked
#print axioms disjoint_shores
#print axioms six_cut_four_private
#print axioms apex_at_most_two

end SixCutClosure112
