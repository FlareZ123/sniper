import Std
set_option warningAsError true

namespace ExponentialHeft145

-- The block length chosen for the r-fold convolution has 4m >= 3d.
theorem block_ratio (n d k r m : Nat) (hr : 0 < r)
    (hm' : n-1 < r*m)
    (hd : (k-1)*d <= n-1) (hkr : 3*r <= 4*(k-1)) : 3*d <= 4*m := by
  have h1 := Nat.mul_le_mul_right d hkr
  have h2 := Nat.mul_le_mul_left 4 hd
  have h3 := Nat.mul_lt_mul_of_pos_left hm' (by decide : 0 < (4:Nat))
  have h4 : 3*(r*d) <= 4*(r*m) := by grind
  have h5 : r*(3*d) <= r*(4*m) := by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h4
  exact Nat.le_of_mul_le_mul_left h5 hr

-- Case split controlling the residual block coefficient by 1/3.
theorem positive_residual (m d s : Nat) (h : d+s <= m) (hs : 2*s <= d) : 3*s <= m := by omega
theorem negative_residual (m d s : Nat) (h : d+s <= m) (hs : d <= 2*s) : 3*(d-s) <= m := by omega
theorem short_block_residual (m d : Nat) (h : 3*d <= 4*m) : 3*(d-m) <= m := by omega

-- Cubic factorization behind the exact odd-convolution overshoot bound.
theorem cubic_identity (m s : Int) :
    m^3 - 27*s^2*(m-2*s) = (m-3*s)^2*(m+6*s) := by grind

theorem cubic_bound (m s : Int) (hm : 0 <= m) (hs : 0 <= s) :
    27*s^2*(m-2*s) <= m^3 := by
  have h : 0 <= (m-3*s)^2*(m+6*s) := by
    apply Int.mul_nonneg
    · have he : (m-3*s)^2 = (m-3*s)*(m-3*s) := by grind
      rw [he]
      by_cases h : 0 <= m-3*s
      · exact Int.mul_nonneg h h
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · omega
  rw [← cubic_identity] at h
  omega

-- Explicit constants for the density perturbation.
theorem positivity_margin (k : Nat) (hk : 1 <= k) : 288 <= 1024*k*k*k := by
  have h1 : 1 <= k^3 := by simpa using Nat.pow_le_pow_left hk 3
  have h2 := Nat.mul_le_mul_left 1024 h1
  have h3 : 1024*k^3 = 1024*k*k*k := by grind
  rw [h3] at h2
  omega

theorem taylor_constant : (72:Nat)*28 < 2048 := by decide

end ExponentialHeft145
