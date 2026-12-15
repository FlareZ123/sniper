import Lean

namespace SingleShortLoss36

-- Compare the two variable terms in gamma_j after multiplying by positive
-- denominators. C <= (a+1)*r makes the reciprocal-difference argument exact.
theorem gamma_min_at_one (a j C r : Int)
    (ha : 2 <= a) (hj : 1 <= j) (hja : j < a)
    (hC : 0 <= C) (hCr : C <= (a+1)*r) :
    ((C-r)*(a-j)*(j+1) - a*(C-r*(j+1)))*2*(a-1) >=
      (C*(a-2)+2*r)*(a-j)*(j+1) := by
  -- Exact denominator-cleared factorization.
  have he : (((C-r)*(a-j)*(j+1) - a*(C-r*(j+1)))*2*(a-1) -
      (C*(a-2)+2*r)*(a-j)*(j+1))*(a+1) =
      a*(j-1)*(C*(a-j)*(a-1)+2*((a+1)*r-C)*(j+1)) := by grind
  have hp : 0 <= a*(j-1)*(C*(a-j)*(a-1)+2*((a+1)*r-C)*(j+1)) := by
    apply Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega))
    exact Int.add_nonneg (Int.mul_nonneg (Int.mul_nonneg hC (by omega)) (by omega))
      (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega))
  apply Classical.byContradiction
  intro hn
  have hx := Int.mul_neg_of_neg_of_pos (show
    ((C-r)*(a-j)*(j+1) - a*(C-r*(j+1)))*2*(a-1) -
      (C*(a-2)+2*r)*(a-j)*(j+1) < 0 by omega) (show 0 < a+1 by omega)
  omega

-- C-h alone is more than half of the maximal residue slack for r<m.
theorem large_short_cap_strict (m k : Int) (hm : 3 <= m) (hk : 2 <= k) :
    m*(k-1) < 2*(m-1)*(k-1) := by
  have hp := Int.mul_pos (show 0 < m-2 by omega) (show 0 < k-1 by omega)
  have he : 2*(m-1)*(k-1)-m*(k-1)=(m-2)*(k-1) := by grind
  omega

-- The other candidate coefficient is also more than half the maximal slack.
theorem large_short_inner_strict (m r k : Int)
    (hk : 2 <= k) (hkr : k <= r) (hrm : r < m) :
    m*(k-1)*(m-r+k-2) < m*k*(m-r+k-3)+2*r := by
  have he : m*k*(m-r+k-3)+2*r-m*(k-1)*(m-r+k-2) = m*(m-r-2)+2*r := by grind
  by_cases hh : m-r=1
  · have hh' : m*(m-r-2)+2*r=m-2 := by grind
    omega
  · have hn := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= m-r-2 by omega)
    omega

-- For r<m, charge the omitted layer incidences of the sole remaining possible
-- loss. This is the scalar contradiction after summing the graph budgets.
theorem large_short_one_loss_impossible (m r k s : Int)
    (hk : 2 <= k) (hkr : k <= r) (hrm : r < m) (hs : s < k) :
    m*s-(m-1)*(k-1) < (m-r)*(m-1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show s <= k-1 by omega) (show 0 <= m by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 1 <= m-r by omega) (show 0 <= m-1 by omega)
  have he : m*(k-1)-(m-1)*(k-1)=k-1 := by grind
  rw [Int.one_mul] at h2
  omega

theorem small_short_one_loss_needs_full_slack (r a s : Int)
    (ha : 1 <= a) (har : a < r) (hs : s < a) : r*s < a*(r-1) := by
  have h := Int.mul_le_mul_of_nonneg_left (show s <= a-1 by omega) (show 0 <= r by omega)
  have he : a*(r-1)-r*(a-1)=r-a := by grind
  omega

-- Equality at a positive two-loss bound allows only a pair support.
theorem high_row_strict_for_larger_support (r a j : Int)
    (hr : 0 < r) (_ha : 2 < a) (hj : 1 < j) (hja : j < a) :
    2*r*(a+1) < (j+1)*r*(a+2-j) := by
  have he : (j+1)*r*(a+2-j)-2*r*(a+1)=r*(j-1)*(a-j) := by grind
  have hp := Int.mul_pos (Int.mul_pos hr (show 0 < j-1 by omega)) (show 0 < a-j by omega)
  omega

theorem two_high_pairs_exceed_budget (r a : Int) (ha : 2 < a) :
    r+(r+a) < 2*(r+a-1) := by omega

theorem majority_realization (h r m : Int) :
    (h+r+m)+(h+r-1)+2*h+(m-1)=2*(2*h+r+m-1) := by omega

theorem special_line_packing (h r : Int) :
    (h+r)*(h+1)*(h+1)=h*((h+r)*(h+2)+1)+r := by grind

#print axioms gamma_min_at_one
#print axioms large_short_cap_strict
#print axioms large_short_inner_strict
#print axioms large_short_one_loss_impossible
#print axioms small_short_one_loss_needs_full_slack
#print axioms high_row_strict_for_larger_support
#print axioms two_high_pairs_exceed_budget
#print axioms majority_realization
#print axioms special_line_packing

end SingleShortLoss36
