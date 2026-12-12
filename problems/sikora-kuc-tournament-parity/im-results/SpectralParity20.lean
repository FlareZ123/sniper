import Std

namespace SpectralParity20

-- K_2 is the sum of all unordered pair characters, calculated from a sign word.
def pairSum : List Int → Int
  | [] => 0
  | x :: xs => x * xs.sum + pairSum xs

theorem pair_square (xs : List Int) (h : ∀ x ∈ xs, x*x = 1) :
    xs.sum * xs.sum = (xs.length : Int) + 2 * pairSum xs := by
  induction xs with
  | nil => simp [pairSum]
  | cons x xs ih =>
    have hx : x*x = 1 := h x (by simp)
    have htail : ∀ y ∈ xs, y*y = 1 := by
      intro y hy
      exact h y (by simp [hy])
    have ht := ih htail
    simp only [List.sum_cons, List.length_cons, pairSum]
    calc
      (x + xs.sum) * (x + xs.sum) =
          x*x + x*xs.sum + (x*xs.sum + xs.sum*xs.sum) := by
        simp [Int.mul_add, Int.mul_comm]
      _ = (↑xs.length + 1 : Int) + 2 * (x * xs.sum + pairSum xs) := by
        rw [hx, ht, Int.mul_add]
        omega

-- Odd-length sign words cannot have zero imbalance.
theorem sum_parity (xs : List Int) (h : ∀ x ∈ xs, x = 1 ∨ x = -1) :
    xs.sum % 2 = (xs.length : Int) % 2 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons]
    rcases hx with hx | hx <;> omega

theorem odd_sum_ne_zero (xs : List Int) (h : ∀ x ∈ xs, x = 1 ∨ x = -1)
    (ho : xs.length % 2 = 1) : xs.sum ≠ 0 := by
  have hp := sum_parity xs h
  omega

-- Integer exponent checks for the spectral split. h=ceil(t/2).
-- For three factors all fixed boundary levels except t=2 contribute O(m^-2).
theorem triple_boundary (t h : Nat) (ht : 1 ≤ t) (hn : t ≠ 2)
    (hh : t = 2*h ∨ t+1 = 2*h) : t+2 ≤ 3*h := by
  omega

-- The fourth Fourier power has residual O(m^-3), giving the sharp TV limit.
theorem fourth_boundary (t h : Nat) (ht : 1 ≤ t) (hn : t ≠ 2)
    (hh : t = 2*h ∨ t+1 = 2*h) : t+3 ≤ 4*h := by
  omega

-- Twice the exponent for the L^q small-level contribution from two factors.
theorem two_factor_boundary (t h : Nat) (ht : 3 ≤ t)
    (hh : t = 2*h ∨ t+1 = 2*h) : t+4 ≤ 4*h := by
  omega

-- The t=2 contribution is always the unique slowest small-level rate.
theorem triple_leading (t h : Nat) (ht : 1 ≤ t)
    (hh : t = 2*h ∨ t+1 = 2*h) : t+1 ≤ 3*h := by
  omega

#print axioms pair_square
#print axioms sum_parity
#print axioms odd_sum_ne_zero
#print axioms triple_boundary
#print axioms fourth_boundary
#print axioms two_factor_boundary
#print axioms triple_leading
end SpectralParity20
