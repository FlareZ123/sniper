import Std

set_option maxHeartbeats 2000000

namespace HubProfile68

-- g=d-2. The two whole-component selection types give these bounds.
theorem uniform (a b g : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hg : 0 <= g ∧ g <= 3)
    (hA : 0 <= g - 2*a ∧ g - 2*a <= 2)
    (hB : 0 <= g + 2*a - 2*b ∧ g + 2*a - 2*b <= 2) :
    (a=0 ∧ b=0 ∧ g=0) ∨ (a=0 ∧ b=0 ∧ g=1) ∨
    (a=0 ∧ b=0 ∧ g=2) ∨ (a=0 ∧ b=1 ∧ g=2) ∨
    (a=1 ∧ b=1 ∧ g=2) ∨ (a=1 ∧ b=2 ∧ g=2) ∨
    (a=1 ∧ b=2 ∧ g=3) := by omega

-- E is the number of high a entries, m/M the extrema of cross-pair sums.
-- The graph-free binary shape analysis is separated from these equations.
theorem nonuniformA (a b g E m M : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hg : 0 <= g ∧ g <= 3)
    (shape : (E=1 ∧ m=0 ∧ M=1) ∨ (E=2 ∧ m=0 ∧ M=1) ∨
      (E=4 ∧ m=1 ∧ M=2) ∨ (E=5 ∧ m=1 ∧ M=2))
    (hA : g - 2*a - E + 2*m = 0)
    (hB : g + 2*a - 2*b + E - 2*M = 0) :
    (a=0 ∧ E=1 ∧ b=0 ∧ g=1) ∨
    (a=1 ∧ E=1 ∧ b=2 ∧ g=3) ∨
    (a=0 ∧ E=2 ∧ b=1 ∧ g=2) ∨
    (a=0 ∧ E=4 ∧ b=1 ∧ g=2) ∨
    (a=0 ∧ E=5 ∧ b=2 ∧ g=3) := by
  rcases shape with h | h | h | h <;> omega

-- F is the number of high b entries. Their unique exceptional coordinate
-- gives the minimum of the two relevant selection sums.
theorem nonuniformB (a b g F m n : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hg : 0 <= g ∧ g <= 3)
    (shape : (F=1 ∧ m=0 ∧ n=0) ∨ (F=5 ∧ m=2 ∧ n=1))
    (hA : g - 2*a - F + 2*m = 0)
    (hB : g + 2*a - 2*b - F + 2*n = 0) :
    (a=0 ∧ F=1 ∧ b=0 ∧ g=1) ∨
    (a=1 ∧ F=1 ∧ b=2 ∧ g=3) ∨
    (a=1 ∧ F=5 ∧ b=1 ∧ g=3) := by omega

-- All possible two-dimensional slack pairs after scalar classification.
def validSlack (a b : Int) : Prop :=
  (a=0 ∧ b=0) ∨ (a=3 ∧ b=3) ∨ (a=6 ∧ b=6) ∨
  (a=6 ∧ b=0) ∨ (a=0 ∧ b=6) ∨ (a=2 ∧ b=4) ∨
  (a=4 ∧ b=2) ∨ (a=3 ∧ b=2) ∨ (a=3 ∧ b=4)

theorem slack_gap (a b : Int) (h : validSlack a b) :
    (a=0 ∧ b=0) ∨ 5 <= a+b := by unfold validSlack at h; omega

theorem complementary_slacks (a b c d : Int)
    (h₁ : validSlack a b) (_h₂ : validSlack c d)
    (nz₁ : a+b > 0) (nz₂ : c+d > 0)
    (s₁ : a+c=6) (s₂ : b+d=6) :
    (a=3 ∧ b=3 ∧ c=3 ∧ d=3) ∨
    (a=6 ∧ b=0 ∧ c=0 ∧ d=6) ∨
    (a=0 ∧ b=6 ∧ c=6 ∧ d=0) ∨
    (a=2 ∧ b=4 ∧ c=4 ∧ d=2) ∨
    (a=4 ∧ b=2 ∧ c=2 ∧ d=4) ∨
    (a=3 ∧ b=2 ∧ c=3 ∧ d=4) ∨
    (a=3 ∧ b=4 ∧ c=3 ∧ d=2) := by
  unfold validSlack at h₁ _h₂
  rcases h₁ with h | h | h | h | h | h | h | h | h <;> omega

-- The degree multiset (2,2,2,4,5,5) cannot occur if the three low
-- vertices are independent, since the high triple has at most 3 edges.
theorem impossible_three_low (x y : Int) (hx : x=6) (hy : y<=3)
    (hs : 14=x+2*y) : False := by omega

-- The multiset (2,2,4,4,4,4) forces a K4 on the four high vertices.
theorem four_high_clique (x y : Int) (hx : x=4)
    (hs : 16=x+2*y) : y=6 := by omega

-- A degree-two vertex adjacent to two adjacent degree-four vertices yields
-- a triple of internal cut 4, below ceil(3*3/2)=5.
theorem low_triangle_cut (c : Int) (h : c=2+4+4-2*3) :
    2*c < 3*3 := by omega

#print axioms uniform
#print axioms nonuniformA
#print axioms nonuniformB
#print axioms slack_gap
#print axioms complementary_slacks
#print axioms impossible_three_low
#print axioms four_high_clique
#print axioms low_triangle_cut

end HubProfile68
