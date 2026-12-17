import Lean

/-- Arithmetic weight bound for two noninteracting mixed states.
    The graph-theoretic proof that b1,b2 are 4 or 6 and that n >= 24
    is in the accompanying manuscript. -/
theorem distance_seven_weight_bound
    (n b1 b2 : Nat) (hn : 24 ≤ n)
    (hb1 : b1 = 4 ∨ b1 = 6) (hb2 : b2 = 4 ∨ b2 = 6) :
    5 * (b1 + b2 + 4) + 4 * (n - 8 - (b1 + b2 + 4)) ≤ 4 * (n - 4) := by
  omega

/-- The final conversion from the exterior order n = N - 8. -/
theorem distance_seven_floor_identity (n : Nat) (hn : 4 ≤ n) :
    4 + (n - 4) / 3 = (n + 8) / 3 := by
  omega

/-- Exact residual-weight identity from the degree sum of H and H \ P. -/
theorem residual_weight_identity
    (n p t e n0 n1 n2 : Int)
    (hdeg : n2 + 2 * n1 + 3 * n0 = 8 + 3 * p - 2 * t - 2 * e) :
    4 * (n - p) + n2 + 4 * n1 + 8 * n0 - 4 * (n - 4) =
      24 - p - 2 * t - 2 * e + 2 * n1 + 5 * n0 := by
  omega
