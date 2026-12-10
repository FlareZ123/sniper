import Std
namespace CoverCritical53
def criticalBound (k : Nat) : Nat → Nat
 | 0 => 0
 | a+1 => 1+(k-1)*criticalBound k a
theorem criticalBound_one (k : Nat) : criticalBound k 1 = 1 := by
  simp [criticalBound]
theorem criticalBound_two (k : Nat) (hk : 1 ≤ k) :
    criticalBound k 2 = k := by
  simp [criticalBound]; omega
theorem critical_rank_three (n k : Nat) (hk : 1 ≤ k)
    (h : n ≤ k*criticalBound k 2) : n ≤ k*k := by
  rwa [criticalBound_two k hk] at h
theorem transfer_budget : (5 : Nat) < 7 := by decide
theorem abs_omission_bound (P n p D r : Nat) (hD : P=n+D)
    (hp : p ≤ n) (hr : 1 ≤ r) (h : P-p ≤ r*D) :
    D+2*(n-p) ≤ (2*r-1)*D := by
  rw [Nat.sub_mul, Nat.mul_assoc, Nat.one_mul]
  omega
theorem scalar_sparse_margin (u P : Nat)
    (h : 32*u ≤ P) : 2*u ≤ P := by omega
theorem square_balance (a b : Int) :
    a*a+b*b-((a-1)*(a-1)+(b+1)*(b+1)) = 2*(a-b-1) := by
  grind
#print axioms criticalBound_one
#print axioms criticalBound_two
#print axioms critical_rank_three
#print axioms transfer_budget
#print axioms abs_omission_bound
#print axioms scalar_sparse_margin
#print axioms square_balance
end CoverCritical53
