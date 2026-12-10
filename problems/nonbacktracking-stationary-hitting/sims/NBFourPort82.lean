import Lean

/- Exact scalar certificates for the four-exterior-port replacement lemma.
   The spanning-tree, component-charge and local-edit bridges are analytic. -/
namespace NBFourPort82

def target : Rat := 11/130

def dual1 (K l : Rat) : Rat := K + (11/180)*l
def dual2 (K C l : Rat) : Rat := K + C/10 + l/90
def dual3 (K A : Rat) : Rat := K + (11/288)*A
def dual4 (K A C : Rat) : Rat := K + A/99 + (89/990)*C

theorem dual_bounds (K A C l q s : Rat)
    (hq : l <= q) (hs : 0 <= s)
    (hA : A <= s+(8/5)*q) (hC : C <= s+q/2) :
    max (max (dual1 K l) (dual2 K C l))
      (max (dual3 K A) (dual4 K A C)) <= K+(11/180)*q+s/10 := by
  unfold dual1 dual2 dual3 dual4
  grind

theorem positive_margin : (1/12 : Rat) + 1/780 = target := by unfold target; grind

-- (B,H,u)=(0,1,0); l=8/7, A=21/10, C=1, K=-1/36
theorem case_0_1_0 : target <= dual2 (-1/36) (1) (8/7) := by unfold target dual2; grind
-- (B,H,u)=(0,1,1); l=2, A=69/20, C=5/4, K=-1/18
theorem case_0_1_1 : target <= dual2 (-1/18) (5/4) (2) := by unfold target dual2; grind
-- (B,H,u)=(0,2,0); l=4/5, A=3/2, C=1, K=0
theorem case_0_2_0 : target <= dual2 (0) (1) (4/5) := by unfold target dual2; grind
-- (B,H,u)=(0,2,1); l=1, A=57/20, C=5/4, K=-1/36
theorem case_0_2_1 : target <= dual4 (-1/36) (57/20) (5/4) := by unfold target dual4; grind
-- (B,H,u)=(0,2,2); l=2, A=21/5, C=3/2, K=-1/18
theorem case_0_2_2 : target <= dual4 (-1/18) (21/5) (3/2) := by unfold target dual4; grind
-- (B,H,u)=(0,3,0); l=8/13, A=9/10, C=1/2, K=1/36
theorem case_0_3_0 : target <= dual2 (1/36) (1/2) (8/13) := by unfold target dual2; grind
-- (B,H,u)=(0,3,1); l=4/7, A=9/4, C=3/4, K=0
theorem case_0_3_1 : target <= dual4 (0) (9/4) (3/4) := by unfold target dual4; grind
-- (B,H,u)=(0,3,2); l=1, A=18/5, C=1, K=-1/36
theorem case_0_3_2 : target <= dual3 (-1/36) (18/5) := by unfold target dual3; grind
-- (B,H,u)=(0,3,3); l=2, A=99/20, C=5/4, K=-1/18
theorem case_0_3_3 : target <= dual3 (-1/18) (99/20) := by unfold target dual3; grind
-- (B,H,u)=(0,4,0); l=1/2, A=3/10, C=-1/2, K=1/18
theorem case_0_4_0 : target <= dual1 (1/18) (1/2) := by unfold target dual1; grind
-- (B,H,u)=(0,4,1); l=8/17, A=33/20, C=-1/4, K=1/36
theorem case_0_4_1 : target <= dual3 (1/36) (33/20) := by unfold target dual3; grind
-- (B,H,u)=(0,4,2); l=4/9, A=3, C=0, K=0
theorem case_0_4_2 : target <= dual3 (0) (3) := by unfold target dual3; grind
-- (B,H,u)=(0,4,3); l=1, A=87/20, C=1/4, K=-1/36
theorem case_0_4_3 : target <= dual3 (-1/36) (87/20) := by unfold target dual3; grind
-- (B,H,u)=(0,4,4); l=2, A=57/10, C=1/2, K=-1/18
theorem case_0_4_4 : target <= dual3 (-1/18) (57/10) := by unfold target dual3; grind
-- (B,H,u)=(0,5,0); l=8/19, A=-3/10, C=-2, K=1/12
theorem case_0_5_0 : target <= dual1 (1/12) (8/19) := by unfold target dual1; grind
-- (B,H,u)=(0,5,1); l=2/5, A=21/20, C=-7/4, K=1/18
theorem case_0_5_1 : target <= dual3 (1/18) (21/20) := by unfold target dual3; grind
-- (B,H,u)=(0,5,2); l=8/21, A=12/5, C=-3/2, K=1/36
theorem case_0_5_2 : target <= dual3 (1/36) (12/5) := by unfold target dual3; grind
-- (B,H,u)=(0,5,3); l=4/11, A=15/4, C=-5/4, K=0
theorem case_0_5_3 : target <= dual3 (0) (15/4) := by unfold target dual3; grind
-- (B,H,u)=(0,5,4); l=1, A=51/10, C=-1, K=-1/36
theorem case_0_5_4 : target <= dual3 (-1/36) (51/10) := by unfold target dual3; grind
-- (B,H,u)=(0,5,5); l=2, A=129/20, C=-3/4, K=-1/18
theorem case_0_5_5 : target <= dual3 (-1/18) (129/20) := by unfold target dual3; grind
-- (B,H,u)=(1,1,0); l=1, A=37/20, C=3/4, K=0
theorem case_1_1_0 : target <= dual2 (0) (3/4) (1) := by unfold target dual2; grind
-- (B,H,u)=(1,2,0); l=2/3, A=5/4, C=3/4, K=1/36
theorem case_1_2_0 : target <= dual2 (1/36) (3/4) (2/3) := by unfold target dual2; grind
-- (B,H,u)=(1,2,1); l=1, A=13/5, C=1, K=0
theorem case_1_2_1 : target <= dual4 (0) (13/5) (1) := by unfold target dual4; grind
-- (B,H,u)=(1,3,0); l=1/2, A=13/20, C=1/4, K=1/18
theorem case_1_3_0 : target <= dual1 (1/18) (1/2) := by unfold target dual1; grind
-- (B,H,u)=(1,3,1); l=6/13, A=2, C=1/2, K=1/36
theorem case_1_3_1 : target <= dual3 (1/36) (2) := by unfold target dual3; grind
-- (B,H,u)=(1,3,2); l=1, A=67/20, C=3/4, K=0
theorem case_1_3_2 : target <= dual3 (0) (67/20) := by unfold target dual3; grind
-- (B,H,u)=(1,4,0); l=2/5, A=1/20, C=-3/4, K=1/12
theorem case_1_4_0 : target <= dual1 (1/12) (2/5) := by unfold target dual1; grind
-- (B,H,u)=(1,4,1); l=3/8, A=7/5, C=-1/2, K=1/18
theorem case_1_4_1 : target <= dual3 (1/18) (7/5) := by unfold target dual3; grind
-- (B,H,u)=(1,4,2); l=6/17, A=11/4, C=-1/4, K=1/36
theorem case_1_4_2 : target <= dual3 (1/36) (11/4) := by unfold target dual3; grind
-- (B,H,u)=(1,4,3); l=1, A=41/10, C=0, K=0
theorem case_1_4_3 : target <= dual3 (0) (41/10) := by unfold target dual3; grind
-- (B,H,u)=(2,1,0); l=1, A=8/5, C=1/2, K=1/36
theorem case_2_1_0 : target <= dual1 (1/36) (1) := by unfold target dual1; grind
-- (B,H,u)=(2,2,0); l=1/2, A=1, C=1/2, K=1/18
theorem case_2_2_0 : target <= dual2 (1/18) (1/2) (1/2) := by unfold target dual2; grind
-- (B,H,u)=(3,1,0); l=1, A=27/20, C=1/4, K=1/18
theorem case_3_1_0 : target <= dual1 (1/18) (1) := by unfold target dual1; grind

#print axioms dual_bounds
#print axioms positive_margin
#print axioms case_0_1_0
#print axioms case_0_1_1
#print axioms case_0_2_0
#print axioms case_0_2_1
#print axioms case_0_2_2
#print axioms case_0_3_0
#print axioms case_0_3_1
#print axioms case_0_3_2
#print axioms case_0_3_3
#print axioms case_0_4_0
#print axioms case_0_4_1
#print axioms case_0_4_2
#print axioms case_0_4_3
#print axioms case_0_4_4
#print axioms case_0_5_0
#print axioms case_0_5_1
#print axioms case_0_5_2
#print axioms case_0_5_3
#print axioms case_0_5_4
#print axioms case_0_5_5
#print axioms case_1_1_0
#print axioms case_1_2_0
#print axioms case_1_2_1
#print axioms case_1_3_0
#print axioms case_1_3_1
#print axioms case_1_3_2
#print axioms case_1_4_0
#print axioms case_1_4_1
#print axioms case_1_4_2
#print axioms case_1_4_3
#print axioms case_2_1_0
#print axioms case_2_2_0
#print axioms case_3_1_0
end NBFourPort82
