import Std

namespace ErodedThreeRow16

-- The even coefficient loss fits seven eighths of the main second term.
theorem evenMargin (K : Nat) (hK : 11 ≤ K) :
    12*K+8 ≤ 7*(2*K-2) := by omega

theorem oddMargin (K S B C : Nat) (hS : S ≤ K) (hB : 4*C ≤ B) :
    4*S*C ≤ K*B := by
  calc
    4*S*C = S*(4*C) := by simp [Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ K*B := Nat.mul_le_mul hS hB

-- Binomial coefficient ratio K/(K-j) is at most j+1 when j<K.
theorem balancedRatio (K j : Nat) (hj : j < K) :
    K ≤ (j+1)*(K-j) := by
  have h : 1 ≤ K-j := by omega
  have hm : j ≤ j*(K-j) := by
    simpa using Nat.mul_le_mul_left j h
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem succ_le_pow (j : Nat) : j+1 ≤ 2^j := by
  induction j with
  | zero => decide
  | succ j ih => rw [Nat.pow_succ]; omega

theorem balancedRatioPow (K j : Nat) (hj : j<K) :
    K ≤ 2^j*(K-j) :=
  Nat.le_trans (balancedRatio K j hj) (Nat.mul_le_mul_right (K-j) (succ_le_pow j))

-- Large imbalance: after a constant radix subtraction, all high
-- coordinates still have the ordinary carry budget.
theorem stageBudget (S K : Nat) (h : 5 ≤ S*K) :
    5*(S*K+1) ≤ 6*(S*K) := by omega

theorem twoSidedBudget (d K : Nat) (hd : 2 ≤ d) (hk : 1 ≤ K) :
    (d-2)*(K-1)+(K-1)+2*(d-1) = (d-1)*(K+1) := by
  have hd' : d-1 = (d-2)+1 := by omega
  have hk' : K+1 = (K-1)+2 := by omega
  rw [hk',Nat.mul_add,hd',Nat.add_mul,Nat.one_mul]
  omega

-- The common half-word endpoint residue always exists because K-1
-- is congruent to -1. This is the base congruence used in the proof.
theorem modNegOne (K : Int) (_hk : 1 ≤ K) : (K-1) % K = (-1) % K := by
  rw [show K-1 = K+(-1) by omega,Int.add_emod]
  simp

end ErodedThreeRow16
#print axioms ErodedThreeRow16.evenMargin
#print axioms ErodedThreeRow16.oddMargin
#print axioms ErodedThreeRow16.balancedRatio
#print axioms ErodedThreeRow16.succ_le_pow
#print axioms ErodedThreeRow16.balancedRatioPow
#print axioms ErodedThreeRow16.stageBudget
#print axioms ErodedThreeRow16.twoSidedBudget
#print axioms ErodedThreeRow16.modNegOne
