import Lean

set_option linter.unusedVariables false

namespace W5WeightedFacet68

-- All gap, bad-face and clean-face inequalities below are analytic inputs.
theorem additiveGap (d2 d3 absent : Int)
    (h2 : 0 <= d2) (h3 : 0 <= d3) (ha : 0 <= absent)
    (hc : 27 <= 3*d2+d3)
    (habs : 5*absent <= d2)
    (hw : 18 <= d2+absent+2*d3) : 13 <= d2+d3 := by omega

theorem oneCellGap (d2 d3 : Int)
    (h2 : 0 <= d2) (h3 : 0 <= d3)
    (hc : 36 <= 3*d2+d3)
    (hw : 16 <= d2+2*d3) : 14 <= d2+d3 := by omega

theorem sixRectangleGap (d2 d3 : Int)
    (h2 : 0 <= d2) (h3 : 0 <= d3)
    (hc : 45 <= 3*d2+d3)
    (hw : 18 <= d2+2*d3) : 16 <= d2+d3 := by omega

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
    (hclean : 13 <= d2 + d3) : 174 <= W := by omega

theorem privatePointBound
    (p D ell Q d2 d3 d4 t e5 : Int)
    (he : 0 <= ell) (hQ : 0 <= Q) (hd2 : 0 <= d2)
    (hd3 : 0 <= d3) (hd4 : 0 <= d4)
    (hD : D = 3*ell+Q+2*d2+3*d3+4*d4)
    (ht : 0 <= t) (hs : 3*t <= Q) (hHelly : 12 <= 4*t+d2)
    (he5 : 0 <= e5) (hp : 2*p = 1212+D+2*e5) (hclean : 13 <= d2+d3) : 619 <= p := by omega

#print axioms additiveGap
#print axioms oneCellGap
#print axioms sixRectangleGap
#print axioms fullDegreeBound
#print axioms privatePointBound
end W5WeightedFacet68
