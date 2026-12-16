import Std

namespace PlanarHardy93

-- All numbers here are rational/integer algebra. The analytic theorem uses real
-- parameters; these declarations do not formalize the analytic inequalities.

def invMid (a s : Rat) : Rat := a + s / 2
def mu (m s : Rat) : Rat := m - s / 2
def alpha (m s : Rat) : Rat := s - m

theorem midpoint_identity (a s : Rat) : 2 * invMid a s = (a + s) + a := by
  unfold invMid
  grind

theorem weighted_identity (a s m : Rat) : invMid a s + mu m s = m + a := by
  unfold invMid mu
  grind

theorem gain_identity (m s : Rat) : alpha m s + mu m s = s / 2 := by
  unfold alpha mu
  grind

theorem target_identity (m s a : Rat) : (m - s) + (s + a) = m + a := by
  grind

theorem admissible_parameters (a s m : Rat)
    (ha : 0 < a) (ha1 : a < 1) (hs : 0 < s)
    (hm : s < m) (hm1 : m ≤ s+1) :
    0 < invMid a s ∧ 0 < mu m s ∧ -1 ≤ alpha m s ∧
      alpha m s < 0 ∧ 0 < alpha m s + mu m s ∧
      a < invMid a s ∧ invMid a s < a+s ∧
      m < m+a ∧ m+a < m+1 := by
  unfold invMid mu alpha
  grind

theorem absorption (X Y C T : Rat) (hX : 0 < X)
    (h : X * X ≤ C * T * X * Y) : X ≤ C * T * Y := by
  apply Rat.le_of_mul_le_mul_right (c := X) _ hX
  have e : C * T * X * Y = (C * T * Y) * X := by grind
  rwa [e] at h

-- The exact rational Cayley numerator identity, for w=x+iy.
def denom (x y : Rat) : Rat := x*x + (y+1)*(y+1)
def num (x y : Rat) : Rat := x*x + (y-1)*(y-1)
theorem cayley_numerator (x y : Rat) : denom x y - num x y = 4*y := by
  unfold denom num
  grind

theorem rat_square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    have e : (-x)*(-x) = x*x := by grind
    rwa [e] at hp

theorem two_chart_cover (x y : Rat) :
    2 ≤ ((1-x)*(1-x)+y*y) + ((1+x)*(1+x)+y*y) := by
  have hx := rat_square_nonneg x
  have hy := rat_square_nonneg y
  grind

theorem one_chart_cover (x y : Rat) :
    1 ≤ (1-x)*(1-x)+y*y ∨ 1 ≤ (1+x)*(1+x)+y*y := by
  have h := two_chart_cover x y
  grind

theorem degree_budget (m n L : Nat) (hn : 1 ≤ n) :
    m*n+L ≤ (m+L)*n := by
  rw [Nat.add_mul]
  have h := Nat.mul_le_mul_left L hn
  simp at h
  omega

#print axioms midpoint_identity
#print axioms weighted_identity
#print axioms gain_identity
#print axioms target_identity
#print axioms admissible_parameters
#print axioms absorption
#print axioms cayley_numerator
#print axioms rat_square_nonneg
#print axioms two_chart_cover
#print axioms one_chart_cover
#print axioms degree_budget
end PlanarHardy93
