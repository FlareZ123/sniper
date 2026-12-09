import Std

namespace SmallTiles92

/-- The only possible dimensions of the occupied-fiber incidence table.
    `n ≤ r*c` is joint injectivity; each nonempty fiber has at least two cells. -/
theorem incidenceDimensions (n r c : Nat) (hn : n ≤ 7)
    (hr : 2 ≤ r) (hc : 2 ≤ c) (hrow : 2*r ≤ n) (hcol : 2*c ≤ n)
    (hcap : n ≤ r*c) :
    (r = 2 ∧ c = 2 ∧ n = 4) ∨
    (r = 2 ∧ c = 3 ∧ n = 6) ∨
    (r = 3 ∧ c = 2 ∧ n = 6) ∨
    (r = 3 ∧ c = 3 ∧ (n = 6 ∨ n = 7)) := by
  have hR : r = 2 ∨ r = 3 := by omega
  have hC : c = 2 ∨ c = 3 := by omega
  rcases hR with h | h <;> rcases hC with k | k <;> subst r <;> subst c <;> omega

def bit (b : Bool) : Nat := if b then 1 else 0
def deg (a b c : Bool) : Nat := bit a + bit b + bit c
def pair (a b c : Bool) : Prop := deg a b c = 2
def triple (a b c : Bool) : Prop := a = true ∧ b = true ∧ c = true

def rowType (a b c : Bool) : Nat :=
  if !a then 0 else if !b then 1 else if !c then 2 else 3

/-- At seven occupied cells, a 3x3 table has a triple row and a pair row.
    At six cells, all three pair-row types occur. -/
theorem threeByThree (a b c d e f g h i : Bool)
    (r1 : 2 ≤ deg a b c) (r2 : 2 ≤ deg d e f) (r3 : 2 ≤ deg g h i)
    (c1 : 2 ≤ deg a d g) (c2 : 2 ≤ deg b e h) (c3 : 2 ≤ deg c f i)
    (ht : deg a b c + deg d e f + deg g h i ≤ 7) :
    ((rowType a b c = 3 ∨ rowType d e f = 3 ∨ rowType g h i = 3) ∧
      (pair a b c ∨ pair d e f ∨ pair g h i)) ∨
    ((rowType a b c = 0 ∨ rowType d e f = 0 ∨ rowType g h i = 0) ∧
     (rowType a b c = 1 ∨ rowType d e f = 1 ∨ rowType g h i = 1) ∧
     (rowType a b c = 2 ∨ rowType d e f = 2 ∨ rowType g h i = 2)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases g <;> cases h <;> cases i <;> simp [deg, bit, pair, rowType] at *

/-- Integer sign model of the odd-cycle obstruction. The analytic argument
    uses the identical equation on a nonzero complex weight. -/
theorem threeOpposite (x y z : Int) (hx : x ≠ 0)
    (hxy : x+y=0) (hyz : y+z=0) (hzx : z+x=0) : False := by omega

theorem tripleAndPair (x y z : Int) (hz : z ≠ 0)
    (hxy : x+y=0) (hxyz : x+y+z=0) : False := by omega

#print axioms incidenceDimensions
#print axioms threeByThree
#print axioms threeOpposite
#print axioms tripleAndPair
end SmallTiles92
