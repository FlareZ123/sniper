import Std

namespace NBSparseRandom2

-- Euler rank when two connected supports have disjoint edges and share
-- at least the two distinguished endpoints; adding the closing edge.
theorem union_cycle_rank (e1 e2 v1 v2 s : Nat)
    (hr1 : v1≤e1) (hr2 : v2≤e2) (hs : 2≤s)
    (hsv : s≤v1+v2) :
    v1+v2-s+3≤e1+e2+1 := by omega

-- Two cyclic length-j walks plus a closing edge have at most 2j+1
-- distinct edges. Equality forces all slots to be distinct; in that
-- case the preceding rank inequality excludes a bicyclic union.
theorem bicyclic_edge_budget (j e a b overlap : Nat)
    (ha : a≤j) (hb : b≤j) (h : e+overlap≤a+b+1)
    (he : 2*j<e) : a=j ∧ b=j ∧ overlap=0 ∧ e=2*j+1 := by omega

-- Covariance pattern arithmetic for the squared triangle statistic.
theorem triangle_covariance_vertices (f g e v : Nat)
    (_hf : f=4 ∨ f=5) (_hg : g=4 ∨ g=5)
    (he : 2*e≤f+g) (hv : v≤e+1)
    (hc : f=5 ∨ g=5 → v≤e) :
    (f=4 ∧ g=4 → e≤4 ∧ v≤5) ∧
    ((f=4 ∧ g=5) ∨ (f=5 ∧ g=4) → e≤4 ∧ v≤4) ∧
    (f=5 ∧ g=5 → e≤5 ∧ v≤5) := by omega

-- Shared path segments: each contributes one more shared vertex than
-- edge, and at most one distinguished endpoint lies in each segment.
theorem path_overlap (r k endpoints extra shared : Nat)
    (he : endpoints≤k) (hv : shared+endpoints=r+k+extra) :
    r≤shared := by omega

-- Exponents from C_j <= d^((j+1)/5), compared to the unicyclic budget.
theorem unicyclic_exponent (j : Nat) (hj : 3≤j) :
    j+1+6≤5*(j-1) := by omega

theorem diagonal_exponent (j : Nat) (hj : 3≤j) :
    j+1+11≤5*j := by omega

-- Clear denominators in the limiting variance constant.
theorem triangle_constant (p : Rat) :
    p*(p*(1-p))^2 = p^3*(1-p)^2 := by grind

-- Exact degree-weight Taylor remainder: x denotes a relative degree error.
theorem reciprocal_remainder (x y : Rat) (h : (1+x)*y=1) :
    y=1-x+x*x*y := by grind

#print axioms union_cycle_rank
#print axioms bicyclic_edge_budget
#print axioms triangle_covariance_vertices
#print axioms path_overlap
#print axioms unicyclic_exponent
#print axioms diagonal_exponent
#print axioms triangle_constant
#print axioms reciprocal_remainder
end NBSparseRandom2
