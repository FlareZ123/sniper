import Std

namespace ExponentSix53
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m+1)^2/4+1

theorem need_mul_of_square_le (a b q : Nat)
    (hq : 0 < q) (h : (a+1)^2 ≤ q*(b+1)^2) : need a ≤ q*need b := by
  have hb : (b+1)^2 < 4*need b := by unfold need; omega
  have h' := Nat.mul_lt_mul_of_pos_left hb hq
  have hh : (a+1)^2 < 4*(q*need b) := by
    rw [← Nat.mul_assoc, Nat.mul_comm q 4, Nat.mul_assoc] at h'
    exact Nat.lt_of_le_of_lt h h'
  unfold need at *
  omega

theorem quotient_three (m k : Nat) (hk : 0<k) (h : 3*k≤m) :
    need m ≤ min 3 (k+1)*need (m-k) := by
  have hmk : k≤m := by omega
  by_cases h1 : k=1
  · subst k
    rw [show min 3 (1+1)=2 by decide]
    apply need_mul_of_square_le _ _ 2 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, m=t+3 := ⟨m-3,by omega⟩
    rw [show t+3-1=t+2 by omega]
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  · rw [show min 3 (k+1)=3 by omega]
    apply need_mul_of_square_le _ _ 3 (by decide)
    have h2 : 2*(m+1)≤3*(m-k+1) := by omega
    have h3 := Nat.mul_le_mul h2 h2
    have h4 : 4*(m+1)^2≤9*(m-k+1)^2 := by
      simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h3
    omega

theorem small_qcut (a k : Nat) (hk : 0<k) (hk' : k≤4) (ha : 5*k≤7*a) :
    need (a+k) ≤ (k+1)*need a := by
  have hcases : k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · by_cases hs : a=1
    · subst a; decide
    · apply need_mul_of_square_le _ _ 2 (by decide)
      obtain ⟨t,rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
      simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
      omega
  · apply need_mul_of_square_le _ _ 3 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  · apply need_mul_of_square_le _ _ 4 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+3 := ⟨a-3, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  · apply need_mul_of_square_le _ _ 5 (by decide)
    obtain ⟨t,rfl⟩ : ∃ t, a=t+3 := ⟨a-3, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem quotient_six (m k : Nat) (hk : 0<k) (h : 12*k≤7*m) :
    need m ≤ min 6 (k+1)*need (m-k) := by
  have hmk : k≤m := by omega
  have hm : m-k+k=m := by omega
  have ha : 5*k≤7*(m-k) := by omega
  by_cases hsmall : k≤4
  · rw [show min 6 (k+1)=k+1 by omega]
    have ht := small_qcut (m-k) k hk hsmall ha
    simpa only [hm] using ht
  · rw [show min 6 (k+1)=6 by omega]
    apply need_mul_of_square_le _ _ 6 (by decide)
    have h1 : 5*(m+1)≤12*(m-k+1) := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 : 25*(m+1)^2≤144*(m-k+1)^2 := by
      simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2
    omega

theorem cutoff_step (m : Nat) (hm : 100≤m) : 823543*need (m+12) ≤ 2097152*need m := by
  have h : 823543*((m+13)^2+4)≤2097152*(m+1)^2 := by
    obtain ⟨t,rfl⟩ : ∃ t,m=t+100 := ⟨m-100,by omega⟩
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  unfold need
  rw [show m+12+1=m+13 by omega]
  omega

theorem cutoff (m : Nat) (hm : 100≤m) : need m*7^(7*m/12+1)≤8^(7*m/12+1) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<112
    · have h : m=100 ∨ m=101 ∨ m=102 ∨ m=103 ∨ m=104 ∨ m=105 ∨ m=106 ∨ m=107 ∨ m=108 ∨ m=109 ∨ m=110 ∨ m=111 := by omega
      rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    · have hm0 : 100≤m-12 := by omega
      have hp := ih (m-12) (by omega) hm0
      have hs := cutoff_step (m-12) hm0
      have hm' : m-12+12=m := by omega
      have he : 7*m/12+1=(7*(m-12)/12+1)+7 := by omega
      rw [he,Nat.pow_add 7 _ 7,Nat.pow_add 8 _ 7]
      rw [hm'] at hs
      change need m*(7^(7*(m-12)/12+1)*823543) ≤ 8^(7*(m-12)/12+1)*2097152
      calc
        need m*(7^(7*(m-12)/12+1)*823543) = (823543*need m)*7^(7*(m-12)/12+1) := by ac_rfl
        _ ≤ (2097152*need (m-12))*7^(7*(m-12)/12+1) := Nat.mul_le_mul_right _ hs
        _ = 2097152*(need (m-12)*7^(7*(m-12)/12+1)) := Nat.mul_assoc _ _ _
        _ ≤ 2097152*8^(7*(m-12)/12+1) := Nat.mul_le_mul_left _ hp
        _ = 8^(7*(m-12)/12+1)*2097152 := Nat.mul_comm _ _

theorem exponent_comparison (m : Nat) : 7*m/12+1 ≤ 2*(m/3+1) := by omega

theorem rational_sqrt_bounds : 1351^2 = 3*780^2+1 ∧ 8*1351 < 7*2*780 ∧ 2*49>64 := by decide

#print axioms quotient_three
#print axioms quotient_six
#print axioms cutoff_step
#print axioms cutoff
#print axioms exponent_comparison
#print axioms rational_sqrt_bounds
end ExponentSix53
