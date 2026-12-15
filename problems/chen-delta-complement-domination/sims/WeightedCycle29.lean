import Std
namespace WeightedCycle
theorem window_bound {r t s : Nat} (hr : 0 < r)
    (h : t * (r + s) <= (r + t) * s) : t <= s := by
  rw [Nat.mul_add, Nat.add_mul, Nat.mul_comm t r] at h
  have h' : r * t <= r * s := Nat.le_of_add_le_add_right h
  exact Nat.le_of_mul_le_mul_left h' hr

theorem log_envelope_arithmetic :
    let d : Nat := 3803^2-601^2
    let b : Nat := 3*3803*d
    let a : Nat := 2*601*(3*d+601^2)
    2*(399*b+2202*a) < 2202*b := by decide

theorem integer_threshold {r t : Nat}
    (h : 2601*t + 1601 <= 1000*r) :
    2000*t+1000+601*(t+1) <= 1000*r := by
  rw [Nat.mul_add, Nat.mul_one, ← Nat.add_assoc, Nat.add_right_comm (2000*t) 1000 (601*t),
      Nat.add_assoc, ← Nat.add_mul]
  exact h
#print axioms window_bound
#print axioms log_envelope_arithmetic
#print axioms integer_threshold
end WeightedCycle
