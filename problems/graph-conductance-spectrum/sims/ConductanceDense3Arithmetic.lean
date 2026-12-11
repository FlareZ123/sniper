import Std

namespace Dense3Arithmetic

-- The variance is at most 4q+9 for a matching of size q.
-- At k >= 6 the even baseline k^2-5k is at least 6.
theorem evenSquare (q : Int) (hq : 2 ≤ q) :
    25 * (4*q+9) < (12+5*q)*(12+5*q) := by
  have h : 2*q ≤ q*q := Int.mul_le_mul_of_nonneg_right hq (by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_assoc]
  rw [Int.mul_left_comm q 5 q]
  omega

theorem evenBase (k : Int) (hk : 6 ≤ k) : 6 ≤ k*k-5*k := by
  have h : 6*k ≤ k*k := Int.mul_le_mul_of_nonneg_right hk (by omega)
  omega

-- For k >= 9, mu = k-d/2 >= 15/2. Clearing denominator 60
-- in the Cauchy penalty leaves this strictly positive quantity.
theorem oddLarge (q : Int) (hq : 1 ≤ q) :
    5*(4*q+9) < 150*q := by omega

theorem oddBase (k : Int) (hk : 9 ≤ k) : 0 ≤ k*k-9*k := by
  have h : 9*k ≤ k*k := Int.mul_le_mul_of_nonneg_right hk (by omega)
  omega

-- At n=2k+1, the number of matching-unmatched edges is bounded
-- by both 2q and (2k+1-2q)d.  This bounds M by mUpper.
def mUpper (k q d : Int) : Int := min (4*q) (3*q+((2*k+1-2*q)*d)/2)

-- Four times (2k-d) times the lower bound on E[margin]+1.
-- The margin is an integer; positivity suffices to find a nonnegative cut.
def scaledOdd (k q d : Int) : Int :=
    4*(2*k-d)*(k*k-9*k+1) +
    2*(2*k-d)*(9*q-mUpper k q d+5*d) - 5*(4*q+d*d)

def checkOdd (k first : Nat) : Bool :=
  (List.range (k+1-first)).all fun i =>
    (List.range 4).all fun d => decide (0 < scaledOdd k (first+i) d)

theorem n15 : checkOdd 7 5 = true := by decide
theorem n17 : checkOdd 8 3 = true := by decide

-- Matching size is additive, and a connected subcubic graph has
-- q >= (n-1)/3 from a proper 3-edge-coloring of its spanning tree.
-- Thus the component generator through order 13 covers both pruned cases.
theorem component15 (n q : Nat) (hq : q ≤ 4) (h : n ≤ 3*q+1) : n ≤ 13 := by omega
theorem component17 (n q : Nat) (hq : q ≤ 2) (h : n ≤ 3*q+1) : n ≤ 7 := by omega

-- Cross-multiplied arithmetic for the 22 exact reduced values, expressed
-- as either one of five infinite progressions or six known sporadics.
def ratios : List (Nat × Nat) := [(53,95),(19,34),(71,127),(23,41),(9,16),(13,23),(55,97),(4,7),(27,47),(41,71),(7,12),(17,29),(29,49),(3,5),(19,31),(5,8),(7,11),(11,17),(2,3),(5,7),(3,4),(1,1)]
def sporadic : List (Nat × Nat) := [(3,4),(5,7),(11,17),(19,31),(29,49),(41,71)]
def progressions : List (Nat × Nat) := [(1,5),(2,1),(3,6),(4,11),(5,16)]
def belongs (x : Nat × Nat) : Bool :=
  sporadic.contains x || progressions.any (fun gd =>
    (List.range 128).any fun t =>
      9*x.1*(gd.2+9*t) == x.2*(5*(gd.2+9*t)+2*gd.1))

theorem allInKnownSpectrum : ratios.all belongs = true := by decide

#print axioms evenSquare
#print axioms evenBase
#print axioms oddLarge
#print axioms oddBase
#print axioms n15
#print axioms n17
#print axioms component15
#print axioms component17
#print axioms allInKnownSpectrum
end Dense3Arithmetic
