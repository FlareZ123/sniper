import Std
namespace PackedSupport53

-- Consecutive binomial-weight ratios increase strictly in the adjacency index.
theorem weight_ratio_difference (L m r t : Int) :
    (L+m-t+1)*(m-r+1) - (L+m-r+1)*(m-t+1) = L*(t-r) := by grind

theorem weight_ratio_order (L m r t : Int) (hL : 0 < L) (hrt : r < t) :
    (L+m-r+1)*(m-t+1) < (L+m-t+1)*(m-r+1) := by
  have h := weight_ratio_difference L m r t
  have hp := Int.mul_pos hL (b := t-r) (by omega)
  omega

-- Shared-branch q^2 coefficient: P_i=1+i q+i^2 q^2+...
theorem shared_quadratic_gap (i j : Int) :
    i*i+j*j+i*j - ((i+1)*(i+1)+(j-1)*(j-1)+(i+1)*(j-1)) = j-i-1 := by grind

-- Non-adjacent split gap is the telescoping quadratic statistic.
theorem split_gap (s a c : Int) :
    a*a+(s-a)*(s-a)+a*(s-a) - (c*c+(s-c)*(s-c)+c*(s-c)) =
      (c-a)*(s-a-c) := by grind
theorem split_gap_pos (s a c : Int) (hac : a < c) (hcs : 2*c <= s) :
    0 < (c-a)*(s-a-c) := Int.mul_pos (by omega) (by omega)

-- Common-root interval and residual degree after the binomial transform.
theorem residual_degree (s h : Int) :
    (2*s+h-5)-(h+1) = 2*s-6 := by omega
theorem residual_rising_length (s h j : Int) :
    (2*s+h-j)-(h+7)+1 = (2*s-6)-j := by omega

-- Three designated bad lowers require strictly more than the minimal pair support.
theorem triple_support_budget (s h k : Int) (hs : 2 <= s) :
    2*s+h+k-3 < 3*s+h+k-4 := by omega

#print axioms weight_ratio_difference
#print axioms weight_ratio_order
#print axioms shared_quadratic_gap
#print axioms split_gap
#print axioms split_gap_pos
#print axioms residual_degree
#print axioms residual_rising_length
#print axioms triple_support_budget
end PackedSupport53
