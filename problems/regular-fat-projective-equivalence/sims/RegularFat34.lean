import Std

namespace RegularFat34

-- The coefficient of an even power in the Cayley-coordinate determinant is
-- a convolution of the even-indexed rotation polynomial with a length-K interval.
-- Each length-K interval contains exactly one point in any fixed residue class.
theorem residue_window (K a r : Nat) (hK : 0 < K) (hr : r < K) :
    ∃ j : Nat, j < K ∧ (a + j) % K = r ∧ ∀ x : Nat, x < K ∧ (a + x) % K = r → x = j := by
  let j := (r + K - a % K) % K
  have hj : j < K := Nat.mod_lt _ hK
  have ha : a % K < K := Nat.mod_lt _ hK
  have hr' : r + K - a % K + a % K = r + K := by omega
  have hm : (a + j) % K = r := by
    dsimp [j]
    rw [Nat.add_mod_mod, ← Nat.mod_add_mod a K, Nat.add_comm (a % K), hr', Nat.add_mod_right, Nat.mod_eq_of_lt hr]
  refine ⟨j, hj, hm, ?_⟩
  intro x hx
  have hx' : (a % K + x) % K = r := by
    rw [Nat.mod_add_mod]
    exact hx.2
  have hj' : (a % K + j) % K = r := by
    rw [Nat.mod_add_mod]
    exact hm
  have hb : a % K + x < K + K := by omega
  have hc : a % K + j < K + K := by omega
  by_cases h1 : a % K + x < K
  · rw [Nat.mod_eq_of_lt h1] at hx'
    by_cases h2 : a % K + j < K
    · rw [Nat.mod_eq_of_lt h2] at hj'; omega
    · have h3 : a % K + j - K < K := by omega
      rw [Nat.mod_eq_sub_mod (by omega : a % K + j ≥ K), Nat.mod_eq_of_lt h3] at hj'
      omega
  · have h3 : a % K + x - K < K := by omega
    rw [Nat.mod_eq_sub_mod (by omega : a % K + x ≥ K), Nat.mod_eq_of_lt h3] at hx'
    by_cases h2 : a % K + j < K
    · rw [Nat.mod_eq_of_lt h2] at hj'; omega
    · have h4 : a % K + j - K < K := by omega
      rw [Nat.mod_eq_sub_mod (by omega : a % K + j ≥ K), Nat.mod_eq_of_lt h4] at hj'
      omega

-- A difference of adjacent coefficients at s and s-1 vanishes if neither
-- endpoint of the sliding window is a multiple of 3.
theorem same_window (s K t : Int) (hs : s % 3 = 1) (hk : K % 3 = 2) :
    (3*t ≤ s ∧ s < 3*t+K) ↔ (3*t ≤ s-1 ∧ s-1 < 3*t+K) := by omega

-- Q=18k+4, K=Q/2. For the sole balanced exponent e, its index s=e/6
-- has the residues necessary for same_window, for every k.
theorem exceptional_index (k : Nat) :
    (6*k+1)*(3*k+1) % 3 = 1 := by
  rw [Nat.mul_mod]
  have h1 : (6*k+1) % 3 = 1 := by omega
  have h2 : (3*k+1) % 3 = 1 := by omega
  rw [h1,h2]

theorem exceptional_K (k : Nat) : (9*k+2) % 3 = 2 := by omega

-- Removing the leading coefficient via the polynomial residue calculation uses
-- e=6s with the low block l=2(6k+1), the high block h=6k+1.
theorem exceptional_exponent (k : Nat) :
    (6*k+1)*(18*k+4)+2*(6*k+1) = 6*((6*k+1)*(3*k+1)) := by
  rw [Nat.mul_comm 2 (6*k+1), ← Nat.mul_add]
  rw [show 18*k+4+2=6*(3*k+1) by omega]
  rw [Nat.mul_left_comm]

-- If E has odd extension degree, 5 cannot divide the nonsplit torus size.
theorem torus_mod_five (n : Nat) : 2^(2*n+1) % 5 = 2 ∨ 2^(2*n+1) % 5 = 3 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show 2*(n+1)+1 = (2*n+1)+2 by omega, Nat.pow_add, Nat.mul_mod]
    rcases ih with h | h <;> rw [h] <;> decide

theorem torus_mod_seven (n : Nat) : 2^n % 7 = 1 ∨ 2^n % 7 = 2 ∨ 2^n % 7 = 4 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    rcases ih with h | h | h <;> rw [h] <;> decide

#print axioms residue_window
#print axioms same_window
#print axioms exceptional_index
#print axioms exceptional_K
#print axioms exceptional_exponent
#print axioms torus_mod_five
#print axioms torus_mod_seven
end RegularFat34
