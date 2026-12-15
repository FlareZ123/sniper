import Std

/-! Scalar checks for the planar test, second-variation, and equality-rigidity
arguments for the four-dimensional smooth Schneider problem. The geometric
and topological arguments are in the companion manuscript. -/
namespace SchneiderPlanar60
open Std Lean.Grind
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem cofactor_identity (x y z d : R) (hs : x*y+x*z+y*z = -d) :
    d+y*z = x*(x-(x+y+z)) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem cofactor_trace (x y z d : R) (hs : x*y+x*z+y*z = -d) :
    (d+y*z)+(d+x*z)+(d+x*y) = 2*d := by grind

/-- The two possible scalar roots 0 and tau cannot occur together as
    distinct eigenvalues under a strictly negative second symmetric function. -/
theorem root_pair (x y z d t : R) (hd : 0 < d)
    (hs : x*y+x*z+y*z = -d) (ht : t=x+y+z)
    (hx : x=0 ∨ x=t) (hy : y=0 ∨ y=t) : x=y := by
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · grind
  · have hz : z=0 := by grind
    grind
  · have hz : z=0 := by grind
    grind
  · grind

/-- A nonzero root pair differing as 0 and tau contradicts the equation. -/
theorem zero_trace_pair_impossible (t z d : R) (hd : 0 < d)
    (ht : t=0+t+z) (hs : 0*t+0*z+t*z = -d) : False := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem cofactor_pair_sum (x y z d : R) (hs : x*y+x*z+y*z = -d) :
    (d+y*z)+(d+x*z) = d-x*y := by grind

/-- Ground-state identity normalization: planar mixed-volume factor 1/6,
    trace 2d, and cofactor quadratic pairing factor 1/12. -/
theorem planar_lower (d p rho i j : R) (_hd : 0 < d) (hj : 0 <= j)
    (hid : 2*p*(d-rho)=2*d*i-j) : 2*p*(d-rho) <= 2*d*i := by grind

theorem linear_plane_obstruction (d p i j : R) (hd : 0 < d)
    (hpi : i < p) (hj : 0 <= j)
    (hid : 2*p*d=2*d*i-j) : False := by
  have h := OrderedRing.mul_pos (a := 2*d) (b := p-i) (by grind) (by grind)
  grind

theorem linear_plane_equality (d p i j : R) (hd : 0 < d)
    (hpi : i <= p) (hj : 0 <= j)
    (hid : 2*p*d=2*d*i-j) : j=0 ∧ i=p := by
  have h := OrderedRing.mul_nonneg (a := 2*d) (b := p-i) (by grind) (by grind)
  have he : j=0 := by grind
  constructor
  · exact he
  · by_cases hi : i=p
    · exact hi
    · have hp : 0 < p-i := by grind
      have hh := OrderedRing.mul_pos (a := 2*d) (b := p-i) (by grind) hp
      grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem second_variation_coeff (a u v n : R) :
    n + a*(2*u^2-3*v) = n - 3*a*v + 2*a*u^2 := by grind

/-- Rank-two direction A with normalized area deficit rho and d=3a. -/
theorem rank_two_second_variation (d rho u v : R)
    (h : 0 <= 3*rho*v - 3*d*v + 2*d*u^2) :
    3*v*(d-rho) <= 2*d*u^2 := by grind

/-- A stationary local minimum with a zero planar deficit imposes
    2 u^2 >= 3 v (after multiplying by d). -/
theorem zero_plane_second_variation (d u v : R) (hd : 0 < d)
    (h : 3*d*v <= 2*d*u^2) : 3*v <= 2*u^2 := by
  by_cases hh : 3*v <= 2*u^2
  · exact hh
  · have hp : 0 < 3*v-2*u^2 := by grind
    have hp2 := OrderedRing.mul_pos hd hp
    grind

/-- The ball's normalized mixed coefficients u=2/3 and v=1/3 violate
    the second-order condition for a zero planar deficit. -/
theorem ball_coefficients (u v : R) (hu : 3*u=2) (hv : 3*v=1) :
    2*u^2 < 3*v := by
  have hh : 9*u^2=4 := by grind
  grind

/-- Exact rational sufficient Hausdorff pinching: R/r <= 101/100
    implies (8/9)(R/r)^6 < 1. -/
theorem near_ball_integer_margin : 8*(101:Nat)^6 < 9*(100:Nat)^6 := by decide

/-- Euler number for the sum of Fourier weight 3 and weight 5 bundles,
    given the tautological Euler-square magnitude 2. -/
theorem euler_weight_product : 3*5*2 = (30:Nat) := by decide

end SchneiderPlanar60

#print axioms SchneiderPlanar60.cofactor_identity
#print axioms SchneiderPlanar60.cofactor_trace
#print axioms SchneiderPlanar60.root_pair
#print axioms SchneiderPlanar60.zero_trace_pair_impossible
#print axioms SchneiderPlanar60.cofactor_pair_sum
#print axioms SchneiderPlanar60.planar_lower
#print axioms SchneiderPlanar60.linear_plane_obstruction
#print axioms SchneiderPlanar60.linear_plane_equality
#print axioms SchneiderPlanar60.second_variation_coeff
#print axioms SchneiderPlanar60.rank_two_second_variation
#print axioms SchneiderPlanar60.zero_plane_second_variation
#print axioms SchneiderPlanar60.ball_coefficients
#print axioms SchneiderPlanar60.near_ball_integer_margin
#print axioms SchneiderPlanar60.euler_weight_product
