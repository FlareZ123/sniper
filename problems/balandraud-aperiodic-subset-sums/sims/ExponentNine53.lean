import Std

namespace ExponentNine53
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

theorem quotient_nine (m a : Nat) (h : 3*(a+1)≥m+1) : need m≤9*need a := by
  apply need_mul_of_square_le _ _ 9 (by decide)
  have h' := Nat.mul_le_mul h h
  simpa only [Nat.pow_two,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h'

theorem cutoff_step (m : Nat) (hm : 240≤m) : 2209*need (m+3) ≤ 2500*need m := by
  have h : 2209*((m+4)^2+4)≤2500*(m+1)^2 := by
    obtain ⟨t,rfl⟩ : ∃ t,m=t+240 := ⟨m-240,by omega⟩
    simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  unfold need
  rw [show m+3+1=m+4 by omega]
  omega

theorem cutoff (m : Nat) (hm : 240≤m) : need m*47^(2*m/3)≤50^(2*m/3) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<243
    · have h : m=240 ∨ m=241 ∨ m=242 := by omega
      rcases h with rfl | rfl | rfl <;> decide
    · have hm0 : 240≤m-3 := by omega
      have hp := ih (m-3) (by omega) hm0
      have hs := cutoff_step (m-3) hm0
      have hm' : m-3+3=m := by omega
      have he : 2*m/3=2*(m-3)/3+2 := by omega
      rw [he,Nat.pow_add 47 _ 2,Nat.pow_add 50 _ 2]
      rw [hm'] at hs
      change need m*(47^(2*(m-3)/3)*2209) ≤ 50^(2*(m-3)/3)*2500
      calc
        need m*(47^(2*(m-3)/3)*2209) = (2209*need m)*47^(2*(m-3)/3) := by ac_rfl
        _ ≤ (2500*need (m-3))*47^(2*(m-3)/3) := Nat.mul_le_mul_right _ hs
        _ = 2500*(need (m-3)*47^(2*(m-3)/3)) := Nat.mul_assoc _ _ _
        _ ≤ 2500*50^(2*(m-3)/3) := Nat.mul_le_mul_left _ hp
        _ = 50^(2*(m-3)/3)*2500 := Nat.mul_comm _ _

theorem rational_cos_signs :
    8*47^3>6*47*50^2+50^3 ∧
    8*77^3+100^3>6*77*100^2 ∧
    8*7^3+40^3<6*7*40^2 ∧
    2*707107^2>1000000^2 ∧ 2*47^2>50^2 := by decide

theorem exponent_comparison (m : Nat) : 2*m/3≤2*(m/3+1) := by omega

#print axioms need_mul_of_square_le
#print axioms quotient_three
#print axioms quotient_nine
#print axioms cutoff_step
#print axioms cutoff
#print axioms rational_cos_signs
#print axioms exponent_comparison
end ExponentNine53
