import Std
namespace ExponentEight53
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

theorem quotient_two (m k : Nat) (h : 4*k≤m) : need m≤2*need (m-k) := by
  apply need_mul_of_square_le _ _ 2 (by decide)
  have h1 : 3*(m+1)≤4*(m-k+1) := by omega
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : 9*(m+1)^2≤16*(m-k+1)^2 := by
    simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2
  omega

theorem quotient_four (m k : Nat) (h : 2*k≤m) : need m≤4*need (m-k) := by
  apply need_mul_of_square_le _ _ 4 (by decide)
  have h1 : m+1≤2*(m-k+1) := by omega
  have h2 := Nat.mul_le_mul h1 h1
  simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2

theorem quotient_eight (m k : Nat) (h : 8*k≤5*m) : need m≤8*need (m-k) := by
  apply need_mul_of_square_le _ _ 8 (by decide)
  have h1 : 3*(m+1)≤8*(m-k+1) := by omega
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : 9*(m+1)^2≤64*(m-k+1)^2 := by
    simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h2
  omega

theorem cutoff_step (m : Nat) (hm : 200≤m) : 231^5*need (m+8)≤250^5*need m := by
  have h : 231^5*((m+9)^2+4)≤250^5*(m+1)^2 := by
    obtain ⟨t,rfl⟩ : ∃ t,m=t+200 := ⟨m-200,by omega⟩
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  unfold need
  rw [show m+8+1=m+9 by omega]
  omega

theorem cutoff (m : Nat) (hm : 200≤m) : need m*231^(5*m/8)≤250^(5*m/8) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<208
    · have h : m=200 ∨ m=201 ∨ m=202 ∨ m=203 ∨ m=204 ∨ m=205 ∨ m=206 ∨ m=207 := by omega
      rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    · have hm0 : 200≤m-8 := by omega
      have hp := ih (m-8) (by omega) hm0
      have hs := cutoff_step (m-8) hm0
      have hm' : m-8+8=m := by omega
      have he : 5*m/8=5*(m-8)/8+5 := by omega
      rw [he,Nat.pow_add 231 _ 5,Nat.pow_add 250 _ 5]
      rw [hm'] at hs
      calc
        need m*(231^(5*(m-8)/8)*231^5) = (231^5*need m)*231^(5*(m-8)/8) := by ac_rfl
        _ ≤ (250^5*need (m-8))*231^(5*(m-8)/8) := Nat.mul_le_mul_right _ hs
        _ = 250^5*(need (m-8)*231^(5*(m-8)/8)) := Nat.mul_assoc _ _ _
        _ ≤ 250^5*250^(5*(m-8)/8) := Nat.mul_le_mul_left _ hp
        _ = 250^(5*(m-8)/8)*250^5 := Nat.mul_comm _ _

theorem rational_cos_signs :
  4*231^2>2*250^2 ∧ (4*231^2-2*250^2)^2>2*250^4 ∧
  4*383^2<2*1000^2 ∧ (2*1000^2-4*383^2)^2<2*1000^4 ∧
  2*707107^2>1000000^2 ∧ 2*231^4>250^4 := by decide

#print axioms need_mul_of_square_le
#print axioms quotient_two
#print axioms quotient_four
#print axioms quotient_eight
#print axioms cutoff_step
#print axioms cutoff
#print axioms rational_cos_signs
end ExponentEight53
