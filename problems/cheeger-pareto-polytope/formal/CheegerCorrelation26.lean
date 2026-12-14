import Std
set_option warningAsError true
namespace CheegerCorrelation26
theorem rectangle_identity (a b c d x y z w K : Int) :
    let F00 := K+x+z-2*a
    let F01 := K+x+w-2*b
    let F10 := K+y+z-2*c
    let F11 := K+y+w-2*d
    F00 + F11 - F01 - F10 = -2*(a-b-c+d) := by
  dsimp
  omega
theorem correlated_gain (F00 F01 F10 F11 Delta : Int)
    (h : F00+F11-F01-F10 = -2*Delta) :
    F00+F01+F10+F11 - 2*min (F00+F11) (F01+F10) = 2*(Int.natAbs Delta : Int) := by
  omega
theorem odd_low_bounds (t k d : Int)
    (h1 : k + d >= 2*t+1) (h2 : k >= d+1) :
    k >= t+1 ∧ t-(k-t-1) <= d ∧ d <= t+(k-t-1) := by
  omega
theorem odd_high_bounds (t k d : Int)
    (h1 : k+d >= 4*t+1) (h2 : k >= d-(2*t+1)) :
    k >= t ∧ 3*t+1-(k-t) <= d ∧ d <= 3*t+1+(k-t) := by
  omega
theorem tight_low_equal (t d : Int) (h1 : t+1+d >= 2*t+1)
    (h2 : t+1 >= d+1) : d=t := by omega
theorem tight_high_equal (t d : Int) (h1 : t+d >= 4*t+1)
    (h2 : t >= d-(2*t+1)) : d=3*t+1 := by omega
theorem two_tight_low_contradiction (t boundary : Int)
    (hdeg : boundary <= 2*(t+1)) (hswap : boundary >= 4+2*t) : False := by
  omega
theorem odd_cell_excess (t L ell U D : Int) (ht : 1 <= t)
    (hell : 0 <= ell) (hU : U >= L-ell) (hD : D=L+U-2*t)
    (hbal : (2*t+1)*(2*t-L) <= U) : D >= 2*t-ell := by
  by_cases h : L >= 2*t
  · omega
  · have hpos : 1 <= 2*t-L := by omega
    have hmul : 2*t+1 <= (2*t+1)*(2*t-L) := by
      simpa using Int.mul_le_mul_of_nonneg_left hpos (show 0 <= 2*t+1 by omega)
    have heq : (2*t+1)*(2*t-L) = (2*t)*(2*t-L)+(2*t-L) := by
      rw [Int.add_mul]
      simp
    have hmul2 : 2*t <= (2*t)*(2*t-L) := by
      simpa using Int.mul_le_mul_of_nonneg_left hpos (show 0 <= 2*t by omega)
    omega
theorem odd_six_cell_excess (t D1 D2 D3 D4 D5 D6 l1 l2 l3 l4 l5 l6 : Int)
    (h1 : D1 >= 2*t-l1) (h2 : D2 >= 2*t-l2)
    (h3 : D3 >= 2*t-l3) (h4 : D4 >= 2*t-l4)
    (h5 : D5 >= 2*t-l5) (h6 : D6 >= 2*t-l6)
    (hpack : l1+l2+l3+l4+l5+l6 <= 4) :
    D1+D2+D3+D4+D5+D6 >= 12*t-4 := by omega
#print axioms rectangle_identity
#print axioms correlated_gain
#print axioms odd_low_bounds
#print axioms odd_high_bounds
#print axioms tight_low_equal
#print axioms tight_high_equal
#print axioms two_tight_low_contradiction
#print axioms odd_cell_excess
#print axioms odd_six_cell_excess
end CheegerCorrelation26
