import Std

namespace OneRelationEntropy50

theorem central_polynomial (k : Nat) :
    4*(2*k+1)^2*(3*k+4) + 4*k = 16*(k+1)^2*(3*k+1) := by
  grind

theorem central_step (k c d : Nat)
    (hr : (k+1)*d = 2*(2*k+1)*c)
    (h : (3*k+1)*c^2 ≤ 16^k) :
    (3*(k+1)+1)*d^2 ≤ 16^(k+1) := by
  have hp := central_polynomial k
  have hp' : 4*(2*k+1)^2*(3*k+4) ≤ 16*(k+1)^2*(3*k+1) := by omega
  have he : (k+1)^2*(3*(k+1)+1)*d^2 = (4*(2*k+1)^2*(3*k+4))*c^2 := by
    grind
  have hh : (4*(2*k+1)^2*(3*k+4))*c^2 ≤ (16*(k+1)^2*(3*k+1))*c^2 :=
    Nat.mul_le_mul_right _ hp'
  have he2 : (16*(k+1)^2*(3*k+1))*c^2 = (16*(k+1)^2)*((3*k+1)*c^2) := by grind
  have hb : (16*(k+1)^2)*((3*k+1)*c^2) ≤ (16*(k+1)^2)*16^k :=
    Nat.mul_le_mul_left _ h
  have he3 : (16*(k+1)^2)*16^k = (k+1)^2*16^(k+1) := by
    rw [Nat.pow_succ]
    grind
  have hl : (k+1)^2*((3*(k+1)+1)*d^2) ≤ (k+1)^2*16^(k+1) := by
    rw [← he3, ← Nat.mul_assoc, he]
    rw [he2] at hh
    exact Nat.le_trans hh hb
  exact Nat.le_of_mul_le_mul_left hl (Nat.pow_pos (by omega))

theorem central_sequence (C : Nat → Nat) (h0 : C 0 = 1)
    (hrec : ∀ k, (k+1)*C (k+1) = 2*(2*k+1)*C k) :
    ∀ k, (3*k+1)*(C k)^2 ≤ 16^k := by
  intro k
  induction k with
  | zero => simp [h0]
  | succ k ih => exact central_step k (C k) (C (k+1)) (hrec k) ih

theorem interpolation_discriminant (t : Int) :
    8*(2*t^2-7*t+7) = (4*t-7)^2+7 := by grind

theorem two_coordinate_cover (M N v : Int) (hv : 2 ≤ v) :
    2*(N+v*M-v) ≤ 3*N-1 ∨
    2*(N+v*M-v) ≤ 2*((3*M-1)*v) := by
  by_cases h : N ≤ 2*v*M
  · right
    have he : 2*((3*M-1)*v) = 6*(v*M)-2*v := by grind
    rw [he]
    have he2 : 2*v*M = 2*(v*M) := by grind
    rw [he2] at h
    omega
  · left
    have he : 2*v*M = 2*(v*M) := by grind
    rw [he] at h
    omega

#print axioms central_polynomial
#print axioms central_step
#print axioms central_sequence
#print axioms interpolation_discriminant
#print axioms two_coordinate_cover

end OneRelationEntropy50
