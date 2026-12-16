import Std

/- Arithmetic for the elementary-source order envelope. Group-theoretic
   recurrence hypotheses are proved in the accompanying manuscript. -/
namespace ElementaryOrderEnvelope144

def oddCoarse (n : Nat) : Nat := (n - 1)^2 / 4
def binaryEnvelope (n : Nat) : Nat := (n - 2)^2 / 4

theorem square_even (m : Nat) : (2*m)^2 = m^2*4 := by
  simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem square_odd (m : Nat) : (2*m+1)^2 = m*(m+1)*4+1 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add, Nat.add_mul,
    Nat.mul_one]
  rw [Nat.mul_mul_mul_comm 2 m 2 m]
  omega

theorem oddCoarse_odd (m : Nat) : oddCoarse (2*m+1) = m^2 := by
  unfold oddCoarse
  have h : 2*m+1-1=2*m := by omega
  rw [h, square_even]
  omega

theorem oddCoarse_even (m : Nat) : oddCoarse (2*m+2) = m*(m+1) := by
  unfold oddCoarse
  have h : 2*m+2-1=2*m+1 := by omega
  rw [h, square_odd]
  omega

theorem binary_odd (m : Nat) : binaryEnvelope (2*m+3) = m*(m+1) := by
  unfold binaryEnvelope
  have h : 2*m+3-2=2*m+1 := by omega
  rw [h, square_odd]
  omega

theorem binary_even (m : Nat) : binaryEnvelope (2*m+2) = m^2 := by
  unfold binaryEnvelope
  have h : 2*m+2-2=2*m := by omega
  rw [h, square_even]
  omega

theorem weighted_bound (p b a : Nat) (hp : 3 <= p) (hb : 0 < b)
    (ha : a <= b) : b*p^2 + (p^2-1)*a < p^3*b := by
  have h1 := Nat.mul_le_mul_left (p^2-1) ha
  have h2 := Nat.mul_le_mul_right b (Nat.sub_le (p^2) 1)
  have h3 : b*p^2+(p^2-1)*a <= 2*(p^2*b) := by
    rw [Nat.mul_comm b (p^2)]
    omega
  have h4 : 2 < p := by omega
  have h5 : 0 < p^2*b := Nat.mul_pos (Nat.pow_pos (by omega)) hb
  have h6 := Nat.mul_lt_mul_of_pos_right h4 h5
  calc
    b*p^2+(p^2-1)*a <= 2*(p^2*b) := h3
    _ < p*(p^2*b) := h6
    _ = p^3*b := by simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]

theorem even_witness_coefficient (p A : Int) : A+(p-1)*A = p*A := by
  rw [Int.sub_mul, Int.one_mul]
  omega

#print axioms square_even
#print axioms square_odd
#print axioms oddCoarse_odd
#print axioms oddCoarse_even
#print axioms binary_odd
#print axioms binary_even
#print axioms weighted_bound
#print axioms even_witness_coefficient
end ElementaryOrderEnvelope144
