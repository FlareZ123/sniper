import Std
import Lean

/-! Core scalar identities in the all-diagonal stopping proof.
The manuscript proves the lattice-path representation and beta integral. -/
set_option warningAsError true
namespace ShiftedFull70

def geom (x : Rat) : Nat → Rat
  | 0 => 0
  | m+1 => x^m + (1-x)*geom x m

theorem geom_telescopes (x : Rat) (m : Nat) :
    (2*x-1)*geom x m = x^m - (1-x)^m := by
  induction m with
  | zero => simp [geom]; grind
  | succ m ih =>
    simp only [geom, Rat.pow_succ]
    grind

theorem geom_nonneg (x : Rat) (m : Nat) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : 0 ≤ geom x m := by
  induction m with
  | zero => simp [geom]
  | succ m ih =>
    simp only [geom]
    have hp : 0 ≤ x^m := Rat.pow_nonneg hx0
    have hq : 0 ≤ (1-x)*geom x m := Rat.mul_nonneg (by grind) ih
    grind

theorem pointwise_left (x P : Rat) (m : Nat) (hx : 2*x ≤ 1) (hP : 0 ≤ P) :
    x^m ≤ x^m-(2*x-1)*P := by
  have h := Rat.mul_le_mul_of_nonneg_right (show 2*x-1 ≤ 0 by grind) hP
  grind

theorem pointwise_right (x P : Rat) (m : Nat) (hx : 1 ≤ 2*x) (hP : P ≤ geom x m) :
    (1-x)^m ≤ x^m-(2*x-1)*P := by
  have h := Rat.mul_le_mul_of_nonneg_left hP (show 0 ≤ 2*x-1 by grind)
  have he := geom_telescopes x m
  grind

theorem pow_pos (x : Rat) (m : Nat) (hx : 0 < x) : 0 < x^m := by
  induction m with
  | zero => simp; decide
  | succ m ih =>
    rw [Rat.pow_succ]
    exact Rat.mul_pos ih hx

theorem positive_integrand (x P : Rat) (m : Nat)
    (hx0 : 0 < x) (hx1 : x < 1) (hP0 : 0 ≤ P) (hP : P ≤ geom x m) :
    0 < x^m-(2*x-1)*P := by
  by_cases hx : 2*x ≤ 1
  · have h := pointwise_left x P m hx hP0
    have hp := pow_pos x m hx0
    grind
  · have h := pointwise_right x P m (by grind) hP
    have hp := pow_pos (1-x) m (by grind)
    grind

#print axioms geom_telescopes
#print axioms geom_nonneg
#print axioms pointwise_left
#print axioms pointwise_right
#print axioms pow_pos
#print axioms positive_integrand
end ShiftedFull70
