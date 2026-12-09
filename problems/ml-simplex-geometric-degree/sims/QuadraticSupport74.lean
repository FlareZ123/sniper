import Std

namespace QuadraticSupport74

-- The coefficient identities follow analytically by homogenizing at degree two.
-- Here the support and count consequences are checked over exact rationals.

theorem pure_pos (l q : Rat) (h : q = 1 - l) :
    0 < q ↔ l < 1 := by
  grind

theorem mixed_pos (li lj q : Rat) (hi : li ≤ 1) (hj : lj ≤ 1)
    (h : q = 2 - li - lj) : 0 < q ↔ li < 1 ∨ lj < 1 := by
  grind

theorem pure_bound (l q : Rat) (hq : 0 ≤ q) (h : q = 1 - l) :
    l ≤ 1 := by
  grind

theorem linear_outside (l : Rat) (h : l = 1) : 0 < l := by
  grind

theorem cubic_example (x y z : Rat) (h : x+y+z=1) :
  x^3+y^3+z^3+3*x*y+3*x*z+3*y^2*z+3*y*z^2=1 := by
  grind

#print axioms pure_pos
#print axioms mixed_pos
#print axioms pure_bound
#print axioms linear_outside
#print axioms cubic_example
end QuadraticSupport74
