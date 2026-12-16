import Std
/-! Arithmetic and monomial-count checks for weighted planar row compression.
    The manuscript supplies the real cone and algebraic-geometric arguments. -/
namespace WeightedPlanarRowCompression35

theorem action_bound (g : Nat) (hg : g <= 2) : 3*g+3 <= 9 := by omega

theorem rank_cap (r g : Nat) (hg : g <= 2)
    (h : r*(r+1) <= 2*(6+(3*g+3)+1)) : r <= 5 := by
  apply Nat.le_of_not_gt
  intro hn
  have h6 : 6 <= r := by omega
  have h7 : 7 <= r+1 := by omega
  have h42 : 42 <= r*(r+1) :=
    Nat.le_trans (Nat.mul_le_mul_right 7 h6) (Nat.mul_le_mul_left r h7)
  omega

theorem rank_cap_three_groups (r g : Nat) (hg : g <= 3)
    (h : r*(r+1) <= 2*(6+(3*g+3)+1)) : r <= 5 := by
  apply Nat.le_of_not_gt
  intro hn
  have h6 : 6 <= r := by omega
  have h7 : 7 <= r+1 := by omega
  have h42 : 42 <= r*(r+1) :=
    Nat.le_trans (Nat.mul_le_mul_right 7 h6) (Nat.mul_le_mul_left r h7)
  omega

-- Pullbacks of degree-four ternary monomials under (p^2,pq,q^2).
def octicPowers : List Nat := ((List.range 5).flatMap fun j =>
  (List.range (5-j)).map fun k => j+2*k).eraseDups

theorem conic_octic_dimension : octicPowers.length = 9 := by decide +kernel

theorem conic_restricted_dimension (g : Nat) (hg : g <= 2) :
    3*g+3-1 < octicPowers.length := by
  rw [conic_octic_dimension]
  omega

theorem two_lines_dimension : 15-6 = (9 : Nat) := by decide

theorem octic_boundary (k : Nat) (h : 2*k <= 8) : k <= 4 := by omega

theorem two_lines_boundary (a b : Nat) (ha : a <= 2) (hb : b <= 2) : a+b <= 4 := by omega

theorem line_plus_point_boundary (a b : Nat) (ha : a <= 3) (hb : b <= 1) : a+b <= 4 := by omega

theorem rank_product (m k : Nat) (hm : 1 <= m) (hm' : m <= 5) (hk : k <= 4) :
    k+3*(m-1) <= 16 := by omega

theorem rank_three_group_residual (m k : Nat) (hm : 1 <= m) (hm' : m <= 5) (hk : k <= 5) :
    k+3*(m-1) <= 17 := by omega

end WeightedPlanarRowCompression35
#print axioms WeightedPlanarRowCompression35.rank_cap
#print axioms WeightedPlanarRowCompression35.conic_octic_dimension
#print axioms WeightedPlanarRowCompression35.rank_product
