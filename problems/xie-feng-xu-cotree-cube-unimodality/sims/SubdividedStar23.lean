import Std

namespace SubdividedStar23

-- After factoring the positive leading binomial coefficient, the sign of
-- the j-th coefficient difference is the sign of G(h,d), d=h-j.
def N (h d : Int) : Int := -4*h^2 + 8*h*d - 3*d^2 - 4*h + 5*d
def A (h d : Int) : Int := 2*(5*d - 3*h - 3)*(d+1)

theorem N_forward_difference (h d : Int) :
    N h (d+1) - N h d = 8*h - 6*d + 2 := by
  unfold N
  grind

theorem A_forward_difference (h d : Int) :
    A h (d+1) - A h d = 2*(10*d - 3*h + 7) := by
  unfold A
  grind

theorem N_strictly_increasing_on_domain (h d : Int)
    (hh : 1 ≤ h) (hd : d < h) : N h d < N h (d+1) := by
  have hs := N_forward_difference h d
  have hp : 0 < 8*h - 6*d + 2 := by omega
  omega

theorem A_nonpositive_below_threshold (h d : Int)
    (hd0 : 0 ≤ d) (hd : 5*d ≤ 3*h+3) : A h d ≤ 0 := by
  unfold A
  have h1 : 0 ≤ d+1 := by omega
  have h2 : 5*d-3*h-3 ≤ 0 := by omega
  have h3 : 2*(5*d-3*h-3) ≤ 0 := by omega
  exact Int.mul_nonpos_of_nonpos_of_nonneg h3 h1

theorem A_positive_above_threshold (h d : Int)
    (hh : 1 ≤ h) (hd : 3*h+3+5 ≤ 5*d) : 0 < A h d := by
  unfold A
  have h1 : 0 < d+1 := by omega
  have h2 : 0 < 5*d-3*h-3 := by omega
  have h3 : 0 < 2*(5*d-3*h-3) := by omega
  exact Int.mul_pos h3 h1

#print axioms N_forward_difference
#print axioms A_forward_difference
#print axioms N_strictly_increasing_on_domain
#print axioms A_nonpositive_below_threshold
#print axioms A_positive_above_threshold

end SubdividedStar23
