import Std

namespace SubcriticalSurplus

-- The three-step grouping is a consequence of adjacent dyadic doubling.
theorem triple_bound (a b c A : Nat) (hab : a <= 2*b) (hbc : b <= 2*c)
    (h : a+2*b+2*c <= A) : 10*(a+b+c) <= 7*A := by omega

-- Integer numerator of P(m) = 2 + 7*(m+2)*(m+3)*(m+4)/180.
def Q (m : Nat) : Nat := 360 + 7*(m+2)*(m+3)*(m+4)

theorem growth (m : Nat) (hm : 21 <= m) : 7*Q (m+1) <= 8*Q m := by
  have h1 : 7*(m+5) <= 8*(m+2) := by omega
  have h2 := Nat.mul_le_mul_right ((m+3)*(m+4)) h1
  simp only [Q]
  have heq : m+1+2 = m+3 := by omega
  have heq2 : m+1+3 = m+4 := by omega
  have heq3 : m+1+4 = m+5 := by omega
  rw [heq, heq2, heq3]
  have hh2 := Nat.mul_le_mul_left 7 h2
  have hh : 7*(7*(m+3)*(m+4)*(m+5)) <= 8*(7*(m+2)*(m+3)*(m+4)) := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh2
  calc
    7*(360+7*(m+3)*(m+4)*(m+5)) = 7*360+7*(7*(m+3)*(m+4)*(m+5)) := Nat.mul_add ..
    _ <= 8*360+8*(7*(m+2)*(m+3)*(m+4)) := Nat.add_le_add (by decide) hh
    _ = 8*(360+7*(m+2)*(m+3)*(m+4)) := (Nat.mul_add ..).symm

theorem square_growth (m : Nat) (hm : 21 <= m) : Q (m+1)*Q (m+1) <= 2*(Q m*Q m) := by
  have h := growth m hm
  have h2 := Nat.mul_le_mul h h
  have heq : (7*Q (m+1))*(7*Q (m+1)) = 49*(Q (m+1)*Q (m+1)) := by
    simp only [Nat.mul_left_comm, Nat.mul_comm]
    omega
  have heq2 : (8*Q m)*(8*Q m) = 64*(Q m*Q m) := by
    simp only [Nat.mul_left_comm, Nat.mul_comm]
    omega
  rw [heq,heq2] at h2
  omega

theorem cutoff_aux (k : Nat) : 4*(Q (21+k)*Q (21+k)) < 180*180*5*2^(18+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h := square_growth (21+k) (by omega)
    rw [show 21+(k+1)=21+k+1 by omega, show 18+(k+1)=18+k+1 by omega, Nat.pow_succ]
    rw [← Nat.mul_assoc (180*180*5) (2^(18+k)) 2]
    rw [Nat.mul_comm (180*180*5*2^(18+k)) 2]
    omega

theorem cutoff (m : Nat) (hm : 21 <= m) : 4*(Q m*Q m) < 180*180*5*2^(m-3) := by
  let k := m-21
  have h : m=21+k := by omega
  have h' : m-3=18+k := by omega
  have hcut := cutoff_aux k
  rwa [← h, ← h'] at hcut

#print axioms triple_bound
#print axioms growth
#print axioms square_growth
#print axioms cutoff
end SubcriticalSurplus
