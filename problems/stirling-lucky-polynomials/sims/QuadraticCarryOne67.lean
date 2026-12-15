import Std

namespace QuadraticCarryOne67

-- The high-type branch of the partition estimate.
theorem many_type_power (J s m : Nat) (hj : 3 ≤ J) (hs : 2*s ≤ J+1)
    (hm : 256 ≤ m) : 2^(4*J+2*s+3) ≤ m^J := by
  calc
    2^(4*J+2*s+3) ≤ 2^(8*J) := Nat.pow_le_pow_right (by decide) (by omega)
    _ = (2^8)^J := Nat.pow_mul ..
    _ ≤ m^J := Nat.pow_le_pow_left hm _

theorem many_type_cross (J s m : Nat) (hj : 3 ≤ J) (hs : 2*s ≤ J+1)
    (hm : 256 ≤ m) :
    2^(2*(J+s)+1) * 4^(J+1) * m^s ≤ m^(J+s) := by
  have he : 2*(J+s)+1+2*(J+1)=4*J+2*s+3 := by omega
  calc
    2^(2*(J+s)+1) * 4^(J+1) * m^s = 2^(4*J+2*s+3)*m^s := by
      change 2^(2*(J+s)+1) * (2^2)^(J+1) * m^s = _
      rw [← Nat.pow_mul, ← Nat.pow_add, he]
    _ ≤ m^J*m^s := Nat.mul_le_mul_right _ (many_type_power J s m hj hs hm)
    _ = m^(J+s) := (Nat.pow_add ..).symm

theorem three_four (K : Nat) (hk : 4 ≤ K) : 2*3^K ≤ 4^K := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hk
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_right 3 (ih (by omega))) (Nat.mul_le_mul_left _ (by decide))

-- Cross-multiplied B >= 2 for the few-type/few-zero branch.
theorem few_type_power (K s m : Nat) (hk : 4 ≤ K) (hs : 2*s ≤ K)
    (hm : (4*K)^2 ≤ m) : 2*(3*K)^K ≤ m^(K-s) := by
  calc
    2*(3*K)^K = (2*3^K)*K^K := by rw [Nat.mul_pow, ← Nat.mul_assoc]
    _ ≤ 4^K*K^K := Nat.mul_le_mul_right _ (three_four K hk)
    _ = (4*K)^K := (Nat.mul_pow ..).symm
    _ ≤ (4*K)^(2*(K-s)) := Nat.pow_le_pow_right (by omega) (by omega)
    _ = ((4*K)^2)^(K-s) := Nat.pow_mul ..
    _ ≤ m^(K-s) := Nat.pow_le_pow_left hm _

theorem sixteen_square (s : Nat) (hs : 2 ≤ s) : 4*s^2 ≤ 16^(s-1) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hs
  induction d with
  | zero => decide
  | succ d ih =>
    have he : 2+(d+1)-1=(2+d-1)+1 := by omega
    have hb : 2+(d+1) ≤ 2*(2+d) := by omega
    rw [he, Nat.pow_succ]
    calc
      4*(2+(d+1))^2 ≤ 4*(2*(2+d))^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hb _)
      _ = (4*(2+d)^2)*4 := by rw [Nat.mul_pow]; change 4*(4*(2+d)^2) = 4*(2+d)^2*4; ac_rfl
      _ ≤ 16^(2+d-1)*4 := Nat.mul_le_mul_right _ (ih (by omega))
      _ ≤ 16^(2+d-1)*16 := Nat.mul_le_mul_left _ (by decide)

-- The one-type exceptional endpoint z=K=2s.
theorem one_type_power (s m : Nat) (hs : 2 ≤ s) (hm : (8*s)^2 ≤ m+1) :
    (2*s)^(2*s) ≤ (m+1)^(s-1) := by
  have h1 : 2*s = 2*(s-1)+2 := by omega
  have h2 : (2*s)^2 ≤ 16^(s-1) := by
    rw [Nat.mul_pow]
    exact sixteen_square s hs
  calc
    (2*s)^(2*s) = (2*s)^(2*(s-1))*(2*s)^2 := by rw [h1, Nat.pow_add]
    _ ≤ (2*s)^(2*(s-1))*16^(s-1) := Nat.mul_le_mul_left _ h2
    _ = (8*s)^(2*(s-1)) := by
      rw [show 16=(4:Nat)^2 by decide, ← Nat.pow_mul, ← Nat.mul_pow]
      have he : 2*s*4=8*s := by omega
      rw [he]
    _ = ((8*s)^2)^(s-1) := Nat.pow_mul ..
    _ ≤ (m+1)^(s-1) := Nat.pow_le_pow_left hm _

#print axioms many_type_power
#print axioms many_type_cross
#print axioms three_four
#print axioms few_type_power
#print axioms sixteen_square
#print axioms one_type_power

end QuadraticCarryOne67
