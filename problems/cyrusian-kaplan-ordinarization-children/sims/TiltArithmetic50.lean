import Lean

/-!
Independent exact arithmetic check for Agent 2's two-block tilt, frozen
manuscript blob 23d5786597cc707910debf40450401751d1e5fe1.

This checks the rational Riemann-integral arithmetic and the strict
comparison of quadratic coefficients only. It does not formalize the
probabilistic change-of-measure argument.
-/

theorem twoBlockIntegralNumerator :
    171 * 240 + 27 * 127 * 3 + 2 * 97 * 40 = 59087 := by decide

theorem twoBlockFExceedsOneBlockF : 59000 < 59087 := by decide

theorem twoBlockFGapNumerator : 59087 - 59000 = 87 := by decide

#print axioms twoBlockIntegralNumerator
#print axioms twoBlockFExceedsOneBlockF
#print axioms twoBlockFGapNumerator
