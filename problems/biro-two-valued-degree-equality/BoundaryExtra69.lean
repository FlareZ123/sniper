import Std

namespace BoundaryExtra69

def A (r : Int) : Int := -2*r*r*r + 5*r*r - 2*r - 4
def B (r : Int) : Int := 2*r*r*r - 9*r*r + 6*r + 11

theorem top_three_elimination (r : Int) :
  4*(r-1)*(r-1)*(2*r-5) - (r-2)*(8*(r-1)*(r-1)+r*(2*r-5)) = A r := by
  unfold A
  grind

theorem top_four_elimination (r : Int) :
  4*(r-1)*(r-1)*(2*r-5)*(2*r-7) -
    (r-3)*(16*(r-1)*(r-1)*(r-2)+4*r*(r-1)*(2*r-7)) = -4*(r-1)*B r := by
  unfold B
  grind

theorem numerator_A (r : Int) : 729*A r + 2972 = (9*r-4)*(-162*r*r + 333*r - 14) := by
  unfold A
  grind

theorem numerator_B (r : Int) : 729*B r - 8795 = (9*r-4)*(162*r*r - 657*r + 194) := by
  unfold B
  grind

theorem no_simultaneous_numerators (p r : Int) (hp : p = 9*r-4) (hpos : 1<p)
    (ha : p ∣ A r) (hb : p ∣ B r) : False := by
  have h1 : p ∣ 729*A r := Int.dvd_mul_of_dvd_right ha
  have h2 : p ∣ 729*B r := Int.dvd_mul_of_dvd_right hb
  have h3 : p ∣ 729*A r + 2972 := by rw [numerator_A, ← hp]; exact Int.dvd_mul_right _ _
  have h4 : p ∣ 729*B r - 8795 := by rw [numerator_B, ← hp]; exact Int.dvd_mul_right _ _
  have h5 := Int.dvd_sub h3 h1
  have h6 := Int.dvd_sub h2 h4
  have eq5 : 729*A r + 2972 - 729*A r = 2972 := by grind
  rw [eq5] at h5
  have h7 : p ∣ 2972 := h5
  have eq6 : 729*B r - (729*B r - 8795) = 8795 := by grind
  rw [eq6] at h6
  have h8 : p ∣ 8795 := h6
  have h9 : p ∣ 1163*2972 := Int.dvd_mul_of_dvd_right h7
  have h10 : p ∣ 393*8795 := Int.dvd_mul_of_dvd_right h8
  have h11 : p ∣ 1 := by
    have H := Int.dvd_sub h9 h10
    have e : (1163: Int)*2972 - 393*8795 = 1 := by decide
    rw [e] at H
    exact H
  have h12 := Int.eq_one_of_dvd_one (by omega : 0 ≤ p) h11
  omega

theorem p23_residual_nonzero : (265 : Int) % 23 != 0 := by decide

#print axioms top_three_elimination
#print axioms top_four_elimination
#print axioms numerator_A
#print axioms numerator_B
#print axioms no_simultaneous_numerators
#print axioms p23_residual_nonzero

end BoundaryExtra69
