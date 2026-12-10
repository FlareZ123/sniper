import Std

namespace NBBridgeBlocks10

-- A bridge component with s <= D vertices has at least D external ports.
theorem small_component_ports (D s : Rat) (hs : 1 <= s) (hD : s <= D) :
    D <= s * (D + 1 - s) := by
  have h := Rat.mul_nonneg (by grind : 0 <= s-1) (by grind : 0 <= D-s)
  grind

-- Sharp continuous relaxation of the known exact bridge-count formula.
theorem bridge_count (D n B t l : Rat)
    (hD : 3 <= D) ( _hB : 1 <= B) ( _ht : 0 <= t)
    (hC : t+l=B+1) (hports : (D-2)*t <= l-2)
    (hn : t+(D+1)*l <= n) :
    (D*D-D-1)*B <= (D-1)*n-(D*D+D-1) := by
  have h1 : (D-1)*t <= B-1 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 (by grind : 0 <= D)
  have h3 := Rat.mul_le_mul_of_nonneg_left hn (by grind : 0 <= D-1)
  have he : l = B+1-t := by grind
  rw [he] at h3
  grind

theorem component_count (D n B t l : Rat)
    (hD : 3 <= D) ( _hB : 1 <= B) (ht : 0 <= t)
    (hC : t+l=B+1) (hports : (D-2)*t <= l-2)
    (hn : t+(D+1)*l <= n) : (D-1)*(B+1) <= n := by
  have h1 : (D-1)*t <= B-1 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right (by grind : 0 <= D-2) ht
  have h3 : D*t <= 2*(B+1) := by grind
  have he : l = B+1-t := by grind
  rw [he] at hn
  grind

-- The energy comparison uses the midpoint of the resistance interval.
-- q is the squared norm of the divergence-free difference and p the
-- squared norm of the unit-resistance minimizing flow.
theorem resistance_perturbation (D p q : Rat)
    (_hD : 3 <= D) (_hp : 0 <= p) (_hq : 0 <= q)
    (h : (D-1)*(D-1)*q <= p+q) : D*(D-2)*q <= p := by grind

-- Exact complete-graph port-square formula, after multiplication by s^2.
theorem clique_port_baseline (s A I : Rat)
    (hs : 2 <= s) (hA : A <= 1)
    (hI : s*s*I = s*(s-1)+2*s*A-2) : (s-1)*I <= s := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hA (by grind : 0 <= 2*s)
  have h2 : s*s*I <= s*s+s-2 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (by grind : 0 <= s-1)
  have h4 : 0 <= 3*s-2 := by grind
  have h5 : s*s*((s-1)*I) <= s*s*s := by grind
  exact Rat.le_of_mul_le_mul_left h5 (Rat.mul_pos (by grind) (by grind))

-- A bridge cut contributes its two squared masses, up to 2/D below.
theorem bridge_lower (D x u v : Rat)
    (hD : 3 <= D) (hx0 : 0 <= x) (hx1 : x <= 1)
    (hu0 : 0 <= u) (hv0 : 0 <= v) (hu : D*u <= 1) (hv : D*v <= 1) :
    D*((x-u)*(x-u)+(1-x-v)*(1-x-v)-x*x-(1-x)*(1-x)) >= -2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hu hx0
  have h2 := Rat.mul_le_mul_of_nonneg_right hv (by grind : 0 <= 1-x)
  have h3 : 0 <= u*u := Rat.mul_nonneg hu0 hu0
  have h4 : 0 <= v*v := Rat.mul_nonneg hv0 hv0
  have h5 := Rat.mul_nonneg (by grind : 0 <= D) h3
  have h6 := Rat.mul_nonneg (by grind : 0 <= D) h4
  grind

-- For a nonbridge complete block with r=s-1 small child vertices, its
-- exact unweighted port contribution is at most 3/4 of its deficit charge.
-- r is an integer; the r=2 and r>=3 cases are supplied separately.
theorem small_clique_charge (D r : Rat)
    (hD : 8 <= D) (hr : r = 2 \/ 3 <= r) (hrD : 2*r <= D) :
    4*D*(r+3) <= 3*(D-r)*(r+1)*(r+1) := by
  rcases hr with h | h
  · subst r
    grind
  · have h1 := Rat.mul_nonneg (by grind : 0 <= r-3) (by grind : 0 <= 3*r+7)
    have h2 : 8*(r+3) <= 3*(r+1)*(r+1) := by grind
    have h3 := Rat.mul_le_mul_of_nonneg_left h2 (by grind : 0 <= D)
    have h4 := Rat.mul_le_mul_of_nonneg_right (by grind : D <= 2*(D-r))
      (by grind : 0 <= 3*(r+1)*(r+1))
    grind

-- Large-block correction: sum of reciprocal degrees at its child
-- vertices differs from the baseline 1 only by the child degree loads.
theorem reciprocal_load (r c d h : Rat)
    (_hr : 0 < r) (_hc : 0 <= c) (hd : d=r+c) (hh : d*h=1) :
    r*h = 1-c*h := by grind

-- The final bound uses the nonnegative rooted-tree residual charge.
theorem sharp_block_graph (D n B S gap : Rat)
    (hD : 8 <= D) ( _hn : 0 <= n) (hB : 0 <= B)
    (hS : S <= B) (hcharge : (D-1)*B <= n-1)
    (hg : D*D*gap <= D*D*S + (3/4 : Rat)*D*(n-1-(D-1)*B)+17*n) :
    D*D*gap <= (D+19)*n := by
  have hD0 : 0 <= D := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hS (Rat.mul_nonneg hD0 hD0)
  have h2 : 0 <= n-1-(D-1)*B := by grind
  have h3 := Rat.mul_nonneg (by grind : 0 <= D/4) h2
  have h4 := Rat.mul_le_mul_of_nonneg_right (by grind : D <= 2*(D-1)) hB
  have h5 : D*B <= 2*n := by grind
  grind

#print axioms small_component_ports
#print axioms bridge_count
#print axioms component_count
#print axioms resistance_perturbation
#print axioms clique_port_baseline
#print axioms bridge_lower
#print axioms small_clique_charge
#print axioms reciprocal_load
#print axioms sharp_block_graph
end NBBridgeBlocks10
