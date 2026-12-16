import Std

namespace ProgressionPuncture51

-- Numerators of roots are measured in units of 1/(a+1).
theorem fractional_min_second (a b k : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hk : 2 ≤ k) : a+1 ≤ b+a*(k-1) := by
  have h : 0 ≤ a*(k-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem second_row_cancels (a b : Int) : b+a+1 = b+(a+1) := by omega

theorem fractional_max_below_cap (a b l : Int) (ha : 2 ≤ a)
    (hb : 1 ≤ b) (hl : 3 ≤ l) :
    b+(a+1)*(l-2) < (a+1)*(b+a*(l-1)-2) := by
  have h1 : 0 ≤ a*(b-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (a-2)*(l-1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ (a+1)*(l-2) := Int.mul_nonneg (by omega) (by omega)
  have h4 : 0 ≤ (a+1)*((a-1)*(l-1)-1) := Int.mul_nonneg (by omega) (by grind)
  grind

theorem top_integer_cap_present (a b l : Int) (ha : 2 ≤ a)
    (hb : 1 ≤ b) (hl : 3 ≤ l) : l-1 ≤ b+a*(l-1)-2 := by
  have h : 0 ≤ (a-2)*(l-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem other_rows_below_cap (a b l k : Int) (ha : 2 ≤ a)
    (hk : k ≤ l-2) : b+a*k-1 < b+a*(l-1)-2 := by
  have h : 0 ≤ a*(l-2-k) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem first_pair_nonnegative (q u v w : Int) (hq : 1 ≤ q)
    (hu : q ≤ u) (hv : q ≤ v) (hw : -q ≤ w) (_hw' : w ≤ 0) :
    0 ≤ u*v+q*w := by
  have h1 : 0 ≤ (u-q)*v := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ q*(v+w) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem first_pair_upper (K q u v w : Int) (hK : 0 ≤ K)
    (hq : 0 ≤ q) (hu : 0 ≤ u) (hv : 0 ≤ v) (hv' : v ≤ K)
    (hw : w ≤ 0) : u*v+q*w ≤ K*(u+v+q-w) := by
  have h1 : 0 ≤ u*(K-v) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ K*(v+q-w) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ q*(-w) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem b_growth_mean (l b a : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hl : 1 ≤ l) : 2*b+2+(a+1)*(l-1) ≤ 2*(2*b+a*(l-1)) := by
  have h : 0 ≤ (a-1)*(l-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem a_growth_mean (l b a : Int) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (hl : 3 ≤ l) :
    6*(a+2)*(2*b+a*(l-1)) ≥ (a+1)*(6*b+(2*a+3)*(2*l-1)+3) := by
  have h1 : 0 ≤ (a-2)*(a+3) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (a*(a+1)-6)*(l-2) := Int.mul_nonneg (by grind) (by omega)
  have h3 : 0 ≤ a*(b-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem degree_ratio_steep (l : Int) (hl : 36 ≤ l) :
    3*(l*l+l-2) ≤ 2*l*(2*l-3) := by
  have h : 0 ≤ l*(l-9) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem degree_ratio_unit (l D : Int) (hl : 36 ≤ l)
    (hD : 4*D ≤ l*l+8*l-8) : 2*D ≤ l*(l-1) := by
  have h : 0 ≤ l*(l-10) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Degree-two constructor estimates (all quantities cleared of denominators).
theorem two_row_binomial_ratio (K b : Int) (hK : 2 ≤ K)
    (hb : 3 ≤ b) (hb' : b ≤ K+1) :
    K*b*(b-1)+4*b*(b-1) ≤ K*(K+2)*(K+3) := by
  have h1 : 0 ≤ (K+1-b)*(K+b) := Int.mul_nonneg (by omega) (by omega)
  have h2 : b*(b-1) ≤ K*(K+1) := by grind
  have h3 : 0 ≤ (K+4)*(K*(K+1)-b*(b-1)) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem two_row_linear_budget (K b : Int) (hK : 2 ≤ K)
    (_hb : 3 ≤ b) (hb' : b ≤ K+1) :
    (K+4)*b ≤ (K+2)*(K+3) := by
  have h1 : 0 ≤ (K+4)*(K+1-b) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem two_row_constant_cost (K C : Int) (hK : 2 ≤ K) (hC : K+4 ≤ C) :
    2*C*(K+1)+2*K*K ≤ 4*C*K := by
  have h1 : 0 ≤ (K-1)*(C-K-4) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem two_row_small_bottom (K : Int) (hK : 1 ≤ K) :
    0 ≤ K*K-K+2 ∧
    K*K+5*K+4 = 2*(K+1)+(K*K-K+2)+4*K := by
  have h : 0 ≤ K*(K-1) := Int.mul_nonneg (by omega) (by omega)
  grind

end ProgressionPuncture51
