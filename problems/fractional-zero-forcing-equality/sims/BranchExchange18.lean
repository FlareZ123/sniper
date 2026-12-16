import Std

namespace BranchExchange18

-- The integer counts are intersections of a fort with the three minimum
-- covers S1=D∪X'∪Y, S2=D∪X∪Y', S3⊇X∪Y.
-- S1, S2 partitions are disjoint; X and Y are disjoint subsets of S3.
theorem exchange_counts (a c y d s1 s2 s3 : Nat)
    (h1 : 1 ≤ s1) (h2 : 1 ≤ s2) (h3 : 1 ≤ s3)
    (hs1 : s1 = d + c + y)
    (hs2 : d + a ≤ s2) (hs3 : a + y ≤ s3) :
    2 + a ≤ s2 + s3 + c := by
  by_cases hc : c = 0
  · by_cases hy : y = 0
    · omega
    · omega
  · omega

-- The proposed cover is half of 1_S2 + 1_S3 - 1_X + 1_X'.
-- X⊆S2 ensures the coefficients are nonnegative.
theorem exchange_weight_nonneg (s2 s3 x xp : Nat) (hx : x ≤ s2) :
    x ≤ s2 + s3 + xp := by omega

theorem exchange_total (k a c : Nat) (ha : a = c + 1) (hk : a ≤ k) :
    2*k + c - a = 2*k - 1 := by omega

theorem exchange_deficit (k a c : Nat) (ha : a = c + 1) (hk : a ≤ k) :
    2*k + c - a < 2*k := by omega

-- If an integer path-cover forest deletes e edges and covers a tree
-- with no adjacent branching vertices, degree excess gives L-2 cuts.
theorem bridge_leaf_lower (leaves excess deleted paths : Nat)
    (hleaves : leaves = excess + 2) (hcut : excess ≤ deleted)
    (hpaths : paths = deleted + 1) : leaves - 1 ≤ paths := by omega

end BranchExchange18

#print axioms BranchExchange18.exchange_counts
#print axioms BranchExchange18.exchange_weight_nonneg
#print axioms BranchExchange18.exchange_total
#print axioms BranchExchange18.exchange_deficit
#print axioms BranchExchange18.bridge_leaf_lower
