import Std.Tactic
set_option warningAsError true
set_option maxHeartbeats 0

-- Scalar threshold check; the analytic entropy proof is not formalized.
theorem threshold_square (a b c r : Nat) (hc : b <= c*c)
    (hr : 2*a+c+2 <= r) : r*r > (2*a+1)*r + b := by
  have hcr : c <= r := by omega
  have hpos : 0 < r := by omega
  have hbr : b <= c*r := Nat.le_trans hc (Nat.mul_le_mul_left c hcr)
  have h : (2*a+1)*r + b < (2*a+c+2)*r := by
    calc
      (2*a+1)*r + b <= (2*a+1)*r + c*r := Nat.add_le_add_left hbr _
      _ = (2*a+c+1)*r := by rw [<- Nat.add_mul]; congr 1; omega
      _ < (2*a+c+2)*r := Nat.mul_lt_mul_of_pos_right (by omega) hpos
  exact Nat.lt_of_lt_of_le h (Nat.mul_le_mul_right r hr)

theorem scaled_square (a b c r l : Nat) (hc : b <= c*c)
    (hr : 2*a+c+2 <= r) (hl : 1 <= l) :
    (l*r)*(l*r) > l*r + 2*(l*r)*a*l + b*l*l := by
  have hm := threshold_square a b c r hc hr
  have hp : 0 < l*l := Nat.mul_pos (by omega) (by omega)
  have h := Nat.mul_lt_mul_of_pos_left hm hp
  have h1 : l*r <= l*l*r := by
    have hh := Nat.mul_le_mul_left l hl
    have hh2 := Nat.mul_le_mul_right r hh
    simpa using hh2
  calc
    l*r + 2*(l*r)*a*l + b*l*l <= l*l*r + 2*(l*r)*a*l + b*l*l := by omega
    _ = l*l*((2*a+1)*r+b) := by grind
    _ < l*l*(r*r) := h
    _ = (l*r)*(l*r) := by grind

#print axioms threshold_square
#print axioms scaled_square
