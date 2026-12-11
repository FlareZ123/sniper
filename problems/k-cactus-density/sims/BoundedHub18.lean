import Lean

namespace BoundedHub18

-- Twice the component edge bound; the only nonlinear step is the
-- nonnegative product (s-1)(2D-s).
theorem component_capacity (s D a e : Int)
    (hs : 1 <= s) (hD : s <= 2*D)
    (ha : a <= D+s) (he : 2*e <= s*(s-1)) :
    2*(a+e) <= 2*s*(D+1) := by
  have p := Int.mul_nonneg (show 0 <= s-1 by omega) (show 0 <= 2*D-s by omega)
  grind

-- For 3 <= s <= D, the deficit from the independent-hub budget
-- is at least D.  The 2 factor clears the binomial denominator.
theorem component_loss_small (s D : Int) (hs : 3 <= s) (h : s <= D) :
    2*D <= 2*s*(D+1) - (2*(D+s)+s*(s-1)) := by
  have h1 : 0 <= s-3 := by omega
  have h2 : 0 <= 2*D-s-3 := by omega
  have p := Int.mul_nonneg h1 (show 0 <= 2*D-s-1 by omega)
  grind

-- For D <= s <= 2D, use the sharper attachment bound a <= 2D.
theorem component_loss_large (s D : Int) (hs : 3 <= s) (h : s <= 2*D) :
    2*D <= 2*s*(D+1) - (4*D+s*(s-1)) := by
  have p := Int.mul_nonneg (show 0 <= s-3 by omega) (show 0 <= 2*D-s by omega)
  grind

-- If a two-vertex peripheral component has all terminals doubled,
-- D=2z-2 and its internal edge lies on z(z-1)>D excursions.
theorem double_terminal_obstruction (z : Int) (h : 3 <= z) :
    2*z-2 < z*(z-1) := by
  have p := Int.mul_nonneg (show 0 <= z-3 by omega) (show 0 <= z-1 by omega)
  grind

-- Exact Q2 transfer margin for a core deletion.  The second inequality
-- is the case in which the last deficit disappears (a'=0).
theorem core_transfer_margin (d : Int) (hd : 5 <= d) :
    0 < (d-2)*(2*d-3)-2*(d-1)-(d-2)*(d-2) := by
  have p := Int.mul_pos (show 0 < d-1 by omega) (show 0 < d-4 by omega)
  grind

theorem core_transfer_nonlast (d : Int) (hd : 4 <= d) :
    0 < (d-2)*(2*d-3)-2*(d-1) := by
  have p := Int.mul_nonneg (show 0 <= d-4 by omega) (show 0 <= 2*d-1 by omega)
  grind

theorem four_degree_tie (A : Int) (hA : 1 <= A) :
    6-36*A+12*(A-1) < 0 := by omega

#print axioms component_capacity
#print axioms component_loss_small
#print axioms component_loss_large
#print axioms double_terminal_obstruction
#print axioms core_transfer_margin
#print axioms core_transfer_nonlast
#print axioms four_degree_tie
end BoundedHub18
