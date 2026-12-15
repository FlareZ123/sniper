import Lean

/-!
Exact arithmetic for the ten-pair refinement of the global marked-block bound.
The graph-theoretic inputs and their scope are stated in the companion research note.
This module checks only the integer substitutions and the resulting rank implication.
-/
namespace C6Saturation.UnanchoredBound102

def F : Nat := 3405892
def M : Nat := 3889

def L0 (t : Nat) : Nat := 73 + t
def E0 (t : Nat) : Nat := 75 + t
def L10 (t : Nat) : Nat := 12 + t
def E10 (t : Nat) : Nat := 14 + t

def k (L : Nat) : Nat := 2 * F + 2 * L + 5 * M
def h (J L : Nat) : Nat := (6 * (J - 1 + F + 5 * k L) + 2 * L + 9) / 7
def b (J L : Nat) : Nat := 31 * h J L + 31 * k L + 6 * F + 6 * J + 1
def C (J L E : Nat) : Nat := max F (9 * b J L + 2 * J + 3 * E - 6)

def B0 (K : Nat) : Nat := 2 + (K + 72) * (C (K + 48) (L0 (K + 71)) (E0 (K + 71)) - 1)
def B10 (K : Nat) : Nat := 2 + (K + 72) * (C (K + 48) (L10 (K + 71)) (E10 (K + 71)) - 1)

theorem original_A74_B4 : B0 4 = 841547086482 := by decide
theorem ten_pair_B10_1 : B10 1 = 808313900463 := by decide
theorem ten_pair_B10_4 : B10 4 = 841533035526 := by decide
theorem ten_pair_C1 : C 49 (L10 72) (E10 72) = 11072793158 := by decide
theorem ten_pair_h1 : h 49 (L10 72) = 32196818 := by decide
theorem ten_pair_b1 : b 49 (L10 72) = 1230310312 := by decide
theorem rank_bound_exact : (B10 1 + 1) / 3 = 269437966821 := by decide

theorem rank_bound_of_defect_le_one (n c : Nat)
    (hn : n <= B10 1) (hD : 3 * c <= n + 1) : c <= 269437966821 := by
  rw [ten_pair_B10_1] at hn
  omega

end C6Saturation.UnanchoredBound102
