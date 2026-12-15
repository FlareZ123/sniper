import Std

namespace DyadicAlternatingWindow

/-- The alternating 16-term window, sampled at spacing two. -/
def window16 (f : Nat → Int) (n : Nat) : Int :=
  f n - f (n + 2) + f (n + 4) - f (n + 6) +
  f (n + 8) - f (n + 10) + f (n + 12) - f (n + 14) +
  f (n + 16) - f (n + 18) + f (n + 20) - f (n + 22) +
  f (n + 24) - f (n + 26) + f (n + 28) - f (n + 30)

/-- Congruence modulo 16 expressed without importing a larger algebra library. -/
def Mod16Eq (a b : Int) : Prop := ∃ q : Int, a - b = 16 * q

theorem window16_shift (f : Nat → Int) (n : Nat) :
    window16 f n + window16 f (n + 2) = f n - f (n + 32) := by
  simp [window16, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  omega

theorem two_zero_windows_give_period (f : Nat → Int) (n : Nat)
    (h0 : ∃ q : Int, window16 f n = 16 * q)
    (h1 : ∃ q : Int, window16 f (n + 2) = 16 * q) :
    Mod16Eq (f n) (f (n + 32)) := by
  have h := window16_shift f n
  rcases h0 with ⟨q0, h0⟩
  rcases h1 with ⟨q1, h1⟩
  refine ⟨q0 + q1, ?_⟩
  rw [h0, h1] at h
  omega

theorem eventual_window_gives_eventual_period (f : Nat → Int) (N : Nat)
    (h : ∀ n ≥ N, ∃ q : Int, window16 f n = 16 * q) :
    ∀ n ≥ N, Mod16Eq (f n) (f (n + 32)) := by
  intro n hn
  apply two_zero_windows_give_period
  · exact h n hn
  · apply h (n + 2)
    omega

#print axioms window16_shift
#print axioms two_zero_windows_give_period
#print axioms eventual_window_gives_eventual_period

end DyadicAlternatingWindow
