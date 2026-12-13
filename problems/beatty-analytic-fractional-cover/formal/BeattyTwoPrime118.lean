import Std
namespace BeattyTwoPrime118

-- A pair of coordinates with fixed midpoint has exactly the available slack.
theorem pair_box (m z q : Rat) :
    (q <= m+z ∧ m+z <= 1-q ∧ q <= m-z ∧ m-z <= 1-q) ↔
    (-(m-q) <= z ∧ z <= m-q ∧ -(1-m-q) <= z ∧ z <= 1-m-q) := by grind

-- The alternative pair sum has complementary maximal margin.
theorem alternate_pair (delta m a : Rat) (hd : 0 <= delta) (hD : delta <= 1/2)
    (hm : 2*m=1-delta) (ha : 2*a=delta) :
    0 <= a ∧ a <= m ∧ a+m=1/2 := by grind

-- One quarter residue is invariant under every half-integer change of lift.
theorem odd_residue (p b n : Int) (hp : p % 2 = 1) (hb : b % 2 = 1) :
    (2*p+b*p-2*n) % 4 = 1 ∨ (2*p+b*p-2*n) % 4 = 3 := by
  have h : (p*b)%2=1 := by
    rw [Int.mul_emod, hp,hb]
    decide
  have h' : (b*p)%2=1 := by rwa [Int.mul_comm] at h
  omega

-- The small prime unit branches switch exactly at one-quarter.
theorem p3_unit (d : Rat) : d <= 1/6+d/3 ↔ d <= 1/4 := by grind

-- In the p=5 even-residue case the lower envelope has one switch.
theorem p5_even (d : Rat) : 3-d <= 14/5-d/5 ↔ 1/4 <= d := by grind

-- Two equal forbidden arcs: when M is even, normalized distance is 2*y.
theorem p3_even_grid_even (y : Rat) (_hy : 0 <= y) (_hu : y <= 1/4) :
    4*y+2*y <= 1 ↔ y <= 1/6 := by grind

theorem p3_even_grid_odd (y : Rat) (_hy : 0 <= y) (_hu : y <= 1/4) :
    4*y+(1/2-2*y) <= 1 := by grind

-- Odd L, congruence 1 or 3 modulo 4; the circular-distance branches.
theorem p3_odd_grid_one_left (z : Rat) (_hz : 0 <= z) (_hu : z <= 1/4) :
    2*z+(1/4-z) <= 1 := by grind

theorem p3_odd_grid_one_right (z : Rat) (_hz : 1/4 <= z) (_hu : z <= 1/2) :
    2*z+(z-1/4) <= 1 ↔ z <= 5/12 := by grind

theorem p3_odd_grid_three_left (z : Rat) (_hz : 0 <= z) (_hu : z <= 1/4) :
    2*z+(1/4+z) <= 1 := by grind

theorem p3_odd_grid_three_right (z : Rat) (_hz : 1/4 <= z) (_hu : z <= 1/2) :
    2*z+(3/4-z) <= 1 ↔ z <= 1/4 := by grind

#print axioms pair_box
#print axioms alternate_pair
#print axioms odd_residue
#print axioms p3_unit
#print axioms p5_even
#print axioms p3_even_grid_even
#print axioms p3_even_grid_odd
#print axioms p3_odd_grid_one_left
#print axioms p3_odd_grid_one_right
#print axioms p3_odd_grid_three_left
#print axioms p3_odd_grid_three_right
end BeattyTwoPrime118
