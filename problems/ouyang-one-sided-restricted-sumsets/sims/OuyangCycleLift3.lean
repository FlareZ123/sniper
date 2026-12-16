import Std
set_option maxHeartbeats 0
namespace OuyangCycleLift3

theorem exact_golden (a b : Int) (hb : 4 <= b) (_ha : 0 <= a)
    (hc : a <= 2*b-3)
    (h : b*a*a <= a*(b*b+b-2)+b*b*(b-2)) : a*a < a*b+b*b := by
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 <= b-2 by omega)
  have h2 := Int.mul_nonneg (show 0 <= b-4 by omega) (show 0 <= 7 by omega)
  by_cases hh : a*a < a*b+b*b
  · exact hh
  · have h3 := Int.mul_le_mul_of_nonneg_left (show a*b+b*b <= a*a by omega) (show 0 <= b by omega)
    grind

theorem golden_ratio_five_thirds (a b : Int) (ha : 0 <= a) (hb : 1 <= b)
    (h : a*a < a*b+b*b) : 3*(a+1) < 5*(b+1) := by
  by_cases hh : 3*(a+1) < 5*(b+1)
  · exact hh
  · have h1 := Int.mul_nonneg ha (show 0 <= 3*a-5*b by omega)
    have h2 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= 3*a-5*b by omega)
    have h3 : 0 <= b*b := Int.mul_nonneg (by omega) (by omega)
    grind

theorem empty_inclusion_density (m n c p : Int) (hn : 5 <= n) (_hm : n <= m)
    (hcap : m <= 2*n-4) (hp : 6*n <= p) (hpc : p=m+c+n-4)
    (h : (m-n+1)*(c-n+1) <= (n-1)*(n-3)) : 2*m < 3*n := by
  by_cases hh : 2*m < 3*n
  · exact hh
  · have h1 := Int.mul_le_mul_of_nonneg_right (show n+2 <= 2*(m-n+1) by omega) (show 0 <= c-n+1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show 2*n+9 <= c-n+1 by omega) (show 0 <= n+2 by omega)
    grind

theorem no_four_independent (n m : Int) (h : m <= 2*n-4) : m+n-4 < 3*n := by omega

theorem short_induced_cycle (n m l : Int) (hn : 5 <= n) (hm : 2*m < 3*n+8)
    (h : (l-1)*n <= 2*(m+n-4)) : l <= 5 := by
  by_cases hh : l <= 5
  · exact hh
  · have h1 := Int.mul_le_mul_of_nonneg_right (show 5 <= l-1 by omega) (show 0 <= n by omega)
    grind

theorem no_six_cycle (n m z e : Int) (hcap : 3*m < 5*n)
    (hzlo : z >= m-n+e-2) (hzhi : z <= 2*(m-n-3))
    (helo : e >= 4*n-2*m+8) : False := by omega

theorem pollard_difference_cap (b d : Int) (hb : 1 <= b)
    (h : b+b*d <= 4*b*b) : d <= 4*b-1 := by
  by_cases hh : d <= 4*b-1
  · exact hh
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 4*b <= d by omega) (show 0 <= b by omega)
    grind

theorem dimension_lower_bound (n d : Int) (hd : 3 <= d) (hn : d <= n-1) :
    8*n-12 <= 2*(d+1)*n-d*(d+1) := by
  have h := Int.mul_nonneg (show 0 <= d-3 by omega) (show 0 <= 2*n-d-4 by omega)
  grind

theorem doubling_nine (m n : Int) (hm : n <= m) (hm2 : m <= 2*n) (hn : 0 <= n) :
    (m+2*n)*(m+2*n) <= 9*m*n := by
  have h := Int.mul_nonneg (show 0 <= m-n by omega) (show 0 <= 4*n-m by omega)
  grind

theorem exponent_dominates (k : Nat) : 6*(k+5) <= 25*2^(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+2=k+2+1 by omega, Nat.pow_succ]
    omega

#print axioms exact_golden
#print axioms golden_ratio_five_thirds
#print axioms empty_inclusion_density
#print axioms no_four_independent
#print axioms short_induced_cycle
#print axioms no_six_cycle
#print axioms pollard_difference_cap
#print axioms dimension_lower_bound
#print axioms doubling_nine
#print axioms exponent_dominates
end OuyangCycleLift3
