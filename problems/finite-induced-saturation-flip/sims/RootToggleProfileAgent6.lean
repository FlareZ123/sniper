import Std

namespace RootToggleProfileAgent6

/-- Cardinality decomposition for a root-containing row/column witness.
r counts P_u intersect P_v; b counts the part of P_u intersect R outside P_v.
The row has q - 2*k neighbors among the root's q selected columns. -/
theorem profile_overlap_bound
    (p_u p_v q k r b : Int)
    (hdecomp : p_u = q - 2 * k + r + b)
    (hspare : b <= q - 2 - p_v) :
    r >= p_u + p_v + 2 * k - 2 * q + 2 := by
  omega

/-- When the column profile fills the entire q-2-element remainder,
there is no spare part and the overlap identity is exact. -/
theorem boundary_overlap_exact
    (p_u q k r : Int)
    (hdecomp : p_u = q - 2 * k + r) :
    r = p_u - q + 2 * k := by
  omega

/-- A row endpoint contains all its common neighbors with the root. -/
theorem row_profile_lower_bound
    (p_u q k r b : Int)
    (hdecomp : p_u = q - 2 * k + r + b)
    (hr_nonneg : 0 <= r)
    (hb_nonneg : 0 <= b) :
    p_u >= q - 2 * k := by
  omega

def planeDot (a b x y : Int) : Int := (a * x + b * y) % 2

/-- Every nonzero difference vector in a binary plane changes exactly
two of the three nonzero linear forms. -/
theorem nonzero_plane_changes_two_masks
    (x y : Int)
    (hx0 : 0 <= x) (hx1 : x <= 1)
    (hy0 : 0 <= y) (hy1 : y <= 1)
    (hnz : x + y > 0) :
    planeDot 1 0 x y + planeDot 0 1 x y + planeDot 1 1 x y = 2 := by
  unfold planeDot
  omega

end RootToggleProfileAgent6
