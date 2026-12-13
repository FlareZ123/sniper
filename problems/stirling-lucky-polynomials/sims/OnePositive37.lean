import Std

namespace OnePositive37

-- The elementary exponential envelopes used by the single-positive sum.
theorem twoR_le_pow (R : Nat) : 2*R ≤ 2^R := by
  induction R with
  | zero => decide
  | succ R ih =>
    rw [Nat.pow_succ]
    cases R with
    | zero => decide
    | succ R => omega

theorem twoR_plus_c (R c : Nat) (hc : 2 ≤ c) : 2*R+c ≤ c*2^R := by
  induction R with
  | zero => simp
  | succ R ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    omega

-- Exact edge/matching census: one even-sized run contributes 1 to 2R-A.
def runMatch (L : Nat) : Nat := L/2

def runEdges (L : Nat) : Nat := L-1

theorem run_excess (L : Nat) (hL : 0 < L) :
    2*runMatch L = runEdges L + (if L%2=0 then 1 else 0) := by
  unfold runMatch runEdges
  split <;> omega

theorem remove_last_run (L : Nat) (hL : 0 < L) :
    runMatch L = runMatch (L-1) + (if L%2=0 then 1 else 0) := by
  unfold runMatch
  split <;> omega

-- Algebra for the augmented bottom pair and cluster budget.
theorem augmented_numerator (R A K E : Nat)
    (hE : 2 ≤ E) (hA : E+K ≤ A+3) (hRA : A+1 ≤ 2*R) :
    K+(2*R-(A+1)) ≤ 2*R := by omega

-- Endpoint budgets from p+E=2M, h=ceil(p/2).
theorem high_endpoint (p M E k : Nat) (hp : p+E=2*M)
    (hE : 5 ≤ E) (hk : k+M ≤ p+2) : k+1 ≤ (p+1)/2 := by omega

theorem four_endpoint (p M k delta : Nat) (hp : p+4=2*M)
    (hd : delta ≤ 2) (hk : k+M ≤ p+delta) :
    k ≤ (p+1)/2 ∧ (delta ≤ 1 → k+1 ≤ (p+1)/2) := by omega

theorem cluster_budget (p t K : Nat) (ht : K≤t)
    (hp : t+2*(K-1)≤p) (hp4 : 4≤p) : K≤(p+1)/2 := by omega

theorem cluster_slack (p t K h : Nat) (ht : K≤t)
    (hp : t+2*(K-1)≤p) (hph : p=2*h) (hK : 1≤K) :
    3*(K-1) ≤ 2*h-1 := by omega

-- In the highest swapped idle-singleton/root pair, the earlier common
-- recorded time has rank 1 in one list and rank 2 in the other.
theorem mixed_pair_rank_contradiction (rP rQ : Nat)
    (hdiag : rP=rQ) (hP : rP=1) (hQ : rQ=2) : False := by omega

end OnePositive37

#print axioms OnePositive37.twoR_le_pow
#print axioms OnePositive37.twoR_plus_c
#print axioms OnePositive37.run_excess
#print axioms OnePositive37.remove_last_run
#print axioms OnePositive37.augmented_numerator
#print axioms OnePositive37.high_endpoint
#print axioms OnePositive37.four_endpoint
#print axioms OnePositive37.cluster_budget
#print axioms OnePositive37.cluster_slack
#print axioms OnePositive37.mixed_pair_rank_contradiction
