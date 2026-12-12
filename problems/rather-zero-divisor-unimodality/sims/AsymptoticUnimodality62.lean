import Std

/-- The numerator of a binomial-row second difference after multiplying by
(j+1)(m-j+1). Integers avoid truncated subtraction. -/
theorem row_second_difference (m j : Int) :
  j*(j+1)+(m-j)*(m-j+1)-2*(j+1)*(m-j+1) =
  (m-2*j)*(m-2*j)-m-2 := by grind

/-- The early-increase binomial-row ratio bound. -/
theorem early_ratio (N B k : Nat) (hN : 3*B+2 <= N) (hk : k < B) :
  2*(k+1)+k <= N := by omega

/-- Central window distance for all near rows (integer version). -/
theorem near_row_window (D L R d r k : Int)
  (hr0 : 0 <= r) (hr : r <= R) (hd : D-L <= d) (hd' : d <= D)
  (hk : D-L <= 2*k) (hk' : 2*k <= D+R+1) :
  -(L+R+1) <= d+r-2*k ∧ d+r-2*k <= L+R+1 := by omega

/-- Central window curvature for a row of near-maximal degree. -/
theorem near_row_curvature (D L R m u : Int)
  (hL : 0 <= L) (hR : 0 <= R)
  (hD : 2*(L+R+4)*(L+R+4) <= D)
  (hm : D-L-R <= m) (hu : -(L+R+1) <= u) (hu' : u <= L+R+1) :
  u*u-m-2 <= 0 := by
  have h0 : 0 <= L+R+1 := by omega
  have h1 : 0 <= (L+R+1-u)*(L+R+1+u) := Int.mul_nonneg (by omega) (by omega)
  have h2 : u*u <= (L+R+1)*(L+R+1) := by grind
  have hsq : 0 <= (L+R+1)*(L+R+1) := Int.mul_nonneg h0 h0
  have heq : (L+R+4)*(L+R+4) = (L+R+1)*(L+R+1)+6*(L+R+1)+9 := by grind
  have hD' : 2*((L+R+4)*(L+R+4)) <= D := by simpa [Int.mul_assoc] using hD
  omega

/-- Strong negative curvature for the unshifted maximal binomial row. -/
theorem base_row_curvature (D L R u : Int)
  (hL : 0 <= L) (hR : 0 <= R)
  (hD : 2*(L+R+4)*(L+R+4) <= D)
  (hu : -(L+R+1) <= u) (hu' : u <= L+R+1) :
  2*(u*u-D-2) <= -D := by
  have h1 : 0 <= (L+R+1-u)*(L+R+1+u) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- The window assumption implies that the central indices are well inside
both the long row and near-maximal shifted rows. -/
theorem central_indices (D L R d r k : Int)
  (hL : 0 <= L) (hR : 0 <= R)
  (hD : 2*(L+R+4)*(L+R+4) <= D)
  (hr : 0 <= r) (hr' : r <= R)
  (hd : D-L <= d) (hk : D-L <= 2*k) (hk' : 2*k <= D+R+1) :
  D <= 8*(k-1) ∧ D <= 4*k ∧ 4*k <= 3*D ∧
  1 <= k-r ∧ k-r <= d-r-1 := by
  have hZ : 4 <= L+R+4 := by omega
  have hZ2 : 4*(L+R+4) <= (L+R+4)*(L+R+4) :=
    Int.mul_le_mul_of_nonneg_right hZ (by omega)
  have hD' : 2*((L+R+4)*(L+R+4)) <= D := by simpa [Int.mul_assoc] using hD
  constructor
  · omega
  constructor
  · omega
  constructor
  · omega
  constructor <;> omega

/-- The far-row error budget is smaller than the negative curvature margin. -/
theorem far_budget (u v : Nat) (hu : 64*u <= v) : 24*u <= v := by omega

/-- Consecutive exponent ratios decrease past the finite divisor-bound
search cutoff, using the exact base inequality (22/21)^10 < 2. -/
theorem divisor_ratio_base : (22 : Nat)^10 < 2*21^10 := by decide

#print axioms row_second_difference
#print axioms early_ratio
#print axioms near_row_window
#print axioms near_row_curvature
#print axioms base_row_curvature
#print axioms central_indices
#print axioms far_budget
#print axioms divisor_ratio_base
