import Std

/-! Scalar arithmetic for the 2307/1000 popularity exponent.
This does not formalize the geometric, algebraic-counting, or fan inputs. -/

-- 2 / sqrt 3 - 1 < 4/25, after squaring positive numbers.
theorem rho_upper_square : 4 * (25 : Nat)^2 < 3 * 29^2 := by decide

-- All exponents below use denominator 100000 except where noted.
-- e=193/1000; eta=4/25; T=2307/1000.
theorem low_first_bound :
    175000 + 8000 + 234 * 193 <= (230700 : Nat) := by decide

theorem low_second_slope_nonnegative : (100 : Nat) - 4*16 >= 0 := by decide

-- Good high V: l<=3e-1/2 =79/1000.
theorem high_good_bound :
    216000 + 184 * 79 <= (230700 : Nat) := by decide

-- Bad high V nonaxis: 2+4e/3 <= T.
theorem high_nonaxis_bound :
    6000 + 4*193 <= (3*2307 : Nat) := by decide

-- Low V nonaxis, including the worst extra h^(1/40):
-- 2+2e/3+1/40 <= T.
theorem low_nonaxis_bound :
    6000 + 2*193 + 75 <= (3*2307 : Nat) := by decide

-- Bad absolute cubic high V: 3/2+4e <= T.
theorem bad_absolute_bound :
    1500 + 4*193 <= (2307 : Nat) := by decide

-- Large slope near axis: 2+e <= T.
theorem large_slope_bound : 2000 + 193 <= (2307 : Nat) := by decide

-- Small slope minimum: split at l=2/7, giving 16/7.
theorem small_slope_bound : 16*1000 <= (7*2307 : Nat) := by decide

theorem small_slope_low (l d : Int) (h : 7*l <= 2*d) :
    7*(2*d+l) <= 16*d := by omega

theorem small_slope_high (l d : Int) (h : 7*l >= 2*d) :
    7*(6*d-5*l) <= 32*d := by omega

-- For L<=h^(2e), U/L is a positive power of h.
theorem integer_side_bound : 1*1000 - 4*193 > (0 : Nat) := by decide

-- The endpoint cutoff omission inequality used in the slope split.
theorem omitted_suffix (Wj Wm off cutoff j m s : Int)
    (hW : Wm = Wj + (m-j)*s) (ha : Wj+off > cutoff)
    (hb : Wm <= cutoff) : (m-j)*s < off := by omega

#print axioms rho_upper_square
#print axioms low_first_bound
#print axioms low_second_slope_nonnegative
#print axioms high_good_bound
#print axioms high_nonaxis_bound
#print axioms low_nonaxis_bound
#print axioms bad_absolute_bound
#print axioms large_slope_bound
#print axioms small_slope_bound
#print axioms small_slope_low
#print axioms small_slope_high
#print axioms integer_side_bound
#print axioms omitted_suffix
