import Std

namespace ThinCoreDensity4

-- W=9*S/r, where S is the total number of leaves outside the core.
-- Multiplication by r^2 is cleared in this scalar corner-area gate.
theorem corner_gate (r S : Int) (hS : 1 <= S)
    (hr : 100000*S*S <= r) : 576*81*S*S < 3*r := by
  have hpos : 0 < S*S := Int.mul_pos (by omega) (by omega)
  grind

theorem small_width_gate (r S : Int) (hS : 1 <= S)
    (hr : 100000*S*S <= r) : 12*9*S < r := by
  have hsq := Int.mul_le_mul_of_nonneg_left hS (show 0<=S by omega)
  rw [Int.mul_one] at hsq
  grind

-- Cancellation of the large child's area discrepancy gives S^2,
-- not r^2, in its radial energy term.
theorem radial_budget (r S : Int) (hS : 0 <= S) (h : 12*S <= r) :
    r*S+12*S*S <= 2*r*S := by
  have h1 := Int.mul_le_mul_of_nonneg_right h hS
  grind

-- On multiplying the gap variation inequality by r, the r factor
-- in the vertex displacement cancels the 1/r corner width.
-- t may be ceil(sqrt S); all quantities here are nonnegative,
-- and the two real estimates are represented after clearing denominators.
theorem gap_cancellation (r S t E c k gap delta : Int)
    (hr : 0<r) (hS : 0<=S) (ht : 1<=t)
    (hE : 0<=E) (hc : 0<=c) (hk : 0<=k)
    (hgap : r*gap <= 2*r*S*E + 9*c*S*delta)
    (hdelta : delta <= k*r*t*E) :
    gap <= (2+9*c*k)*S*t*E := by
  have hCoeff : 0<=9*c*S := Int.mul_nonneg (Int.mul_nonneg (by omega) hc) hS
  have h1 := Int.mul_le_mul_of_nonneg_left hdelta hCoeff
  have h2 := Int.mul_le_mul_of_nonneg_right ht (show 0<=2*r*S*E by
    exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hS) hE)
  rw [Int.one_mul] at h2
  have h3 : r*gap <= r*((2+9*c*k)*S*t*E) := by grind
  by_cases hn : gap <= (2+9*c*k)*S*t*E
  · exact hn
  · have hlt : (2+9*c*k)*S*t*E < gap := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt hr
    omega

-- Two distinct rational support gaps with denominators p,q have
-- nonzero integral cross-determinant.  A positive numerator gives
-- a separation at least 1/(4X^2) when p,q<=2X.
theorem farey_separation (a b p q X : Int)
    (_hp : 0<p) (hq : 0<q) (hX : 0<X)
    (hpX : p<=2*X) (hqX : q<=2*X)
    (hcross : a*q < b*p) :
    p*q <= (4*X*X)*(b*p-a*q) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hpX (show 0<=q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hqX (show 0<=2*X by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (show 1<=b*p-a*q by omega)
    (show 0<=4*X*X by exact Int.mul_nonneg (by omega) (by omega))
  grind

#print axioms corner_gate
#print axioms small_width_gate
#print axioms radial_budget
#print axioms gap_cancellation
#print axioms farey_separation
end ThinCoreDensity4
