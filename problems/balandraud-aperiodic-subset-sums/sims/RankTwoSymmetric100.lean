import Std
namespace RankTwoSymmetric100
-- Three run counts at the weaker s >= 10 threshold.
theorem four_cosets (s a b h : Int)
    (hs : 10 ≤ s) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hsum : a + 2*b = 2*s+1) (hh : s+2 ≤ h)
    (hA : a < h) (hB : b < h) :
    min h (2*max a b-1) + 2*min h (a+b-1) + min h (2*b-1) > 2*a+4*b+1 := by
  omega

theorem split_radius (s a b r v h : Int)
    (hs : 10 ≤ s) (hr : 0 ≤ r) (_hb : 1 ≤ b)
    (ha : a = 2*r+1) (hsum : s = r+b)
    (_hv : 0 ≤ v) (hov : 3*v ≤ a+b+3)
    (hbal : a ≤ 3*b+3) (hn : s*(s+1) ≤ 2*h) :
    4*(v+b-1) < h ∧ 8*r < h := by
  have p : 0 ≤ (s-10)*s := Int.mul_nonneg (by omega) (by omega)
  rw [Int.sub_mul] at p
  rw [Int.mul_add, Int.mul_one] at hn
  omega

-- All lost slots are strictly costly at endpoint b0, and extra slots improve it.
theorem margin_decreasing (b b0 D t : Int)
    (hb : 1 ≤ b) (h0 : b ≤ b0) (hD : t ≤ D) :
    0 ≤ (b0-b)*(D-t-1+b+b0) := by
  exact Int.mul_nonneg (by omega) (by omega)

-- Endpoint margins at b0-1 and e=4, after expanding the exact polynomial.
theorem endpoint_positive (r : Int) (hr : 4 ≤ r) :
    0 < 2*r*r*r+r*r+32*r-23 ∧
    0 < 2*r*r*r+3*r*r+30*r-10 ∧
    0 < 2*r*r*r+3*r*r+21*r-16 ∧
    0 < 2*r*r*r+5*r*r+19*r-7 ∧
    0 < 2*r*r+17*r-4 ∧ 0 < 3*r*r+18*r+3 ∧
    0 < 4*r*r+8*r-1 ∧ 0 < 5*r*r+9*r+2 := by
  have h : 0 ≤ r*r := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (2*r)*r := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ ((2*r)*r)*r := Int.mul_nonneg h2 (by omega)
  have h4 : 0 ≤ (3*r)*r := Int.mul_nonneg (by omega) (by omega)
  have h5 : 0 ≤ (4*r)*r := Int.mul_nonneg (by omega) (by omega)
  have h6 : 0 ≤ (5*r)*r := Int.mul_nonneg (by omega) (by omega)
  omega

-- Two (or fewer) parity loss slots at e=2 always give positive margin.
theorem two_loss_positive (r : Int) (hr : 4 ≤ r) :
    0 < 8*r + 3*(2*r-1) ∧
    0 < r*r+7*r+2+3*(2*r) := by
  have h : 0 ≤ r*r := Int.mul_nonneg (by omega) (by omega)
  omega

-- Three distinct early loss radii with e=2 yield the sharp sum bound.
theorem three_loss_even (r d : Int) (hr : 4 ≤ r)
    (hd : -2*r*r-r+4+(2*r-1)*d ≤ 0) : d ≤ r := by
  by_cases h : d ≤ r
  · exact h
  · have z : (2*r-1)*(r+1) ≤ (2*r-1)*d := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    simp only [Int.mul_add, Int.sub_mul, Int.mul_one, Int.one_mul] at z
    simp only [Int.sub_mul, Int.neg_mul] at hd
    omega

theorem three_loss_odd (r d : Int) (hr : 4 ≤ r)
    (hd : -r*r-4*r+1+2*r*d ≤ 0) : 2*d ≤ r+3 := by
  by_cases h : 2*d ≤ r+3
  · exact h
  · have z : r*(r+4) ≤ r*(2*d) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    rw [Int.mul_add, ← Int.mul_assoc, Int.mul_comm r 2, Int.mul_comm r 4] at z
    simp only [Int.neg_mul] at hd
    omega

#print axioms four_cosets
#print axioms split_radius
#print axioms margin_decreasing
#print axioms endpoint_positive
#print axioms two_loss_positive
#print axioms three_loss_even
#print axioms three_loss_odd
end RankTwoSymmetric100
