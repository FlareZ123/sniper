import Lean

namespace W5FacetTree68

-- All quantities are integer-valued counts. This checks only the scalar
-- implication; the analytic tree-shrinking and exposed-face lemmas are separate.
theorem fullDegreeBound
    (W X Y d2 d3 d4 ell Q t : Int)
    (hX : 0 <= X) (hY : 0 <= Y)
    (hd2 : 0 <= d2) (hd3 : 0 <= d3) (hd4 : 0 <= d4)
    (he : 0 <= ell) (ht : 0 <= t)
    (hcount : W + X = 180 + d2 + d3 + d4 + ell)
    (hQ : Q = W - 7*X - 2*Y + d2 - d4)
    (hs : 3*t <= Q)
    (hHelly : 12 <= 4*t + d2)
    (htree : 4*X + 9 <= 2*Y + 3*d2)
    (hround : 8*X + 2*t <= 108 + 4*d2 + ell) :
    168 <= W := by
  omega

-- A local integral rounding inequality used in the proof. The score excess s
-- is extracted before rounding, preventing loss of a unit at each facet.
theorem localRound (A B q s ell b : Int)
    (hq : 0 <= q) (hs : 0 <= s) (he : 0 <= ell) (hb : 0 <= b)
    (hdefect : 2*A + B + q + 3*s = 20 + ell)
    (htree : A + 1 - b <= B) :
    2*(A+s) <= 12 + ell + b := by
  omega

-- With a zero incidence gap, the tree constraint does not permit the old
-- degree-six boundary, even before any finer geometric restrictions.
theorem zeroGapBound (A s : Int) (h : 2*(A+s) <= 12) : A+s <= 6 := by omega

#print axioms fullDegreeBound
#print axioms localRound
#print axioms zeroGapBound
end W5FacetTree68
