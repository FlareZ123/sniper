import Std

namespace QuadrilateralPerimeter140

-- Scalar part of the midpoint KKM covering condition. The geometric
-- input is strict triangle inequality for P and a point on QR.
theorem opposite_edge_excluded (a b c rp rq rr : Rat)
    (hseg : rq+rr=a) (hb : b<rp+rr) (_hc : c<rp+rq) :
    rq+b < rp+a ∨ rr+c < rp+a := by
  grind

-- When the three weighted distances equal M, strict triangle
-- inequality between a pair of cutpoints gives this lower bound.
theorem common_perimeter_bound (a b c rp rq M : Rat)
    (hp : a+rp=M) (hq : b+rq=M) (h : c<rp+rq) :
    a+b+c<2*M := by grind

-- The two equal-perimeter constraints can be solved locally for y,z.
-- Real implicit function theory is not included in this certificate.
theorem equal_perimeter_jacobian (v w : Rat)
    (hv0 : -1<v) (hv1 : v<1) (hw : w<1) :
    0 < 2*(1+v)+(1-w)*(1-v) := by
  have h1 := Rat.mul_pos (show (0:Rat)<2 by decide) (show 0<1+v by grind)
  have h2 := Rat.mul_pos (show 0<1-w by grind) (show 0<1-v by grind)
  grind

-- For a cutpoint moving along a side, d' belongs to (-1,1) and
-- is strictly increasing. The fractional factor below therefore falls.
theorem derivative_ratio_decreases (u v : Rat)
    (hu : -1<u) (_hv : v<1) (h : u<v) :
    (1-v)/(1+v) < (1-u)/(1+u) := by
  have hp : 0<1+u := by grind
  have hq : 0<1+v := by grind
  apply (Rat.div_lt_iff hq).2
  rw [Rat.div_def, Rat.mul_assoc, Rat.mul_comm (1+u)⁻¹ (1+v), ← Rat.mul_assoc, ← Rat.div_def]
  apply (Rat.lt_div_iff hp).2
  grind

theorem derivative_ratio_positive (u : Rat) (h0 : -1<u) (h1 : u<1) :
    0 < (1-u)/(1+u) := by
  apply (Rat.lt_div_iff (show 0<1+u by grind)).2
  grind

-- This is the cyclic derivative identity that a constant common
-- perimeter would force. All factors have nonzero denominators.
theorem constant_perimeter_cycle (u v w yp zp : Rat)
    (h1 : (1+v)*yp=1-u) (h2 : (1+w)*zp=(1-v)*yp)
    (h3 : 1+u=(1-w)*zp) :
    (1-u)*(1-v)*(1-w) = (1+u)*(1+v)*(1+w) := by
  grind

-- Radial strip between homothetic bases: cost divided by t is
-- a(2+lambda)(v-u)+lambda(r(u)+r(v)). The radius is a-Lipschitz.
def radialCost (a l u v ru rv : Rat) : Rat := a*(2+l)*(v-u)+l*(ru+rv)

theorem radial_cost_increasing_end (a l u v z ru rv rz : Rat)
    (ha : 0<a) (hl : 0≤l) (hvz : v<z) (hLip : rv-rz≤a*(z-v)) :
    radialCost a l u v ru rv < radialCost a l u z ru rz := by
  have hnon := Rat.mul_le_mul_of_nonneg_left hLip hl
  have hpos := Rat.mul_pos ha (show 0<z-v by grind)
  unfold radialCost
  grind

theorem radial_cost_decreasing_start (a l u z v ru rz rv : Rat)
    (ha : 0<a) (hl : 0≤l) (huz : u<z) (hLip : rz-ru≤a*(z-u)) :
    radialCost a l z v rz rv < radialCost a l u v ru rv := by
  have hnon := Rat.mul_le_mul_of_nonneg_left hLip hl
  have hpos := Rat.mul_pos ha (show 0<z-u by grind)
  unfold radialCost
  grind

-- At lambda=P/(2rmax), no positive finite step from u<1 can
-- reach the farthest right endpoint. The strict 2a margin is exact.
theorem farthest_endpoint_barrier (a l u ru rmax P : Rat)
    (ha : 0<a) (hl : 0≤l) (hu : u<1)
    (hLip : rmax-ru≤a*(1-u)) (hP : P=2*l*rmax) :
    P < radialCost a l u 1 ru rmax := by
  have hnon := Rat.mul_le_mul_of_nonneg_left hLip hl
  have hpos := Rat.mul_pos ha (show 0<1-u by grind)
  unfold radialCost
  grind

-- For a convex perimeter-equal midpoint fan, P exceeds the original
-- semiperimeter. With two or more strip pieces the zero-depth shot
-- necessarily overshoots the base, even at an equilateral triangle.
theorem two_strip_overshoots (a b c P : Rat)
    (ha : 0<a) (hb : a≤b) (hc : a≤c)
    (hp : (a+b+c)/2<P) : 2*a < 2*P := by grind

-- Exact algebra for the limiting three-triangle construction.
-- At x=AR, y=BQ, with D=BR and E=RQ, the three limiting
-- perimeters are c+x+D, y+D+E, and a-y+b-x+E.
theorem limiting_balance (a b x D E y : Rat)
    (hy : 2*y=a+b-x-D) :
    y+D+E=a-y+b-x+E := by grind

theorem limiting_initial_sign (c y E : Rat)
    (htri : c<y+E) : 2*c<y+c+E := by grind

theorem limiting_final_sign (a b c : Rat)
    (htri : a<b+c) : 2*a<c+b+a := by grind

theorem limiting_high_perimeter (c x D : Rat)
    (htri : c<x+D) : 2*c<c+x+D := by grind

-- x+D(x) strictly increases by strict reverse triangle inequality.
theorem limiting_cut_decreases (a b x z Dx Dz yx yz : Rat)
    (h : Dx-Dz<z-x)
    (hx : 2*yx=a+b-x-Dx) (hz : 2*yz=a+b-z-Dz) :
    yz<yx := by grind

-- Moving Q by dy moves O by at most epsilon*dy/2. Hence the
-- difference r_P-r_R changes by at most epsilon*dy.
theorem perturb_balance_increases (e y z p1 p2 r1 r2 : Rat)
    (he : e<2) (hyz : y<z)
    (hp : p1-p2≤e*(z-y)/2) (hr : r2-r1≤e*(z-y)/2) :
    2*y+p1-r1<2*z+p2-r2 := by
  have hpos := Rat.mul_pos (show 0<2-e by grind) (show 0<z-y by grind)
  grind

-- A strict increasing shooting map cannot reverse the positive first
-- step. The iterates are increasing at every finite index.
def shot (F : Rat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => F (shot F n)

theorem shots_increase (F : Rat → Rat)
    (hF : ∀ x y, x<y → F x<F y) (h0 : 0<F 0) :
    ∀ n, shot F n<shot F (n+1) := by
  intro n
  induction n with
  | zero => simpa [shot] using h0
  | succ n ih => exact hF _ _ ih

theorem shots_stay_below (F : Rat → Rat) (hF : ∀ x, x<1 → F x<1) :
    ∀ n, shot F n<1 := by
  intro n
  induction n with
  | zero => change (0 : Rat) < 1; decide
  | succ n ih => exact hF _ ih

theorem shots_zero (F : Rat → Rat) (h0 : F 0=0) :
    ∀ n, shot F n=0 := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => simp [shot, ih, h0]

#print axioms opposite_edge_excluded
#print axioms common_perimeter_bound
#print axioms equal_perimeter_jacobian
#print axioms derivative_ratio_decreases
#print axioms derivative_ratio_positive
#print axioms constant_perimeter_cycle
#print axioms radial_cost_increasing_end
#print axioms radial_cost_decreasing_start
#print axioms farthest_endpoint_barrier
#print axioms two_strip_overshoots
#print axioms limiting_balance
#print axioms limiting_initial_sign
#print axioms limiting_final_sign
#print axioms limiting_high_perimeter
#print axioms limiting_cut_decreases
#print axioms perturb_balance_increases
#print axioms shots_increase
#print axioms shots_stay_below
#print axioms shots_zero
end QuadrilateralPerimeter140
