import Std

namespace SharpTwoPartResilience58

-- Same-centered-sign starts have a large common raw neighborhood.
theorem samePositiveCommon (r d x y : Int)
    (hx : x <= r-d) (hy : y <= r-d) (hd : d <= r)
    (hx0 : 0 <= 2*x+d) (hy0 : 0 <= 2*y+d) (hd0 : 0 <= d) :
    r+1 <= 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem sameNegativeCommon (r d x y : Int)
    (hx : -r <= x) (hy : -r <= y) (hd : d <= r)
    (hx0 : 2*x+d < 0) (hy0 : 2*y+d < 0) (hd0 : 0 <= d) :
    r+1 <= 2*r+1-d-max 0 (max (-x-d) (-y-d))-max 0 (max x y) := by omega

theorem nonemptyCommon (r t u : Int) (h : 2*t+2*u <= r) :
    0 < r+1-2*t-2*u := by omega

-- Midpoints are doubled in this lemma. With no same-sign edges, the
-- combined central gap widths must each saturate their deletion budgets.
theorem exactCentralGaps (r t RA RB LA LB : Int)
    (hr : r = 2*t) (hp : 2*r+2 <= RA+RB) (hn : LA+LB <= -2*r-2)
    (ha : RA-LA <= 2*(2*t+1)) (hb : RB-LB <= 2*(2*t+1)) :
    RA-LA = 2*(r+1) ∧ RB-LB = 2*(r+1) ∧
    RA+RB = 2*r+2 ∧ LA+LB = -2*r-2 := by omega

theorem aboveBoundaryConnected (r t RA RB LA LB : Int)
    (hr : 2*t < r) (hp : 2*r+2 <= RA+RB) (hn : LA+LB <= -2*r-2)
    (ha : RA-LA <= 2*(2*t+1)) (hb : RB-LB <= 2*(2*t+1)) : False := by omega

-- Prefix-count lower bound for two same-sign halves, in doubled units.
-- Here LA,LB are twice the number of grid positions, not midpoint labels.
theorem prefixLengths (r d RA RB LA LB : Int)
    (hd : d <= r) (ha : RA <= 2*r-d) (hb : RB <= 2*r-d)
    (hLA : LA = max 0 (min (2*r-d) (2*r-RB)-RA+2))
    (hLB : LB = max 0 (min (2*r-d) (2*r-RA)-RB+2)) :
    max 0 (2*r+2-RA-RB) <= LA+LB := by omega

theorem oppositePairingContradiction (r t u P N Lp Ln : Int)
    (hu : 1 <= u) (hr : 2*t+2*u <= r)
    (hp : max 0 (r+1-P) <= Lp) (hn : max 0 (r+1-N) <= Ln)
    (h : P+N-2+Lp+Ln-2*u <= 4*t) : False := by omega

theorem samePairingContradiction (r t u d : Int)
    (hu : 1 <= u) (hr : 2*t+2*u <= r) (hd : d <= r)
    (h : 2*(2*r+1-d-2*t) <= 2*u+2) : False := by omega

theorem blockExterior (p r d x : Int)
    (hx : x <= p ∨ p+r+1 <= x) :
    x+d < p+d+1 ∨ p+r < x := by omega

theorem interiorAnchor (t d k : Int) (ht : 2 <= t)
    (hdk : d+k <= t+2) : k < 2*t+1-d := by omega

theorem boundaryPairCancellation (w2 w3 wl wr : Int)
    (hl : w3 = wl+w2) (hr : w3=w2+wr) : wl=wr := by omega

def fA (x : Int) : Int := if 0 < x then 1 else 0
def fB (x : Int) : Int := if x < 0 then -1 else 0
def fC (x : Int) : Int := if x = -2 then -1 else if x = 2 then 1 else 0

theorem singleDeletionObstruction (a b c : Int)
    (ha : -2 <= a ∧ a <= 2 ∧ a ≠ 0)
    (hb : -2 <= b ∧ b <= 2 ∧ b ≠ 0)
    (hc : -2 <= c ∧ c <= 2) (h : a+b+c=0) :
    fA a+fB b+fC c=0 := by
  unfold fA fB fC
  split <;> split <;> split <;> (try split) <;> omega

theorem obstructionNonaffine (a w : Int) :
    ¬ (fA (-2)=a+(-2)*w ∧ fA (-1)=a+(-1)*w ∧ fA 1=a+w) := by
  simp [fA]
  omega

#print axioms samePositiveCommon
#print axioms sameNegativeCommon
#print axioms nonemptyCommon
#print axioms exactCentralGaps
#print axioms aboveBoundaryConnected
#print axioms prefixLengths
#print axioms oppositePairingContradiction
#print axioms samePairingContradiction
#print axioms blockExterior
#print axioms interiorAnchor
#print axioms boundaryPairCancellation
#print axioms singleDeletionObstruction
#print axioms obstructionNonaffine

end SharpTwoPartResilience58
