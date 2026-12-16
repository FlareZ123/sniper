import Std

namespace SignedLocalRelations58

theorem defectRange (a b c : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) (hc : 0 ≤ c ∧ c ≤ 1) :
    -2 ≤ a - b - c ∧ a - b - c ≤ 1 := by omega

theorem differenceRange (a b : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1) :
    -1 ≤ a-b ∧ a-b ≤ 1 := by omega

theorem swapAlongPath (b1 b2 b3 d1 d2 : Int)
    (h1 : -d1 ≤ b1-b2 ∧ b1-b2 ≤ d1)
    (h2 : -d2 ≤ b2-b3 ∧ b2-b3 ≤ d2) :
    -(d1+d2) ≤ b1-b3 ∧ b1-b3 ≤ d1+d2 := by omega

theorem integerFractionalCost (g m r : Nat) (h : m*g ≤ r) :
    m*(g-1) ≤ r := by
  have h' : g-1 ≤ g := Nat.sub_le g 1
  exact Nat.le_trans (Nat.mul_le_mul_left m h') h

def pos (a : Int) : Int := if a = 1 then 1 else 0
def neg (a : Int) : Int := if a = -1 then 1 else 0

theorem ternaryRectangle (a b : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1) :
    a*b = pos a * pos b + neg a * neg b - pos a * neg b - neg a * pos b := by
  have ha' : a = -1 ∨ a = 0 ∨ a = 1 := by omega
  have hb' : b = -1 ∨ b = 0 ∨ b = 1 := by omega
  rcases ha' with h|h|h <;> rcases hb' with k|k|k <;> subst a <;> subst b <;> decide

theorem rootDiffRange (x y n : Nat) (hx : x ≤ n) (hy : y ≤ n) :
    -(n : Int) ≤ (x : Int)-(y : Int) ∧ (x : Int)-(y : Int) ≤ n := by omega

#print axioms defectRange
#print axioms differenceRange
#print axioms swapAlongPath
#print axioms integerFractionalCost
#print axioms ternaryRectangle
#print axioms rootDiffRange
end SignedLocalRelations58
