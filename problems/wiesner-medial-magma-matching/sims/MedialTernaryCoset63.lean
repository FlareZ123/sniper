import Std

namespace MedialTernaryCoset63

-- The variables q1, q2 and q3 denote q, q^2, q^3, respectively.
-- No polynomial normalization or divisibility hypothesis is needed.
theorem incidence_moments (q1 q2 q3 n0 n1 n2 n3 n4 : Int)
    (h0 : n0 + n1 + n2 + n3 + n4 = q3)
    (h1 : n1 + 2*n2 + 3*n3 + 4*n4 = 2*q3)
    (h2 : 2*n2 + 6*n3 + 12*n4 = 4*q3 - 2*q2 - 2*q1)
    (h3 : 6*n3 + 24*n4 = 8*q3 - 20*q2 + 12*q1) :
    n2 = 6*n0 - 5*q2 + 11*q1 ∧
    n3 = -4*n0 + 6*q2 - 10*q1 ∧
    3*n1 = -12*n0 + 2*q3 + 4*q2 - 12*q1 ∧
    3*n4 = 3*n0 + q3 - 7*q2 + 9*q1 := by
  omega

theorem missing_bounds (q1 q2 n0 n2 n3 : Int)
    (h2 : n2 = 6*n0 - 5*q2 + 11*q1)
    (h3 : n3 = -4*n0 + 6*q2 - 10*q1)
    (hn2 : 0 ≤ n2) (hn3 : 0 ≤ n3) :
    5*q2 - 11*q1 ≤ 6*n0 ∧ 4*n0 ≤ 6*q2 - 10*q1 := by
  omega

-- On a compatible dependent triple's affine line, the total incidence
-- lower bound 3q+(2q-4) exceeds the upper bound 4q.
theorem rank_two_line_conflict (q : Int) (hq : 4 < q) :
    4*q < 3*q + (2*q-4) := by omega

-- Arc size 2q-2 is greater than the elementary 2-arc upper bound q+2.
theorem arc_degree_three (q : Int) (hq : 4 < q) :
    q+2 < 2*q-2 := by omega

-- Deficit of the dual arc from the maximal 3-arc size is exactly five.
theorem arc_deficit (q : Int) : (3*q-q+3)-(2*q-2) = 5 := by omega

-- If two thinned cosets cannot contain a matched pair under a bijection,
-- at most one element is retained in each of the q^3 matching edges.
theorem matching_capacity (M a b n00 n10 n01 : Nat)
    (hM : M = n00+n10+n01) (ha : a=n10) (hb : b=n01) : a+b ≤ M := by
  omega

end MedialTernaryCoset63
