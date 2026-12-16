import Std

namespace ReflectionAxis22

-- A positive-length projection interval can contain a charged vertex
-- coordinate for at most one fixed face when interiors are disjoint.
theorem charge_unique {l1 u1 l2 u2 z : Int}
    (h1 : l1 < z ∧ z < u1) (h2 : l2 < z ∧ z < u2)
    (disjoint : u1 ≤ l2 ∨ u2 ≤ l1) : False := by omega

-- True lattice corners have angles 60 or 120 degrees (units of 60).
-- Without a second true corner, through-sides cannot fill the remainder.
theorem interior_angle_charge (angle k : Nat)
    (h : angle = 1 ∨ angle = 2) : angle + 3*k ≠ 6 := by omega

theorem boundary_angle_charge (angle k : Nat)
    (h : angle = 1 ∨ angle = 2) : angle + 3*k ≠ 3 := by omega

-- If more than half of the bound is not explained by moved faces,
-- the divisor-controlled quadrilateral/triangle population dominates.
theorem sparse_moved_count (r m d b : Nat)
    (h : r ≤ 7*m + 6 + 3*(d*b)) (sparse : 14*m < r) :
    r ≤ 12 + 6*(d*b) := by omega

-- Squared cap area identity (twice coordinate area).
theorem cap_square (n x : Int) :
    (n-x)*(3*n-x) = (2*n-x)*(2*n-x)-n*n := by grind

-- Common area closeness: for an outermost cap comprising one tile.
theorem cap_residual (n z r k lo hi : Int)
    (hk : k = z*z-n*n) (hlo : lo ≤ r*k-6*n*n)
    (hhi : r*k-6*n*n ≤ hi) :
    lo ≤ r*z*z-(r+6)*n*n ∧ r*z*z-(r+6)*n*n ≤ hi := by
  have eq : r*k-6*n*n = r*z*z-(r+6)*n*n := by grind
  omega

-- Identity comparing two approximations to the same quadratic slope;
-- no irrational square-root arithmetic is needed for this identity.
theorem compare_caps (n z n0 z0 r : Int) :
    r*(z*n0-z0*n)*(z*n0+z0*n) =
      (r*z*z-(r+6)*n*n)*n0*n0 -
      (r*z0*z0-(r+6)*n0*n0)*n*n := by grind

#print axioms charge_unique
#print axioms interior_angle_charge
#print axioms boundary_angle_charge
#print axioms sparse_moved_count
#print axioms cap_square
#print axioms cap_residual
#print axioms compare_caps
end ReflectionAxis22
