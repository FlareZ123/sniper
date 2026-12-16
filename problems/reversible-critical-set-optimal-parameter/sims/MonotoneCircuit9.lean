import Std
namespace MonotoneCircuit9
theorem amplification (d w a j o t : Nat) (hw : w = d+1) (ho : o ≤ d) :
    a+w*t ≤ a+w*j+o ↔ t ≤ j := by
  constructor
  · intro h
    by_cases hj : t ≤ j
    · exact hj
    · have hlt : j+1 ≤ t := by omega
      have hm := Nat.mul_le_mul_left w hlt
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega
  · intro hj
    have hm := Nat.mul_le_mul_left w hj
    omega
theorem gate_duality (m t d : Nat) (ht : t ≤ m) :
    let w := d+1
    let a := w*(m-t)+d+1
    a+w*t = w*m+d+1 := by
  dsimp
  have h : m-t+t = m := by omega
  calc
    (d+1)*(m-t)+d+1+(d+1)*t = (d+1)*(m-t)+(d+1)*t+d+1 := by omega
    _ = (d+1)*(m-t+t)+d+1 := by rw [Nat.mul_add]
    _ = (d+1)*m+d+1 := by rw [h]
theorem input_module (d o : Nat) (ho : o ≤ d) (x : Bool) :
    d+1+(d+1) ≤ d+1+(if x then d+1 else 0)+o ↔ x = true := by
  cases x <;> simp <;> omega
theorem cost_floor (b l t c opt : Nat) (hl : c < l) (hlo : b+l*t ≤ opt)
    (hhi : opt ≤ b+l*t+c) : (opt-b)/l = t := by
  have hpos : 0 < l := by omega
  apply Nat.le_antisymm
  · have h : opt-b < l*(t+1) := by
      rw [Nat.mul_add, Nat.mul_one]
      omega
    have hd := (Nat.div_lt_iff_lt_mul hpos).2 (by simpa [Nat.mul_comm] using h)
    omega
  · apply (Nat.le_div_iff_mul_le hpos).2
    rw [Nat.mul_comm]
    omega
end MonotoneCircuit9
