import Init

/-!
Exact integer cross-multiplications in the rational comparison proving
u_1000(10) < u_1000(5) for Qi--Li Problem 2.2.

The analytic inequalities are z/(1+z) < log(1+z) < z for z>0.
The four checks below verify the rational constants used after applying
those inequalities. No floating-point arithmetic or axioms are used.
-/

theorem factorial_ratio_exact : 362880 * 32 = 35 * 24 ^ 4 := by decide

theorem factorial_ratio_below_eleven_tenths : 35 * 10 < 11 * 32 := by decide

theorem eleven_tenths_tenth_power_below_24 : 11 ^ 10 < 24 * 10 ^ 10 := by decide

theorem upper_bound_comparison : 110 * 41 * 20 < 1005 * 9 * 10 := by decide
