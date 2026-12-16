import Std

namespace GapOrder58

def sample (m : Nat) (j k : Int) : Int := k^m * (2*k-(2*j-1))^2

theorem left_sample (m : Nat) (j : Int) : sample m j (j-1) = (j-1)^m := by
  have h : 2*(j-1)-(2*j-1) = -1 := by omega
  simp [sample, h]

theorem middle_sample (m : Nat) (j : Int) : sample m j j = j^m := by
  have h : 2*j-(2*j-1) = 1 := by omega
  simp [sample, h]

theorem right_sample (m : Nat) (j : Int) : sample m j (j+1) = (j+1)^m * 9 := by
  have h : 2*(j+1)-(2*j-1) = 3 := by omega
  rw [sample, h]
  have h3 : (3 : Int)^2 = 9 := by decide
  rw [h3]

theorem minor_identity (m : Nat) (j : Int) :
    sample m j j ^ 2 - sample m j (j-1) * sample m j (j+1) =
      (j*j)^m - 9*(j*j-1)^m := by
  rw [left_sample, middle_sample, right_sample]
  have hsq : (j^m)^2 = (j*j)^m := by
    rw [Int.mul_pow]
    simp [Int.pow_succ]
  have hprod : (j-1)*(j+1) = j*j-1 := by
    rw [Int.sub_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    omega
  rw [hsq, ← Int.mul_assoc, ← Int.mul_pow, hprod, Int.mul_comm ((j*j-1)^m) 9]

theorem necessary (m : Nat) (j : Int)
    (h : 0 ≤ sample m j j ^ 2 - sample m j (j-1) * sample m j (j+1)) :
    9*(j*j-1)^m ≤ (j*j)^m := by
  rw [minor_identity] at h
  omega

-- A geometric majorant used in the proof of uniform saddle dominance.
theorem square_majorant (k : Nat) : (k+1)^2 ≤ 4^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h : k+2 ≤ 2*(k+1) := by omega
    have hsq := Nat.mul_le_mul h h
    have h4 : (2*(k+1))*(2*(k+1)) = 4*((k+1)*(k+1)) := by
      simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    calc
      (k+1+1)^2 = (k+2)*(k+2) := by simp [Nat.pow_succ]
      _ ≤ (2*(k+1))*(2*(k+1)) := hsq
      _ = 4*((k+1)*(k+1)) := h4
      _ ≤ 4*4^k := Nat.mul_le_mul_left 4 (by simpa [Nat.pow_succ] using ih)
      _ = 4^(k+1) := by rw [Nat.pow_succ, Nat.mul_comm]

-- 26/36 + 1/16 = 113/144 < 1 (cleared denominators).
theorem error_budget : (104 : Nat) + 9 < 144 := by decide

#print axioms minor_identity
#print axioms necessary
#print axioms square_majorant
#print axioms error_budget

end GapOrder58
