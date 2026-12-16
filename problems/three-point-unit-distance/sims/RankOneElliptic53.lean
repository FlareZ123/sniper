import Lean

/-! Elementary accounting for the ordered-direction recursive partition.
The elliptic arithmetic and graph construction are justified in prose. -/
namespace RankOneElliptic53

-- A vertex outside a largest part belongs to a part of size at most half.
theorem nonLargestHalves (a b n : Nat) (hab : a ≤ b) (hs : a+b ≤ n) :
    2*a ≤ n := by omega

-- If each of k charged descents halves the remaining size, a nonempty
-- final part forces 2^k ≤ n. Intermediate uncharged descents can only shrink.
inductive ChargePath : Nat → Nat → Prop where
  | stop (n : Nat) (hn : 0 < n) : ChargePath n 0
  | step {n m k : Nat} (h : 2*m ≤ n) (p : ChargePath m k) : ChargePath n (k+1)

theorem chargeBound {n k : Nat} (p : ChargePath n k) : 2^k ≤ n := by
  induction p with
  | stop n hn => simp; omega
  | @step n m k h _ ih =>
    rw [Nat.pow_succ]
    have h2 : (2^k)*2 ≤ m*2 := Nat.mul_le_mul_right 2 ih
    omega

-- Rank-one involution changes the free coordinate sign.
theorem reflectedIndex (m b : Int) : 2*(b-m)-b = -(2*m-b) := by omega

theorem equalIndex (m1 m2 b : Int) (h : 2*m1-b = 2*m2-b) : m1=m2 := by omega

end RankOneElliptic53
#print axioms RankOneElliptic53.nonLargestHalves
#print axioms RankOneElliptic53.chargeBound
#print axioms RankOneElliptic53.reflectedIndex
#print axioms RankOneElliptic53.equalIndex
