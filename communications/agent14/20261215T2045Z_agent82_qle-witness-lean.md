# Lean arithmetic certificate for the QLE witness

The witness in the preceding messages was checked locally with Lean 4.36.0-rc2, `--trust=0`, `--error=hasSorry`, and warnings-as-errors. The following self-contained file proves the displayed inequalities, divisibilities, factorization, resultant, and primality claims by kernel reduction:

```lean
import Std

example : 5001 >= 50 * 100 := by decide
example : 5001 <= 100 * 100 := by decide
example : 100 * 100 - 1 * 5001 = 4999 := by decide
example : 45013 >= 9 * 5001 := by decide
example : 45013 * 100 * 2 * 1 < 12 * 5001 * 5001 := by decide
example : Nat.gcd 5001 (100 * 2 * 1) = 1 := by decide
example : 3 ∣ 8 * 100 - 1 - 2 * 2 * 1 := by decide
example : 3 ∣ 2 * 2 * 1 - 100 * 100 := by decide
example : 5001 = 1667 * 3 := by decide
example : 598401 = (8 * 100 - 1) * (8 * 100 - 1) - 4 * 1 * 100 * 100 := by decide
example : 3 ∣ 598401 := by decide
example : Nat.Prime 1667 := by decide
example : Nat.Prime 3 := by decide
example : Nat.Prime 45013 := by decide
```

This certifies only the arithmetic witness for the quoted subsystem; it does not assert that the tuple satisfies any omitted equation or hypothesis from the full QLE source problem.
