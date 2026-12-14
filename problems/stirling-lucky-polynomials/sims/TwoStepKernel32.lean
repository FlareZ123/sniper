import Std

namespace TwoStepKernel32

/-- The nontrivial two-step endpoint kernel has discriminant at least 17
    whenever the parent has h>=2 A-gaps and c>=1 copies of its maximum. -/
theorem discriminant_ge_17 (h c : Nat) (hh : 2 <= h) (hc : 1 <= c) :
    17 + 4*c*(c+1) <= (h*(c+1)+c)*(h*(c+1)+c) := by
  have hmul : 2*(c+1) <= h*(c+1) := Nat.mul_le_mul_right (c+1) hh
  have hb : 3*c+2 <= h*(c+1)+c := by omega
  have hb2 := Nat.mul_le_mul hb hb
  have hcc : c <= c*c := by
    have := Nat.mul_le_mul_left c hc
    simpa using this
  have h5 : 5*c <= 5*(c*c) := Nat.mul_le_mul_left 5 hcc
  have h8 : 8 <= 8*c := Nat.mul_le_mul_left 8 hc
  have hbase : 17 + 4*c*(c+1) <= (3*c+2)*(3*c+2) := by
    simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    omega
  omega

/-- The exceptional Rayleigh difference is strictly positive in every
    nonempty parent state. -/
theorem rayleigh_special_strict (h c : Nat) (hh : 2 <= h) (hc : 1 <= c) :
    c*(c+1) < h*(c+1)*c := by
  have hlt : 1 < h := by omega
  have hcpos : 0 < c*(c+1) := Nat.mul_pos (by omega) (by omega)
  have hm := Nat.mul_lt_mul_of_pos_right hlt hcpos
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm

/-- Rayleigh's two-variable stability inequality for the exceptional
    two-step endpoint kernel. -/
theorem rayleigh_special_nonneg (h c : Nat) (hh : 1 <= h) :
    c*(c+1) <= h*(c+1)*c := by
  have hm := Nat.mul_le_mul_right (c*(c+1)) hh
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hm

#print axioms discriminant_ge_17
#print axioms rayleigh_special_nonneg
#print axioms rayleigh_special_strict

end TwoStepKernel32
