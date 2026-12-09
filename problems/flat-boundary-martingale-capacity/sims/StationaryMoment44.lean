import Std

/- The algebraic core of the stationary simplex moment theorem. All quantities
   are represented by rationals here; the geometric proof gives real inputs.
   No axioms or sorry. Equations are division-free and valid over any field
   of characteristic zero. The nonzero denominator is the strict BM gap. -/

theorem stationary_gap_identity
    (n N P H B W C : Rat)
    (hN : N = n + 1)
    (hW : P * W = (N * W - n) * P - C * B)
    (hC : P * C = (N * W - n) * H) :
    (N * W - n) * (n * P * P - N * H * B) = n * P * P := by
  grind

theorem homogeneous_moment_gap
    (n N P H B W C : Rat)
    (hN : N = n + 1)
    (hW : P * W = N * W * P - C * B)
    (hC : P * C = N * W * H) :
    W * (n * P * P - N * H * B) = 0 := by
  grind

theorem homogeneous_moment_injective
    (n N P H B W C c m b : Rat)
    (hN : N = n + 1)
    (hP : P != 0)
    (hD : n * P * P - N * H * B != 0)
    (hW : P * W = N * W * P - C * B)
    (hC : P * C = N * W * H)
    (hc : P * c = N * W * m - C * b) : c = 0 := by
  have hw0 := homogeneous_moment_gap n N P H B W C hN hW hC
  grind

theorem stationary_weight_formula
    (n N P H B W C c m b : Rat)
    (hN : N = n + 1)
    (hP : P != 0)
    (hW : P * W = (N * W - n) * P - C * B)
    (hC : P * C = (N * W - n) * H)
    (hc : P * c = (N * W - n) * m - C * b) :
    (n * P * P - N * H * B) * c = n * (P * m - H * b) := by
  have hg := stationary_gap_identity n N P H B W C hN hW hC
  grind

#print axioms stationary_gap_identity
#print axioms homogeneous_moment_gap
#print axioms homogeneous_moment_injective
#print axioms stationary_weight_formula
