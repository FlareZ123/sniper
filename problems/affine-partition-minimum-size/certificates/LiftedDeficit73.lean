import Std

/-! Arithmetic certificates for the weighted maximum principle, lifted
component deficit bound, and completion argument. The affine-geometric
hypotheses and counting reductions are proved in the companion manuscript. -/
namespace LiftedDeficit73

theorem radial_average (p d a m : Int) (hp : 1 ≤ p) (hd : 0 ≤ d)
    (ha : 1 ≤ a) (hm : (p+1)*m ≤ p*(d+a)) : m ≤ d+a-1 := by
  by_cases h : d+a ≤ m
  · have h1 := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ p+1 by omega)
    have he : (p+1)*(d+a) = p*(d+a)+d+a := by grind
    rw [he] at h1
    omega
  · omega

theorem newton_light_rows (p d a rho j : Int) (_hd : 0 ≤ d) (hdp : d ≤ p-2)
    (ha : d < a) (hap : a ≤ p-1) (_hr : 0 ≤ rho)
    (hj : j = p+rho-a) (hrow : p+rho ≤ d+a-1) :
    rho < j ∧ j < p ∧ j < p-d+rho := by omega

theorem heavy_row_count (p d rho k : Int) (hp : 1 ≤ p)
    (h : p*rho+p*k ≤ p*d) : k ≤ d-rho := by
  have he : p*rho+p*k = p*(rho+k) := by grind
  rw [he] at h
  by_cases hbad : d < rho+k
  · have hlt := Int.mul_lt_mul_of_pos_left hbad (show 0 < p by omega)
    omega
  · omega

theorem completion_preserves_budget (p d M : Int) (hp : 1 ≤ p)
    (h : M+p*d ≤ p*p-p) : M+1+p*(d-1) ≤ p*p-p := by
  have he : M+1+p*(d-1) = M+p*d+1-p := by grind
  omega

theorem support_upper (p h M N : Int)
    (hM : M ≤ p*(h-1)) (hN : N = M+p-h) : N ≤ h*(p-1) := by
  have he : p*(h-1)+p-h = h*(p-1) := by grind
  omega

-- Stronger form: a line-free lifted component of support N <= p*h
-- already contradicts the incidence and degree constraints.
theorem cauchy_n_small (p h n : Int)
    (hh : 1 ≤ h) (hp : 2*h+1 ≤ p) (hc : p*n ≤ h*(p+n-1)) : n < 2*h := by
  have he : h*(p+n-1) = h*(p-1)+h*n := by grind
  have he2 : (p-h)*n = p*n-h*n := by grind
  have hC : (p-h)*n ≤ h*(p-1) := by omega
  by_cases hbad : 2*h ≤ n
  · have h1 := Int.mul_le_mul_of_nonneg_left hbad (show 0 ≤ p-h by omega)
    have h2 := Int.mul_lt_mul_of_pos_left (show p-1 < 2*(p-h) by omega) (show 0 < h by omega)
    have he3 : (p-h)*(2*h) = h*(2*(p-h)) := by grind
    omega
  · omega

theorem max_weight_bound (p h n W M : Int) (hn : 0 ≤ n)
    (_hh : h ≤ n) (hn2 : n < 2*h)
    (hM : M ≤ n*W) (hneigh : p < 2*W → M ≤ h*(p-W)+(n-h)*W) : 2*M ≤ p*n := by
  by_cases hw : 2*W ≤ p
  · have hm := Int.mul_le_mul_of_nonneg_left hw hn
    have he : n*(2*W) = 2*(n*W) := by grind
    rw [he, Int.mul_comm n p] at hm
    omega
  · have hm := hneigh (by omega)
    have hpos := Int.mul_nonneg (show 0 ≤ 2*h-n by omega) (show 0 ≤ 2*W-p by omega)
    have he : (2*h-n)*(2*W-p) = p*n-2*(h*(p-W)+(n-h)*W) := by grind
    omega

theorem union_gap (p h n : Int) (hh : 2 ≤ h) (hp : 2*h+1 ≤ p)
    (hn : h+1 ≤ n) (hn2 : n ≤ 2*h-1) : 2*(p-h) < n*(p-n+1) := by
  have hm := Int.mul_le_mul_of_nonneg_right hn (show 0 ≤ p-2*h+2 by omega)
  have hm2 := Int.mul_le_mul_of_nonneg_left (show p-2*h+2 ≤ p-n+1 by omega) (show 0 ≤ n by omega)
  have he : (h+1)*(p-2*h+2)-2*(p-h) = (h-1)*(p-2*h)+2 := by grind
  have hpos := Int.mul_nonneg (show 0 ≤ h-1 by omega) (show 0 ≤ p-2*h by omega)
  omega

theorem line_free_contradiction (p h n M N W : Int)
    (hh : 1 ≤ h) (hp : 2*h+1 ≤ p) (hn : h+1 ≤ n)
    (hNu : N ≤ p*h) (hN : N = M+p-h)
    (hc : p*p*n ≤ N*(p+n-1))
    (hw : M ≤ n*W)
    (hneigh : p < 2*W → M ≤ h*(p-W)+(n-h)*W)
    (hunion : 2*p*n-n*(n-1) ≤ 2*N) : False := by
  have hC := Int.mul_le_mul_of_nonneg_right hNu (show 0 ≤ p+n-1 by omega)
  have heC : p*h*(p+n-1) = p*(h*(p+n-1)) := by grind
  have heC' : p*p*n = p*(p*n) := by grind
  have hC' : p*n ≤ h*(p+n-1) := by
    by_cases hbad : h*(p+n-1) < p*n
    · have hlt := Int.mul_lt_mul_of_pos_left hbad (show 0 < p by omega)
      omega
    · omega
  have hn2 := cauchy_n_small p h n hh hp hC'
  have hh2 : 2 ≤ h := by omega
  have hMw := max_weight_bound p h n W M (by omega) (by omega) hn2 hw hneigh
  have hgap := union_gap p h n hh2 hp hn (by omega)
  have he : n*(p-n+1) = p*n-n*(n-1) := by grind
  have he2 : 2*p*n = 2*(p*n) := by grind
  omega

-- At the equality budget, a line-free hard component with deficit T and
-- any other regular component cannot both fit in the hole set.
theorem hard_and_regular (p ell T N1 N2 : Int)
    (hp : 2 ≤ p) (hb : ell+T ≤ 2*p-1)
    (h1 : p*(p-T)+1 ≤ N1) (h2 : p*p-p+1 ≤ N2)
    (hn : N1+N2 ≤ p*ell) : False := by
  have hm := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ p by omega)
  have he1 : p*(p-T) = p*p-p*T := by grind
  have he2 : p*(ell+T) = p*ell+p*T := by grind
  have he3 : p*(2*p-1) = 2*(p*p)-p := by grind
  omega

theorem at_most_one_residue (p T d1 d2 : Int)
    (hT : T ≤ p-1) (hd : d1+d2 ≤ T) (h1 : p ≤ 2*d1) (h2 : p ≤ 2*d2) : False := by omega

theorem tail_line_gap (p T d r : Int) (hT : T ≤ p-1) (hr : r = T-d) : d < p-r := by omega

theorem two_deficient_components (p ell T d1 d2 N1 N2 : Int)
    (hp : 2 ≤ p) (hT0 : 0 ≤ T) (hb : ell+T ≤ 2*p-2) (hd : d1+d2 ≤ T)
    (h1 : p*p-p+1-(p-1)*d1 ≤ N1) (h2 : p*p-p+1-(p-1)*d2 ≤ N2)
    (hn : N1+N2 ≤ p*ell) : False := by
  have hm := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ p-1 by omega)
  have hb' := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ p by omega)
  have he1 : (p-1)*(d1+d2) = (p-1)*d1+(p-1)*d2 := by grind
  have he2 : p*(ell+T) = p*ell+p*T := by grind
  have he3 : p*(2*p-2) = 2*(p*p)-2*p := by grind
  have he4 : (p-1)*T = p*T-T := by grind
  omega

#print axioms radial_average
#print axioms newton_light_rows
#print axioms heavy_row_count
#print axioms completion_preserves_budget
#print axioms support_upper
#print axioms cauchy_n_small
#print axioms max_weight_bound
#print axioms union_gap
#print axioms line_free_contradiction
#print axioms hard_and_regular
#print axioms at_most_one_residue
#print axioms tail_line_gap
#print axioms two_deficient_components
end LiftedDeficit73
