import Std

/-- A degree-at-most-four polynomial with zero constant term that equals one
    at any prescribed four nonzero scalars. Repeated scalars are allowed. -/
def radialInverse4 (t0 t1 t2 t3 x : ℚ) : ℚ :=
  1 - (1 - x/t0) * (1 - x/t1) * (1 - x/t2) * (1 - x/t3)

theorem radialInverse4_zero (t0 t1 t2 t3 : ℚ) :
    radialInverse4 t0 t1 t2 t3 0 = 0 := by
  simp [radialInverse4]

theorem radialInverse4_at_nodes (t0 t1 t2 t3 : ℚ)
    (h0 : t0 ≠ 0) (h1 : t1 ≠ 0) (h2 : t2 ≠ 0) (h3 : t3 ≠ 0) :
    radialInverse4 t0 t1 t2 t3 t0 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t1 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t2 = 1 ∧
    radialInverse4 t0 t1 t2 t3 t3 = 1 := by
  constructor
  · simp [radialInverse4, h0]
  constructor
  · simp [radialInverse4, h1]
  constructor
  · simp [radialInverse4, h2]
  · simp [radialInverse4, h3]
