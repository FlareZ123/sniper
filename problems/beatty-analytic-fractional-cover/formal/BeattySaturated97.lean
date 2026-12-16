import Std

namespace BeattySaturated97

/-- The projective length-twelve ternary weight moments, under the
assumption that nonzero weights are all between six and nine. -/
theorem weight_moment_bound
    (N a6 a7 a8 a9 : Nat)
    (h0 : a6+a7+a8+a9+1 = N)
    (h1 : 6*a6+7*a7+8*a8+9*a9 = 8*N)
    (h2 : 3*(36*a6+49*a7+64*a8+81*a9) = 200*N) :
    N ≤ 81 := by omega

/-- At the rank-four endpoint the two-weight distribution is forced. -/
theorem weight_moment_equality
    (a6 a7 a8 a9 : Nat)
    (h0 : a6+a7+a8+a9+1 = 81)
    (h1 : 6*a6+7*a7+8*a8+9*a9 = 8*81)
    (h2 : 3*(36*a6+49*a7+64*a8+81*a9) = 200*81) :
    a6=24 ∧ a7=0 ∧ a8=0 ∧ a9=56 := by omega

/-- A three-point line in a twelve-point two-intersection set has exactly
one three-point plane through it: each of the other points is counted once. -/
theorem line_plane_counts (n3 n6 : Nat)
    (h0 : n3+n6=4) (h1 : 3*n6=9) : n3=1 ∧ n6=3 := by omega

/-- Twenty-eight distinct positive triangles on a transitive twelve-set
contradict the valuation-row incidence bound of six per vertex. -/
theorem triangle_incidence (t : Nat) (h : 12*t=3*28) (hb : t≤6) : False := by omega

#print axioms weight_moment_bound
#print axioms weight_moment_equality
#print axioms line_plane_counts
#print axioms triangle_incidence
end BeattySaturated97
