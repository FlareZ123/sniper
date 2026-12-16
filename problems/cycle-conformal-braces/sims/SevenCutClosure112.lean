import Lean

namespace SevenCutClosure112

def fits (d a b : Int) : Prop := -a <= d ∧ d <= b

def fUsed (x e : Int) : Int := 3 - 2*x + e

def rUsed (e m n : Int) : Int := 1 - e + m - n

-- The first profile reduction, including the Hall upper bound.
theorem f_table (a f : Int) (ha : 0 <= a ∧ a <= 3)
    (hl : 2-a <= f) (hu : f <= 5-a)
    (h0 : fits (f-fUsed 0 0) a (3-a))
    (h2 : 2 <= a → fits (f-fUsed 2 0) (a-2) (5-a)) :
    (a=0 ∧ 3<=f ∧ f<=5) ∨ (a=1 ∧ 2<=f ∧ f<=4) ∨
    (a=2 ∧ 1<=f ∧ f<=2) ∨ (a=3 ∧ 0<=f ∧ f<=1) := by
  simp [fits, fUsed] at h0 h2
  omega

theorem a2_three : ¬ fits (1-fUsed 1 1) 0 2 := by simp [fits, fUsed]

theorem a2_12_block : ¬ fits (2-rUsed 2 0 0) 0 2 := by simp [fits, rUsed]

theorem a2_12_two : ¬ fits (1-fUsed 2 0) 0 1 := by simp [fits, fUsed]

theorem a2_21_one : ¬ fits (2-fUsed 2 0) 0 2 := by simp [fits, fUsed]

theorem a3_01_force_A : ¬ fits (0-fUsed 1 1) 1 1 := by simp [fits, fUsed]

theorem a3_01_force_B : ¬ fits (1-rUsed 1 0 0) 2 0 := by simp [fits, rUsed]

theorem a3_01_block_A : ¬ fits (1-rUsed 0 1 0) 0 1 := by simp [fits, rUsed]

theorem a3_10_force_B : ¬ fits (0-rUsed 0 1 0) 1 1 := by simp [fits, rUsed]

theorem a3_10_force_A : ¬ fits (0-rUsed 0 0 0) 0 2 := by simp [fits, rUsed]

theorem a3_10_block_B : ¬ fits (0-rUsed 1 0 1) 1 0 := by simp [fits, rUsed]

theorem a1_23_force_A : ¬ fits (2-fUsed 0 0) 0 2 := by simp [fits, fUsed]

theorem a1_23_force_B : ¬ fits (3-rUsed 0 0 0) 1 1 := by simp [fits, rUsed]

theorem a1_32_two : ¬ fits (2-rUsed 0 2 0) 0 1 := by simp [fits, rUsed]

theorem a1_41_force_B : ¬ fits (4-fUsed 1 0) 0 2 := by simp [fits, fUsed]

theorem a1_41_block :
    ¬ fits (1-rUsed 0 0 1) 0 0 ∧ ¬ fits (1-rUsed 1 0 0) 0 0 := by simp [fits, rUsed]

theorem a0_34_block : ¬ fits (4-rUsed 0 0 0) 0 2 := by simp [fits, rUsed]

theorem a0_52_two : ¬ fits (2-rUsed 0 2 0) 0 1 := by simp [fits, rUsed]

theorem a0_52_block : ¬ fits (2-rUsed 0 0 0) 0 0 := by simp [fits, rUsed]

theorem a1_three : ¬ fits (1-rUsed 0 1 0) 0 2 := by simp [fits, rUsed]

theorem cycle_B_bound (d a x y b : Int) (h : fits (d-(y-x)) (a-x) b) : y<=d+a := by
  unfold fits at h
  omega

theorem torso_connected (z n m : Int) (hz : z<=3) (hn : 7-z<=n)
    (hm : 7-z<=m) (hs : n+m<=7) : False := by omega

theorem torso_four_cut (n m l : Int) (hn : 3<=n) (hm : 3<=m) (hl : 3<=l)
    (hs : n+m+l<=7) : False := by omega

theorem f_torso_connected (z n m : Int) (hz : z<=4) (hn : 8-z<=n)
    (hm : 8-z<=m) (hs : n+m<=7) : False := by omega

theorem six_private_connected (z n m : Int) (hz : z<=2) (hn : 6-z<=n)
    (hm : 6-z<=m) (hs : n+m<=6) : False := by omega

theorem six_private_three_cut (n m l : Int) (hn : 3<=n) (hm : 3<=m)
    (hl : 3<=l) (hs : n+m+l<=6) : False := by omega

#print axioms f_table
#print axioms a2_three
#print axioms a2_12_block
#print axioms a2_12_two
#print axioms a2_21_one
#print axioms a3_01_force_A
#print axioms a3_01_force_B
#print axioms a3_01_block_A
#print axioms a3_10_force_B
#print axioms a3_10_force_A
#print axioms a3_10_block_B
#print axioms a1_23_force_A
#print axioms a1_23_force_B
#print axioms a1_32_two
#print axioms a1_41_force_B
#print axioms a1_41_block
#print axioms a0_34_block
#print axioms a0_52_two
#print axioms a0_52_block
#print axioms a1_three
#print axioms cycle_B_bound
#print axioms torso_connected
#print axioms torso_four_cut
#print axioms f_torso_connected
#print axioms six_private_connected
#print axioms six_private_three_cut

end SevenCutClosure112
