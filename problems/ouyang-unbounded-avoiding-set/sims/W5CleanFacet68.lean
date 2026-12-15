import Lean

set_option linter.unusedVariables false

namespace W5CleanFacet68

-- The incidence-gap inequality is analytic; this verifies its numerical consequence.
theorem fullDegreeBound
    (W X Y d2 d3 d4 ell Q t : Int)
    (hX : 0 <= X) (hY : 0 <= Y)
    (hd2 : 0 <= d2) (hd3 : 0 <= d3) (hd4 : 0 <= d4)
    (he : 0 <= ell) (ht : 0 <= t)
    (hcount : W + X = 180 + d2 + d3 + d4 + ell)
    (hQ : Q = W - 7*X - 2*Y + d2 - d4)
    (hs : 3*t <= Q)
    (hHelly : 12 <= 4*t + d2)
    (htree : 4*X + 9 + d3 <= 2*Y + 3*d2)
    (hround : 8*X + 2*t <= 108 + 4*d2 + ell)
    (hclean : 9 <= d2 + d3) :
    172 <= W := by
  omega

-- Exact gap accounting also sharpens the private-point bound via A54's identity.
theorem privatePointBound
    (p D ell Q d2 d3 d4 t e5 : Int)
    (he : 0 <= ell) (hQ : 0 <= Q) (hd2 : 0 <= d2)
    (hd3 : 0 <= d3) (hd4 : 0 <= d4)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (ht : 0 <= t) (hs : 3*t <= Q) (hHelly : 12 <= 4*t+d2)
    (he5 : 0 <= e5) (hp : 2*p = 1212+D+2*e5) (hclean : 9 <= d2+d3) : 617 <= p := by
  omega

-- A nonzero rectangle discrepancy forces at least four failed rectangles.
-- The finite 3-by-3 matrix combinatorics is checked over arbitrary integers
-- (rational entries may be cleared by a common denominator).
def nz (x : Int) : Int := if x = 0 then 0 else 1

theorem nonadditiveRectangles (a b c d : Int)
    (hn : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0 ∨ d ≠ 0) :
    4 <= nz a + nz b + nz (a-b) + nz c + nz d + nz (c-d) +
          nz (a-c) + nz (b-d) + nz (a-b-c+d) := by
  unfold nz
  split <;> split <;> split <;> split <;> split <;> split <;> split <;> split <;> split <;> omega

#print axioms fullDegreeBound
#print axioms privatePointBound
#print axioms nonadditiveRectangles
end W5CleanFacet68
