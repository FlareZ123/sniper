import Std
namespace FixedCoreTies85
set_option maxHeartbeats 0

-- Rightmost tied index: all large indices are positive, and the next
-- increment after the final zero is strictly positive.
theorem afterLastTie (a b : Rat) (hab : a <= b) (hne : a ≠ b) : 0 < b-a := by grind

-- The growing cycle's factor error at k>=2 has exponential base <=1/sqrt(2),
-- strictly below the next right weight's base >=8/9. Squared comparison.
theorem rightBaseMargin : (1/2 : Rat) < (8/9)^2 := by decide +kernel

theorem rightTailStrict (k : Nat) : k*(k+3)<(k+1)*(k+2) := by grind

-- Positive cross-multiplied version of 1-1/k^2 < 1-1/(k+1)^2.
theorem leftRightBase (k : Nat) (hk : 2 <= k) :
    (k*k-1)*((k+1)*(k+1)) < ((k+1)*(k+1)-1)*(k*k) := by
  have h1 : 0 < k*k := Nat.mul_pos (by omega) (by omega)
  have h2 : 0 < (k+1)*(k+1) := Nat.mul_pos (by omega) (by omega)
  have h3 : k*k < (k+1)*(k+1) := by grind
  have h4 : k*k-1+1 = k*k := by omega
  have h5 : (k+1)*(k+1)-1+1 = (k+1)*(k+1) := by omega
  have h6 : (k*k-1)*((k+1)*(k+1)) + (k+1)*(k+1) = (k*k)*((k+1)*(k+1)) := by
    rw [← Nat.add_one_mul, h4]
  have h7 : ((k+1)*(k+1)-1)*(k*k) + k*k = ((k+1)*(k+1))*(k*k) := by
    rw [← Nat.add_one_mul, h5]
  rw [Nat.mul_comm ((k+1)*(k+1)) (k*k)] at h7
  omega

-- R >=8/9 when k>=2, after clearing denominators.
theorem rightBaseLower (k : Nat) (hk : 2 <= k) :
    8*((k+1)*(k+1)) <= 9*((k+1)*(k+1)-1) := by
  have h := Nat.mul_le_mul (show 3 <= k+1 by omega) (show 3 <= k+1 by omega)
  omega

#print axioms afterLastTie
#print axioms rightBaseMargin
#print axioms rightTailStrict
#print axioms leftRightBase
#print axioms rightBaseLower
end FixedCoreTies85
