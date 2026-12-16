import Std

namespace CounterexampleK3D17

/-- Exact finite arithmetic certificate for the isolated exponential-series bound
    A = N₀ \ {64}, on the disk of radius 4; unrelated to the cardinal-spectrum theorem. -/
theorem factorial64_bound : 81 * 4 ^ 64 < Nat.factorial 64 := by
  decide

end CounterexampleK3D17

#print axioms CounterexampleK3D17.factorial64_bound
