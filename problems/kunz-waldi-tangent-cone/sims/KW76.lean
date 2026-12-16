import Std.Tactic

namespace KW76

-- The strict no-wrap estimate follows from the rectangle and the
-- excluded redundant corner.  We use doubled bounds, not division.
theorem noWrap (p q x y : Int)
    (_hp : 3 <= p) (hq : p < q) (hx : 2*x <= q) (hy : 2*y <= p)
    (hnot : q - p = 1 -> 2*x + 2*y <= p + q - 3)
    (hpar : 2*x + 2*y < p + q) :
    1+x+y-p < q-p := by
  have hsum : 2*x+2*y <= p+q-1 := by omega
  by_cases h : q-p = 1
  · have := hnot h
    omega
  · omega

-- Replacing two extra generators does not lower length when their
-- total coordinate deficit is at least two.
theorem pairLength (p q xi xj yi yj : Int)
    (hx : xi+xj <= q) (hy : yi+yj <= p)
    (h : xi+yi+xj+yj <= p+q-2) :
    0 <= q-xi-xj ∧ 0 <= p-yi-yj ∧
      2 <= (q-xi-xj)+(p-yi-yj) := by omega

-- Core lost-to-born injection arithmetic, for j=0 as well as j>0.
theorem birthArithmetic (r bi bj xi xj ei ej D dj n : Int)
    (hxi : xj < xi) (hei : ej <= ei) (hr : bi <= r)
    (hD : D = ei+xi-bi) (hdj : dj = ej+xj-bj)
    (hj : D < dj) (hn : n = r-xj-1+D) :
    bj < r-(dj-D) ∧ r-(dj-D)<r ∧
    n+1 = r-(dj-D)-bj+ej := by omega

-- A second lost basis vector for the same newly feasible index j
-- cannot lie at the same degree: the previous maximum is monotone.
theorem lossDistinct (r r' D D' x n : Int)
    (hr : r < r') (hD : D <= D')
    (hn : n = r-x-1+D) (hn' : n = r'-x-1+D') : False := by omega

-- A strict record jump separates successive homogeneous blocks by
-- at least one degree, even when the new record is the pure p,q row.
theorem gapAtJump (r xi xj di dj : Int)
    (h : di < dj) (_hx : xj < xi) :
    (r-xi+di)+(xi-xj)-1 <= (r-xj+dj)-2 := by omega

-- The final block starts no later than its residue index, and any
-- finite block endpoint lies strictly below the next block start.
theorem startBound (r b eps p : Int)
    (hr : r < p) (he : eps <= b) : r-b+eps <= p-1 := by omega
theorem finiteBound (endpoint start p : Int)
    (he : endpoint <= start-2) (hs : start <= p-1) : endpoint <= p-3 := by omega

-- A particular literal KW counterexample: h=15 is a gap of <6,7>
-- and none of the three generators is a combination of the other two.
theorem gap15 (a b : Nat) : 6*a+7*b ≠ 15 := by omega
theorem minimal6 (a b : Nat) : 7*a+15*b ≠ 6 := by omega
theorem minimal7 (a b : Nat) : 6*a+15*b ≠ 7 := by omega

theorem relation15square : (2:Nat)*15=5*6 := by decide
theorem relation15mixed : (3:Nat)*7=6+15 := by decide

end KW76

#print axioms KW76.noWrap
#print axioms KW76.pairLength
#print axioms KW76.birthArithmetic
#print axioms KW76.lossDistinct
#print axioms KW76.gapAtJump
#print axioms KW76.startBound
#print axioms KW76.finiteBound
#print axioms KW76.gap15
#print axioms KW76.minimal6
#print axioms KW76.minimal7
#print axioms KW76.relation15square
#print axioms KW76.relation15mixed
