import Init
import Std.Tactic

namespace PrimarySpikeTail83

theorem first_ballot_margin (g : Nat) (hg : 25 <= g) :
    24*g < (2*g-3)*(g-3) := by
  have h : 22*(2*g-3) <= (g-3)*(2*g-3) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.mul_comm (g-3) (2*g-3)] at h
  omega

-- (3/4) choose(g,3) > 56g follows by canceling g>0.
theorem small_index_margin (g : Nat) (hg : 25 <= g) :
    448 < (g-1)*(g-2) := by
  have h : 24*23 <= (g-1)*(g-2) := Nat.mul_le_mul (by omega) (by omega)
  omega

theorem ballot_ratio_small (g j : Nat) (hg : 25 <= g) (hj : j <= 3) :
    3*(g-1-j) <= 4*(g-1-2*j) := by omega

theorem ballot_ratio_general (g j : Nat) (hj : 2*j+3 <= g) :
    2*(g-1-j) <= g*(g-1-2*j) := by
  have h1 : 2*g <= (g-1-2*j)*g := Nat.mul_le_mul_right g (by omega)
  rw [Nat.mul_comm (g-1-2*j) g] at h1
  omega

theorem large_index_base :
    4*25^3*720 < 25*24*23*22*21*20 := by decide

#print axioms first_ballot_margin
#print axioms small_index_margin
#print axioms ballot_ratio_small
#print axioms ballot_ratio_general
#print axioms large_index_base
end PrimarySpikeTail83
