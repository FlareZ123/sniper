import Std

namespace BoundaryUnit69

-- n = 0 represents a height-one tree. A,B are the fixed equal/different
-- terminal-colour counts after the change of variable x = q-1.
def counts (d : Nat) (x : Int) : Nat → Int × Int
  | 0 => (0, 1)
  | n+1 => let (a,b) := counts d x n
           ((x*b)^d, (a+(x-1)*b)^d)

theorem sign_pow (b : Int) (hb : b = 1 ∨ b = -1) (d : Nat) :
    b^d = 1 ∨ b^d = -1 := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Int.pow_succ]
    rcases hb with rfl | rfl <;> rcases ih with h | h <;> simp [h]

theorem counts_zero (d : Nat) (hd : 0 < d) (n : Nat) :
    (counts d 0 n).1 = 0 ∧
    ((counts d 0 n).2 = 1 ∨ (counts d 0 n).2 = -1) := by
  induction n with
  | zero => simp [counts]
  | succ n ih =>
    simp only [counts, Int.zero_mul, Int.zero_sub]
    constructor
    · exact Int.zero_pow (Nat.ne_of_gt hd)
    · apply sign_pow
      rw [ih.1]
      rcases ih.2 with h | h <;> simp [h]

-- Polynomial quotient by x: written without integer division.
def reduced (d : Nat) (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => x^(d-1) * (counts d x n).2^d + (counts d x (n+1)).2

theorem reduced_identity (d : Nat) (hd : 0 < d) (x : Int) (n : Nat) :
    x * reduced d x n = (counts d x n).1 + x * (counts d x n).2 := by
  cases n with
  | zero => simp [counts, reduced]
  | succ n =>
    simp only [reduced, counts, Int.mul_add, Int.mul_pow]
    have he : x * x^(d-1) = x^d := by
      have hdd : d - 1 + 1 = d := by omega
      calc
        x * x^(d-1) = x^(d-1) * x := Int.mul_comm _ _
        _ = x^(d-1+1) := (Int.pow_succ _ _).symm
        _ = x^d := by rw [hdd]
    rw [← Int.mul_assoc, he]

theorem reduced_zero (d : Nat) (hd : 2 ≤ d) (n : Nat) :
    reduced d 0 n = 1 ∨ reduced d 0 n = -1 := by
  cases n with
  | zero => simp [reduced]
  | succ n =>
    simp only [reduced, Int.zero_pow (show d-1 ≠ 0 by omega), Int.zero_mul, Int.zero_add]
    exact (counts_zero d (by omega) (n+1)).2

-- Exact scalar arithmetic used in the nome estimate.
theorem small_q_sum :
    8 * (8 * (23 + 576)) < 3 * (23 * 575) := by decide

theorem small_q_factor : 16 * 3 = 24 * 2 := by decide

#print axioms sign_pow
#print axioms counts_zero
#print axioms reduced_identity
#print axioms reduced_zero
#print axioms small_q_sum
#print axioms small_q_factor
end BoundaryUnit69
