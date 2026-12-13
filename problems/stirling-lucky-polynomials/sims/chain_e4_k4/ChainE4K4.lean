import Lean
import Lean.Elab.Tactic.Omega

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ChainE4K4

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

theorem factorial_succ (n : Nat) : factorial (n + 1) = (n + 1) * factorial n := rfl

theorem factorial_two_step (n : Nat) :
    factorial (n + 2) = (n + 2) * (n + 1) * factorial n := by
  have h : n + 2 = (n + 1) + 1 := by omega
  rw [h, factorial_succ, factorial_succ]
  simp [Nat.mul_assoc]

theorem ratio_lower (t : Nat) (ht : 15 ≤ t) :
    156 ≤ (t - 2) * (t - 3) := by
  have h1 : 13 ≤ t - 2 := by omega
  have h2 : 12 ≤ t - 3 := by omega
  have h3 : 13 * 12 ≤ (t - 2) * 12 := Nat.mul_le_mul_right 12 h1
  have h4 : (t - 2) * 12 ≤ (t - 2) * (t - 3) := Nat.mul_le_mul_left (t - 2) h2
  calc
    156 = 13 * 12 := by decide
    _ ≤ (t - 2) * 12 := h3
    _ ≤ (t - 2) * (t - 3) := h4

theorem factorial_sub_two (t : Nat) (ht : 4 ≤ t) :
    factorial (t - 2) = (t - 2) * (t - 3) * factorial (t - 4) := by
  have h1 : (t - 4) + 2 = t - 2 := by omega
  have h2 : (t - 4) + 1 = t - 3 := by omega
  rw [← h1, factorial_two_step, h1, h2]

theorem fiber_bound (t layoutCount : Nat) (ht : 15 ≤ t)
    (hlayout : layoutCount ≤ 156) :
    layoutCount * factorial (t - 4) ≤ factorial (t - 2) := by
  have hr := ratio_lower t ht
  have h1 := Nat.mul_le_mul_right (factorial (t - 4)) hlayout
  have h2 := Nat.mul_le_mul_right (factorial (t - 4)) hr
  calc
    layoutCount * factorial (t - 4) ≤ 156 * factorial (t - 4) := h1
    _ ≤ ((t - 2) * (t - 3)) * factorial (t - 4) := h2
    _ = factorial (t - 2) := (factorial_sub_two t (by omega)).symm

end ChainE4K4
