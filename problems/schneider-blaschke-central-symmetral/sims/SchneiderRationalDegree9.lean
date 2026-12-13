import Std

namespace SchneiderRationalDegree9

def w (m e d r : Int) : Int := m*e+r*(d-e)
def lastEven (m : Int) : Int := 2*(m/2)

theorem lastEven_range (m : Int) (hm : 2 ≤ m) :
    2 ≤ lastEven m ∧ lastEven m ≤ m ∧ lastEven m % 2 = 0 := by
  unfold lastEven
  omega

theorem increasing (m e d r s : Int) (hd : e < d) (hrs : r < s) :
    w m e d r < w m e d s := by
  unfold w
  have h := Int.mul_lt_mul_of_pos_right hrs (show 0 < d-e by omega)
  omega

theorem decreasing (m e d r s : Int) (hd : d < e) (hrs : r < s) :
    w m e d s < w m e d r := by
  unfold w
  have h := Int.mul_lt_mul_of_pos_right hrs (show 0 < e-d by omega)
  have he : d-e = -(e-d) := by omega
  rw [he, Int.mul_neg, Int.mul_neg]
  omega

theorem larger_than_base (m e d r : Int) (hd : e < d) (hr : 0 < r) :
    m*e < w m e d r := by
  unfold w
  have h := Int.mul_pos hr (show 0 < d-e by omega)
  omega

theorem smaller_than_base (m e d r : Int) (hd : d < e) (hr : 0 < r) :
    w m e d r < m*e := by
  unfold w
  have h := Int.mul_neg_of_pos_of_neg hr (show d-e < 0 by omega)
  omega

theorem parity_degree (m e d r : Int) (he : e % 2 = 0) (hr : r % 2 = 0) :
    w m e d r % 2 = 0 := by
  unfold w
  rw [Int.add_emod, Int.mul_emod m e 2, Int.mul_emod r (d-e) 2, he, hr]
  simp

theorem nonzero_factor_odd_m (m e d r : Int) (hm : m % 2 = 1)
    (he : e % 2 = 0) (hr : r % 2 = 0) : m+w m e d r ≠ 0 := by
  have h := parity_degree m e d r he hr
  intro hzero
  have : (m+w m e d r) % 2 = 1 := by rw [Int.add_emod, hm,h]; decide
  omega

theorem nonzero_base_factor (m e : Int) (hm : 0 < m) (he : e % 2 = 0) :
    m+m*e ≠ 0 := by
  have h : e+1 ≠ 0 := by omega
  have h' := Int.mul_ne_zero (show m ≠ 0 by omega) h
  rw [Int.mul_add, Int.mul_one] at h'
  omega

theorem lastEven_even (m : Int) (hm : m % 2 = 0) : lastEven m = m := by
  unfold lastEven
  omega

theorem even_m_top (m e d : Int) (hm : m % 2 = 0) :
    w m e d (lastEven m) = m*d := by
  rw [lastEven_even m hm]
  unfold w
  rw [Int.mul_sub]
  omega

theorem nonzero_factor_even_m (m e d : Int) (hm : 0 < m) (hp : m % 2 = 0)
    (hd : d ≠ -1) : m+w m e d (lastEven m) ≠ 0 := by
  rw [even_m_top m e d hp]
  have h := Int.mul_ne_zero (show m ≠ 0 by omega) (show d+1 ≠ 0 by omega)
  rw [Int.mul_add, Int.mul_one] at h
  omega

theorem nonnegative_even_top (m e d r : Int) (hm : 0 < m) (he : 0 ≤ e)
    (hd : e < d) (hr : 0 < r) : 0 < m+w m e d r := by
  have h := larger_than_base m e d r hd hr
  have hb := Int.mul_nonneg (show 0 ≤ m by omega) he
  omega

-- Effective odd degree -1 after the degree-one Euler cancellation.
theorem degree_one_exception (m e r : Int) (he : 0 ≤ e) (hr : 0 < r) :
    w m e (-1) r < m*e := by
  apply smaller_than_base
  · omega
  · exact hr

theorem spectral_degree_no_exception (d : Int) : 3*d ≠ 1 ∧ 3*d ≠ -1 := by
  omega

theorem spectral_curvature_factor (s : Int) : 4+3*s ≠ 0 := by omega

def diffW (m e d d' r j : Int) : Int := w m e d r-j*(d-d')

theorem first_difference_unique (m e d d' r j : Int) (h : d' < d) (hj : 1 < j) :
    diffW m e d d' r j < diffW m e d d' r 1 := by
  unfold diffW
  have hh := Int.mul_lt_mul_of_pos_right hj (show 0 < d-d' by omega)
  omega

theorem compare_difference (m e d d' r s : Int)
    (hw : w m e d r < w m e d s) :
    diffW m e d d' r 1 < diffW m e d d' s 1 := by
  unfold diffW
  omega

#print axioms lastEven_range
#print axioms increasing
#print axioms decreasing
#print axioms parity_degree
#print axioms nonzero_factor_odd_m
#print axioms nonzero_base_factor
#print axioms nonzero_factor_even_m
#print axioms nonnegative_even_top
#print axioms degree_one_exception
#print axioms spectral_degree_no_exception
#print axioms spectral_curvature_factor
#print axioms first_difference_unique
#print axioms compare_difference

end SchneiderRationalDegree9
