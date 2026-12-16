import Std

/-! Finite algebraic core of the star/clique phase classification. -/
namespace StarPhase46

-- Stronger large-S moment bound: use the number q of core neighbors,
-- not S/2, to charge the outside cross incidences.
theorem cross_charge (q S x y d : Int)
    (hx : 0 ≤ x ∧ x ≤ q) (hy : 0 ≤ y) (hd : 0 ≤ d ∧ 2*d ≤ S)
    (he : d=x+y) : 2*d*d ≤ 2*q*d+S*y := by
  have h1 := Int.mul_le_mul_of_nonneg_right hx.2 hd.1
  have h2 := Int.mul_le_mul_of_nonneg_right hd.2 hy
  have h3 : 2*d*d = 2*(x*d)+2*d*y := by
    rw [he]
    grind
  calc
    2*d*d = 2*(x*d)+2*d*y := h3
    _ ≤ 2*(q*d)+S*y := by omega
    _ = 2*q*d+S*y := by grind

theorem stronger_moment (r q g S a b : Int)
    (hq : q=g+1) (hr : 2*r=q*g+2*a+2*b) (ha : 0 ≤ a) :
    2*q*g*g+2*(g+S+q)*a+2*(S+2*q)*b ≤
      2*S*r+4*q*r-(S+2)*q*g := by
  have he : 2*S*r+4*q*r-(S+2)*q*g -
      (2*q*g*g+2*(g+S+q)*a+2*(S+2*q)*b) = 2*a := by grind
  omega

-- This cubic gap is positive for all 0 <= x <= 1, even when beta<=1.
-- u/v represents x, p/q represents beta.
theorem cubic_sos (u v : Int) :
    2*(2*u*u*u-2*u*v*v+v*v*v) = (u+v)*(2*u-v)*(2*u-v)+v*v*(v-u) := by grind

theorem cubic_positive (u v : Int) (hu : 0 ≤ u) (hv : 0 < v) (huv : u ≤ v) :
    0 < 2*u*u*u-2*u*v*v+v*v*v := by
  have hsq0 : 0 ≤ (2*u-v)*(2*u-v) := by
    by_cases h : 0 ≤ 2*u-v
    · exact Int.mul_nonneg h h
    · have hneg : 0 ≤ -(2*u-v) := by omega
      have hp := Int.mul_nonneg hneg hneg
      grind
  have hsq := Int.mul_nonneg (show 0 ≤ u+v by omega) hsq0
  by_cases h : u=v
  · subst u
    have hp := Int.mul_pos (Int.mul_pos hv hv) hv
    grind
  · have hpos := Int.mul_pos (Int.mul_pos hv hv) (show 0 < v-u by omega)
    have he := cubic_sos u v
    grind

theorem cubic_gap (u v p q : Int) (hu : 0 ≤ u) (hv : 0 < v) (huv : u ≤ v)
    (hp : 0 < p) (hq : p ≤ q) :
    0 < (q+p)*u*u*u+p*v*v*(v-2*u) := by
  have hc := cubic_positive u v hu hv huv
  have hcp := Int.mul_pos hp hc
  have hn := Int.mul_nonneg (show 0 ≤ q-p by omega) (Int.mul_nonneg (Int.mul_nonneg hu hu) hu)
  grind

-- The exact center-anchor union bound, after clearing denominators.
theorem union_difference (N k l : Int) :
    (k+l)*(N-1)-2*l*(k+l)-k*(N-1) = l*(N-1-2*(k+l)) := by grind

theorem strict_star_gain (N k l : Int) (hl : 0 < l) (hd : 2*(k+l) < N-1) :
    k*(N-1) < (k+l)*(N-1)-2*l*(k+l) := by
  have hp := Int.mul_pos hl (show 0 < N-1-2*(k+l) by omega)
  have he := union_difference N k l
  omega

-- At the final two missing-edge counts, a residual of at least two
-- leaves two or more allowed internal first vertices at the hub.
theorem near_endpoint_margin (N a l : Int) (ha : 2 ≤ a) (_hl : 0 ≤ l)
    (hN : 0 < N-1) (hs : 8*l ≤ N-1) :
    2*a*(N-1-2*l) ≥ 3*(N-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ N-1-2*l by omega)
  grind

-- Four positive series terms prove log(5)>8/5 (analytic series identity external).
theorem log5_four_terms_integer :
    5*(2*2*3^6*3*5*7 + 2*2^3*3^4*5*7 + 2*2^5*3^2*3*7 + 2*2^7*3*5 : Int)
      > 8*(3^7*3*5*7) := by decide

-- Root interval 7/2+lambda/4 for 1/2 <= lambda <= 1.
theorem root_interval (u v : Int) (hv : 0 < v) (hlo : v ≤ 2*u) (hhi : u ≤ v) :
    12*v < 14*v+u ∧ 14*v+u < 16*v := by omega

#print axioms cross_charge
#print axioms stronger_moment
#print axioms cubic_sos
#print axioms cubic_positive
#print axioms cubic_gap
#print axioms union_difference
#print axioms strict_star_gain
#print axioms near_endpoint_margin
#print axioms log5_four_terms_integer
#print axioms root_interval
end StarPhase46
