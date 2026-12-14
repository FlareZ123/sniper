import Lean

/-- The induced-core column-sum bound uses the maximum degree b of B0,
    not the ambient degree r: this is the scalar step needed for m <= 6 e p. -/
theorem induced_core_rank_bound
    (e p t m : Nat)
    (he : 1 <= e) (hp : 1 <= p) (ht : t <= 2 * e)
    (hrank : m <= (t + 1) * (1 + p)) :
    m <= 6 * e * p := by
  have h1 : t + 1 <= 3 * e := by omega
  have h2 : 1 + p <= 2 * p := by omega
  calc
    m <= (t + 1) * (1 + p) := hrank
    _ <= (3 * e) * (2 * p) := Nat.mul_le_mul h1 h2
    _ = 6 * e * p := by omega
