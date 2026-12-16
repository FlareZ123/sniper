import Std

namespace ClusterTree72

-- Two packets with ordered, disjoint interiors cannot cross one split.
theorem crossing_unique (a b c d s : Nat)
    (ordered : b <= c) (leftCross : a < s /\ s <= b)
    (rightCross : c < s /\ s <= d) : False := by
  omega

-- A least containing dyadic node has a packet crossing its child boundary.
theorem least_node_crosses (a b lo mid hi : Nat)
    (_ordered : a <= b) (inNode : lo <= a /\ b < hi)
    (notLeft : Not (lo <= a /\ b < mid))
    (notRight : Not (mid <= a /\ b < hi)) : a < mid /\ mid <= b := by
  omega

-- Each rounded packet coefficient is the number of occurrences minus g.
theorem rounded_coeff (k g hits : Nat) (hg : g <= k) (hh : hits <= k) :
    -((k : Int)) <= (hits : Int) - (g : Int) /\
      (hits : Int) - (g : Int) <= (k : Int) := by
  omega

-- Integer majorant for the exponential weight sum on a perfect binary tree.
-- At height 2n a node weight is 2^n; at height 2n+1 it is 2^(n+1).
def evenWeight : Nat -> Nat
  | 0 => 0
  | n+1 => 4 * evenWeight n + 3 * 2^(n+1)

def oddWeight (n : Nat) : Nat := 2 * evenWeight n + 2^(n+1)

theorem even_exact (n : Nat) : evenWeight n + 3*2^n = 3*4^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [evenWeight, Nat.pow_succ]
    omega

theorem even_linear (n : Nat) : evenWeight n <= 3*4^n := by
  have h := even_exact n
  omega

theorem odd_linear (n : Nat) : oddWeight n <= 6*4^n := by
  have h := even_exact n
  unfold oddWeight
  rw [Nat.pow_succ]
  omega

-- Counting two successive height levels gives the even recurrence.
theorem two_levels (n : Nat) : 2 * oddWeight n + 2^(n+1) = evenWeight (n+1) := by
  simp only [oddWeight, evenWeight]
  omega

#print axioms crossing_unique
#print axioms least_node_crosses
#print axioms rounded_coeff
#print axioms even_exact
#print axioms even_linear
#print axioms odd_linear
#print axioms two_levels
end ClusterTree72
