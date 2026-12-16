import Std
set_option warningAsError true

theorem quartic_division (t a b c d k : Int) :
  let e1 := a+b+c+d
  let e2 := a*b+a*c+a*d+b*c+b*d+c*d
  let e3 := a*b*c+a*b*d+a*c*d+b*c*d
  (t+a)*(t+b)*(t+c)*(t+d) =
    (t+k)*(t^3+(e1-k)*t^2+(e2-k*e1+k^2)*t+(e3-k*e2+k^2*e1-k^3)) +
      (a-k)*(b-k)*(c-k)*(d-k) := by grind

theorem leading_loss (k : Int) (hk : 3 <= k) :
    (k+1)^2*(k-1)*(k-2) <= k^4 := by
  have h0 : 0 <= k := by omega
  have h2 : 0 <= k^2 := by
    have he : k^2 = k*k := by grind
    rw [he]
    exact Int.mul_nonneg h0 h0
  have h3 : 0 <= k^3 := by
    have he : k^3 = k*k^2 := by grind
    rw [he]
    exact Int.mul_nonneg h0 h2
  have h4 := Int.mul_nonneg (by omega : 0 <= k-2) (by omega : 0 <= k+1)
  have he : k^4-(k+1)^2*(k-1)*(k-2) = k^3+2*k^2+(k-2)*(k+1) := by grind
  omega

theorem quadratic_moment_diff (k : Int) :
    (k+1)*k^3-(k+1)^2*(k-1)*(k-2) = 2*k^3+3*k^2-k-2 := by grind

theorem quadratic_moment_bounds (k : Int) (hk : 3 <= k) :
    0 <= (k+1)*k^3-(k+1)^2*(k-1)*(k-2) ∧
    (k+1)*k^3-(k+1)^2*(k-1)*(k-2) <= 3*k^3 := by
  have h0 : 0 <= k := by omega
  have h2 : 0 <= k^2 := by
    have he : k^2 = k*k := by grind
    rw [he]
    exact Int.mul_nonneg h0 h0
  have h3 : 0 <= k^3 := by
    have he : k^3 = k*k^2 := by grind
    rw [he]
    exact Int.mul_nonneg h0 h2
  have h4 := Int.mul_nonneg (by omega : 0 <= k-2) (by omega : 0 <= k+1)
  have h5 := Int.mul_nonneg h2 (by omega : 0 <= k-3)
  have h6 : (k+1)*k^3-(k+1)^2*(k-1)*(k-2) = 2*k^3+2*k^2+(k-2)*(k+1) := by grind
  have h7 : 3*k^3-((k+1)*k^3-(k+1)^2*(k-1)*(k-2)) = k^2*(k-3)+k+2 := by grind
  omega

theorem linear_moment_difference (k : Int) :
    (k+1)^2*(3*k-2)-3*(k+1)*k^2 = (k+1)*(k-2) := by grind

theorem linear_moment_bounds (k : Int) (hk : 3 <= k) :
    0 <= (k+1)^2*(3*k-2)-3*(k+1)*k^2 ∧
    (k+1)^2*(3*k-2)-3*(k+1)*k^2 <= k^2 := by
  have h := Int.mul_nonneg (by omega : 0 <= k+1) (by omega : 0 <= k-2)
  have h' := linear_moment_difference k
  grind

theorem const_cancellation (k : Int) :
    k*(3-k)+(k-1)*(k-2)=2 := by grind

theorem constant_delta (s : Int) :
    (s+2)*(s+3)-s*(s+5)=6 := by grind

theorem quadratic_ratio (s : Int) (hs : 1 <= s) :
    4*(s^2+2*s+3) <= (s+1)*(s+2)*(s+3) := by
  have h := Int.mul_nonneg (by omega : 0 <= s-1) (by
    have h2 := Int.mul_nonneg (by omega : 0 <= s) (by omega : 0 <= s)
    grind : 0 <= s^2+3*s+6)
  grind

theorem linear_ratio (s : Int) (hs : 1 <= s) :
    8*(2*s^3+12*s^2+16*s+27) <= 19*(s+1)*(s+2)*(s+3) := by
  have h := Int.mul_nonneg (by omega : 0 <= s-1) (by
    have h2 := Int.mul_nonneg (by omega : 0 <= s) (by omega : 0 <= s)
    grind : 0 <= s^2+7*s+34)
  grind

theorem leading_coefficient_numerator (r s : Int) :
    3*(r+s)*(r+1)*(s+1)*(s+3)-3*s*(s+1)*(s+3)-3*r*(r+1)*(s+3)-
      2*(r+s+1)*s*(s+4)*(r+1) = s*(r-2)*(r+s+4)*(s+1) := by grind

#print axioms quartic_division
#print axioms leading_loss
#print axioms quadratic_moment_diff
#print axioms quadratic_moment_bounds
#print axioms linear_moment_difference
#print axioms linear_moment_bounds
#print axioms const_cancellation
#print axioms constant_delta
#print axioms quadratic_ratio
#print axioms linear_ratio
#print axioms leading_coefficient_numerator
