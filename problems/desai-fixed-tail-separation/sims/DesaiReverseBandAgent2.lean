import Std

/- Arithmetic bridge for the reverse-beta consecutive band. Written proof
   supplies beta reduction, binomial products, valuations and asymptotics. -/
namespace DesaiReverseBandAgent2
open scoped Rat

theorem reverse_index (L D m : Int) :
    2*L+D-(D-1-m)+1 = 2*L+m+2 ∧
    L+D-2*(D-1-m) = L-D+2+2*m := by omega

theorem half_shift (L D a m q : Int) (h : q=2*L+a+2) :
    2*L+2+m=q-a+m ∧ 2*(L+D-1-m)=q+2*D-a-4-2*m := by omega

theorem integral_shift (L D j m z : Int) (h : z=L+j+1) :
    2*L+2+m=2*z-2*j+m ∧ L+D-1-m=z+D-j-2-m := by omega

theorem singular_ratio (z : Int) (hz : z ≠ 0) : (2*z) /. z = (2:Rat) := by
  have h : (2*z) /. z = (z*2) /. (z*1) := by simp [Int.mul_comm]
  rw [h, Rat.divInt_mul_left hz]
  decide

theorem upper_endpoint_indices (D j r : Int) :
    D-1-r-2*j-1 = D-2*j-2-r ∧
    D-1-r-(D-j-2)-1 = j-r ∧
    2*j+(D-1-r)-(D-j-2)-1 = 3*j-r := by omega

-- The denominator interval contributes at most one more multiple of each
-- prime-power than the consecutive nonzero numerator factors.
theorem interval_count (u k q : Nat) (hq : 0<q) :
    (u+k)/q - u/q ≤ k/q+1 := by
  rw [Nat.add_div hq]
  rw [Nat.add_assoc, Nat.add_sub_cancel_left]
  split <;> simp

theorem residual_low (w : Int) : (1+w)^3-w^3=1+3*w+3*w*w := by grind

theorem residual_high (w : Int) :
    (1+w)^2+w*(1+w)-2*w*w=1+3*w := by grind

theorem derivative_high (w d : Int) :
    d*((1+w)^2+w*(1+w)-2*w*w)-2*(w*(1+w)-4*w*w)
      = d+(3*d-2)*w+6*w*w := by grind

theorem residual_comparison (d0 d1 : Nat) (h : d1 ≤ d0) (hd : 2 ≤ d0) :
    d1 ≤ d0 ∧ 3*d1-2 ≤ 3*d0 ∧ 6 ≤ 3*d0 := by omega

theorem binomial_factor_strict (n j t i : Nat) (hj : 0<j)
    (hn : 4*j+2 ≤ n) (ht : t ≤ j) (hi : 1 ≤ i ∧ i ≤ j) :
    (t+i)*(j+1) < (n-t-i+1)*j := by
  have h1 : t+i ≤ 2*j := by omega
  have h2 : 2*j+3 ≤ n-t-i+1 := by omega
  have h3 := Nat.mul_le_mul_right (j+1) h1
  have h4 := Nat.mul_le_mul_right j h2
  have h5 : 2*j*(j+1) < (2*j+3)*j := by grind
  omega

theorem consecutive_dvd (q a b p : Int) (ha : p ∣ q+a) (hb : p ∣ q+b) :
    p ∣ a-b := by
  have h := Int.dvd_sub ha hb
  have he : q+a-(q+b)=a-b := by omega
  simpa [he] using h

theorem cross_band_dvd (L E a j p : Int)
    (hf : p ∣ 3*L+E+3-2*j) (hr : p ∣ 2*L+a+2) :
    p ∣ 2*E-4*j-3*a := by
  have h := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b := 2) hf)
      (Int.dvd_mul_of_dvd_right (b := 3) hr)
  have he : 2*(3*L+E+3-2*j)-3*(2*L+a+2)=2*E-4*j-3*a := by omega
  simpa [he] using h

theorem saddle_polynomial (X Y : Int) :
    4*Y^3-27*X^2*(Y-X)=(3*X-2*Y)^2*(3*X+Y) := by grind

end DesaiReverseBandAgent2
#print axioms DesaiReverseBandAgent2.reverse_index
#print axioms DesaiReverseBandAgent2.half_shift
#print axioms DesaiReverseBandAgent2.integral_shift
#print axioms DesaiReverseBandAgent2.singular_ratio
#print axioms DesaiReverseBandAgent2.upper_endpoint_indices
#print axioms DesaiReverseBandAgent2.interval_count
#print axioms DesaiReverseBandAgent2.residual_low
#print axioms DesaiReverseBandAgent2.residual_high
#print axioms DesaiReverseBandAgent2.derivative_high
#print axioms DesaiReverseBandAgent2.residual_comparison
#print axioms DesaiReverseBandAgent2.binomial_factor_strict
#print axioms DesaiReverseBandAgent2.consecutive_dvd
#print axioms DesaiReverseBandAgent2.cross_band_dvd
#print axioms DesaiReverseBandAgent2.saddle_polynomial
