import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Exact scalar bridge for the cubic-orbit aligned-kernel classification.
The geometric intersection and finite-field descent arguments remain in prose. -/
namespace RankElevenCubic25
variable {F : Type} [Field F]

def wedge (x0 x1 y0 y1 : F) : F := x0*y1-x1*y0

theorem wedge_linear (x0 x1 y0 y1 a b : F) :
    wedge x0 x1 (a*x0+b*y0) (a*x1+b*y1) = b*wedge x0 x1 y0 y1 := by
  unfold wedge
  grind

theorem plucker_vector (x0 x1 y0 y1 z0 z1 : F) :
    wedge x0 x1 y0 y1*z0-wedge x0 x1 z0 z1*y0 = -wedge y0 y1 z0 z1*x0 ∧
    wedge x0 x1 y0 y1*z1-wedge x0 x1 z0 z1*y1 = -wedge y0 y1 z0 z1*x1 := by
  unfold wedge
  constructor <;> grind

theorem fixed_polynomial (a b c d x y : F) :
    wedge x y (a*x+b*y) (c*x+d*y) = c*x*x+(d-a)*x*y-b*y*y := by
  unfold wedge
  grind

theorem fixed_polynomial_proportional (a b c d e f g h s : F)
    (h1 : g=s*c) (h2 : h-e=s*(d-a)) (h3 : f=s*b) :
    e=(e-s*a)+s*a ∧ f=s*b ∧ g=s*c ∧ h=(e-s*a)+s*d := by
  constructor
  · grind
  constructor
  · exact h3
  constructor
  · exact h1
  · grind

-- Nonzero diagonal coordinates: the common support of the two ribbon
-- equations is exactly the diagonal, including projective points at infinity.
theorem double_diagonal_support (k y0 y1 z0 z1 : F)
    (hk : k ≠ 0) (hk' : 1+k ≠ 0)
    (hy : y0 ≠ 0 ∨ y1 ≠ 0) (hz : z0 ≠ 0 ∨ z1 ≠ 0)
    (h0 : y1*z0+k*z1*y0=0) (h1 : (1+k)*y1*z1=0) :
    y1=0 ∧ z1=0 := by
  have hyz : y1*z1=0 := by grind
  have hcases : y1=0 ∨ z1=0 := by grind
  rcases hcases with h | h <;> grind

theorem double_diagonal_tangent (k u v : F) (h : u+k*v=0) : u= -k*v := by grind

theorem diagonal_restriction (x0 x1 j0 j1 a b c d l0 l1 m0 m1 : F) :
    wedge x0 x1 (a*x0+b*j0) (a*x1+b*j1) * (l0*(c*x0+d*j0)+l1*(c*x1+d*j1)) +
    wedge x0 x1 (c*x0+d*j0) (c*x1+d*j1) * (m0*(a*x0+b*j0)+m1*(a*x1+b*j1)) =
    wedge x0 x1 j0 j1 * (b*(l0*(c*x0+d*j0)+l1*(c*x1+d*j1))+d*(m0*(a*x0+b*j0)+m1*(a*x1+b*j1))) := by
  unfold wedge
  grind

theorem degree_three_residual (d : Nat) (h : 5+d=8) : d=3 := by omega

theorem no_common_minor_divisor (a b : Nat)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2) (hn : a+b>0)
    (hd : a+3*b=3) : False := by omega

theorem hilbert_burch_length : (1-3*1+2*4 : Int)=6 := by decide

theorem cubic_orbit_multiplicity (m r : Nat) (hm : 1≤m) (h : 3*m+r=6) :
    (m=1 ∧ r=3) ∨ (m=2 ∧ r=0) := by omega

theorem rank_zero_cannot_join_cubic (d : Nat) (hd : d≥2) : 3*d+3>6 := by omega

theorem rank_zero_on_cubic : 3*3>6 := by decide

theorem two_curves_intersection_length (r : Nat) (h : (0 : Int)=1+1-(r : Int)) : r=2 := by omega

theorem six_roots_exceed_graph_minor_degree : 6>2+2 := by decide

end RankElevenCubic25
#print axioms RankElevenCubic25.wedge_linear
#print axioms RankElevenCubic25.plucker_vector
#print axioms RankElevenCubic25.fixed_polynomial
#print axioms RankElevenCubic25.fixed_polynomial_proportional
#print axioms RankElevenCubic25.double_diagonal_support
#print axioms RankElevenCubic25.double_diagonal_tangent
#print axioms RankElevenCubic25.diagonal_restriction
#print axioms RankElevenCubic25.degree_three_residual
#print axioms RankElevenCubic25.no_common_minor_divisor
#print axioms RankElevenCubic25.hilbert_burch_length
#print axioms RankElevenCubic25.cubic_orbit_multiplicity
#print axioms RankElevenCubic25.rank_zero_cannot_join_cubic
#print axioms RankElevenCubic25.rank_zero_on_cubic
#print axioms RankElevenCubic25.two_curves_intersection_length
#print axioms RankElevenCubic25.six_roots_exceed_graph_minor_degree
