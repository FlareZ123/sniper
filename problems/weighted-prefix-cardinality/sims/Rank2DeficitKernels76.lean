import Std

namespace Rank2DeficitKernels76

/-- Integer conclusion of a geometric tail with coefficient upper bound one. -/
theorem lower_tail_nonnegative (h : Int) (hk : 0 ≤ 2*h+1) : 0 ≤ h := by omega

theorem two_pow_ge_linear (n : Nat) (hn : 5 ≤ n) : n+n+2 ≤ 2^(n-1) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k+5 := ⟨n-5, by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    have he : k+1+5-1 = (k+5-1)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

theorem near_window (e t : Nat) (he : 5 ≤ e)
    (h : 2^(t-1) < e+t+2) : t < e := by
  by_cases hb : t < e
  · exact hb
  have ht : 5 ≤ t := by omega
  have hh := two_pow_ge_linear t ht
  omega

theorem power_cutoff_base (k : Nat) : k+12 ≤ 2^(k+4) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have heq : k+1+4 = (k+4)+1 := by omega
    rw [heq, Nat.pow_succ]
    omega

theorem cutoff_e_le_five (e s : Nat) (he : e ≤ 5)
    (h : 2^(s-e-1) < s+2) : s ≤ 9 := by
  by_cases hs : s ≤ 9
  · exact hs
  have h10 : 10 ≤ s := by omega
  obtain ⟨k, rfl⟩ : ∃ k, s=k+10 := ⟨s-10, by omega⟩
  have hp := power_cutoff_base k
  have hle : k+4 ≤ k+10-e-1 := by omega
  have hm := Nat.pow_le_pow_right (by decide : 0 < 2) hle
  omega

/-- Twice the accumulated possible loss of the all-b missing-row kernel,
when no positive rank-one term has yet appeared. -/
def loss : Nat → Int
  | 0 => 0
  | n+1 => loss n + 3^(n+1) - 1

/-- Two missing rank-two rows at consecutive positive shifts compensate all
possible later all-b row losses, uniformly in the length. -/
theorem two_rescues (n : Nat) : loss (n+2) ≤ 16 * 3^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+2 = (n+2)+1 by omega, loss, show n+2+1 = n+3 by omega,
      Int.pow_add, Int.pow_succ]
    have hp : (0 : Int) ≤ 3^n := Int.pow_nonneg (by decide)
    have hh : (3 : Int)^2 * 3 = 27 := by decide
    rw [hh]
    omega

/-- A rank-one term at degree one removes one geometric layer of loss. -/
theorem one_rescue_with_early_rank_one (n : Nat) : loss (n+1) ≤ 12 * 3^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+1 = (n+1)+1 by omega, loss, show n+1+1 = n+2 by omega,
      Int.pow_add, Int.pow_succ]
    have hp : (0 : Int) ≤ 3^n := Int.pow_nonneg (by decide)
    have hh : (3 : Int)^1 * 3 = 9 := by decide
    rw [hh]
    omega

/-- Twice the loss after a rank-one term at degree two. -/
def loss2 : Nat → Int
  | 0 => 2
  | n+1 => loss2 n + 7 * 3^n - 1

theorem one_rescue_with_degree_two (n : Nat) : loss2 n ≤ 4 * 3^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [loss2, Int.pow_succ]
    have hp : (0 : Int) ≤ 3^n := Int.pow_nonneg (by decide)
    omega

theorem one_rescue_short_window (d : Nat) (hd : 1 ≤ d ∧ d ≤ 3) :
    loss d ≤ 4 * 3^(d-1) := by
  have : d=1 ∨ d=2 ∨ d=3 := by omega
  rcases this with h|h|h <;> subst d <;> decide

/-- If the all-b row immediately after the first missing row is filled,
the one-rescue geometric loss is reduced by the second-largest term. -/
theorem one_rescue_after_filled_row (n : Nat) : loss (n+1) ≤ 5 * 3^n - 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+1 = (n+1)+1 by omega, loss, show n+1+1 = n+2 by omega,
      Int.pow_add, Int.pow_succ]
    have hp : (0 : Int) ≤ 3^n := Int.pow_nonneg (by decide)
    have hh : (3 : Int)^1 * 3 = 9 := by decide
    rw [hh]
    omega

#print axioms lower_tail_nonnegative
#print axioms two_pow_ge_linear
#print axioms near_window
#print axioms power_cutoff_base
#print axioms cutoff_e_le_five
#print axioms two_rescues
#print axioms one_rescue_with_early_rank_one
#print axioms one_rescue_with_degree_two
#print axioms one_rescue_short_window
#print axioms one_rescue_after_filled_row
end Rank2DeficitKernels76
