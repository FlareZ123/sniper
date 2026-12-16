import Std

namespace DiameterThree

-- Incremental balanced-clique deficit with the constant -c omitted.
def balancedCost (c : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => balancedCost c n + c + n/c

-- The c=2 cost is the maximum-Wiener tree deficit plus 2;
-- the c=3 cost is the three-clique comparator deficit plus 3.
theorem incremental_gap (n : Nat) (h : 12 ≤ n) :
    3 + n/3 + 1 ≤ 2 + n/2 := by omega

theorem triangle_better (n : Nat) (h : 12 ≤ n) :
    balancedCost 3 n + 2 < balancedCost 2 n + 3 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h' : n < 12
    · have h12 : n = 11 := by omega
      subst n
      decide
    · have h12 : 12 ≤ n := by omega
      have hi := ih h12
      have hg := incremental_gap n h12
      simp only [balancedCost]
      omega

-- The partial-row branch-and-bound uses a residual degree lower bound
-- and a lower bound on each vertex's degree in the square graph.
theorem residual_edge_bound (m mFinal req : Nat)
    (h : 2*m+req ≤ 2*mFinal) : m+(req+1)/2 ≤ mFinal := by omega

theorem proper_neighborhood_bound (n dMin d q : Nat)
    (hd : dMin ≤ d) (hfull : d ≤ n-1)
    (hnear : d ≤ q) (hproper : d < n-1 → d+1 ≤ q) :
    (if dMin < n-1 then dMin+1 else dMin) ≤ q := by
  split <;> rename_i hh
  · by_cases hf : d < n-1
    · have := hproper hf
      omega
    · omega
  · omega

theorem deficit_prune (mLower nearSumLower mFinal qFinal target : Nat)
    (hm : mLower ≤ mFinal) (hq : nearSumLower ≤ 2*qFinal)
    (h : target ≤ mLower+(nearSumLower+1)/2) : target ≤ mFinal+qFinal := by omega

theorem pair_count_bound (n m q : Nat) (hm : n-1 ≤ m) (hq : 2*n-3 ≤ q) :
    (n-1)+(2*n-3) ≤ m+q := by omega

#print axioms incremental_gap
#print axioms triangle_better
#print axioms residual_edge_bound
#print axioms proper_neighborhood_bound
#print axioms deficit_prune
#print axioms pair_count_bound
end DiameterThree
