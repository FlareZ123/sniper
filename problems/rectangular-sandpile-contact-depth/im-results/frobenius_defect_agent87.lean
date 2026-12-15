import Lean
/-! Exact algebraic form of the sandpile contact Frobenius defect. -/
def contactLine (t s : Int) : Int := s * (t + 1) - (t - 1)
def geometricSum (x y : Int) : Nat → Int
  | 0 => 0
  | n + 1 => x ^ n + y * geometricSum x y n
theorem power_difference_factor (x y : Int) : ∀ n : Nat,
    x ^ n - y ^ n = (x - y) * geometricSum x y n := by
  intro n
  induction n with
  | zero => simp [geometricSum]
  | succ n ih =>
      simp only [Int.pow_succ, geometricSum]
      calc
        x ^ n * x - y ^ n * y = (x - y) * x ^ n + y * (x ^ n - y ^ n) := by grind
        _ = (x - y) * (x ^ n + y * geometricSum x y n) := by
          rw [ih]
          grind
theorem exact_contact_frobenius_factor (t s : Int) (q : Nat)
    (hs : s ^ q = s) :
    s * ((t + 1) ^ q - (t + 1)) - ((t - 1) ^ q - (t - 1)) =
      contactLine t s * (geometricSum (s * (t + 1)) (t - 1) q - 1) := by
  unfold contactLine
  have h := power_difference_factor (s * (t + 1)) (t - 1) q
  have hX : (s * (t + 1)) ^ q = s * (t + 1) ^ q := by
    rw [Int.mul_pow, hs]
  calc
    s * ((t + 1) ^ q - (t + 1)) - ((t - 1) ^ q - (t - 1)) =
        (s * (t + 1)) ^ q - s * (t + 1) - (t - 1) ^ q + (t - 1) := by
          rw [Int.mul_sub, ← hX]
          grind
    _ = ((s * (t + 1)) ^ q - (t - 1) ^ q) -
        ((s * (t + 1)) - (t - 1)) := by grind
    _ = ((s * (t + 1)) - (t - 1)) * geometricSum (s * (t + 1)) (t - 1) q -
        ((s * (t + 1)) - (t - 1)) := by rw [h]
    _ = ((s * (t + 1)) - (t - 1)) *
        (geometricSum (s * (t + 1)) (t - 1) q - 1) := by grind
