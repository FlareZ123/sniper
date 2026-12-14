import Lean

/-! Exact rational checks for a sharper centering in the derivative-at-zero
Fourier obstruction. The analytic estimates are proved in the accompanying
note; these declarations certify the strict scalar margins. -/

theorem fourier_scale_bound : 710 * 10000 * 500 < 801 * 113 * 39221 := by omega

theorem fourier_sqrt_bound :
    801 * 779 * 10000 * 10000 < 2498 * 2498 * 500 * 20000 := by omega

theorem centered_sqrt_bound : 39 * 2000 * 2000 < 1249 * 1249 * 100 := by omega

theorem centered_derivative_gap :
    39221 * 113 * 1000000000 * 175 * 20000 >
      2 * 2498 * 872021877 * 710 * 175 * 20000 +
      846 * 779 * 10000 * 710 * 1000000000 := by omega
