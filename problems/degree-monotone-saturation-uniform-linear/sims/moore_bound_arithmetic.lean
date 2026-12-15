import Std

/-!
Exact integer checks for the finite numerical substitutions in
workplace/five-cut-side-moore-bound.md.  These checks do not formalize the
Alon–Hoory–Linial theorem or the graph-theoretic reduction; they only verify
that each displayed rational lower bound exceeds the candidate side order.
-/

theorem moore7_gt7 : 3431 > 343 * 7 := by decide
theorem moore9_gt9 : 8803 > 729 * 9 := by decide
theorem moore11_gt11 : 18047 > 1331 * 11 := by decide
theorem moore13_gt13 : 32219 > 2197 * 13 := by decide
theorem moore15_gt15 : 419 > 27 * 15 := by decide
theorem moore17_tpositive_gt16 : 1087 > 64 * 16 := by decide
