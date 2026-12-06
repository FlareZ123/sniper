import Std

/- Arithmetic cores for the all-label Hamiltonian high-girth detector theorem.
   Graph incidence, switching, and existence are proved in the accompanying manuscript. -/
namespace HamiltonianGirthAgent72

-- Extremal tree has n-1=2x+j-1 edges.  Its two deficit sums differ by Dj.
theorem cross_pool_identity (D x j e r M : Int)
    (hr : r = D*x-e) (hM : M = D*(x+j)-e) : M = D*j+r := by
  rw [Int.mul_add] at hM
  omega

-- The selected Hamiltonian cycle uses 2j large-side cross edges.
theorem residual_pool_identity (D j r M R : Int)
    (hM : M = D*j+r) (hR : R = M-2*j) : R = (D-2)*j+r := by
  rw [Int.sub_mul]
  omega

-- The residual degree at a large vertex (base degree b, selected degree k)
-- is D-b-(2-k). The two special types cover every large vertex.
theorem residual_vertex_degree (D b k : Int) (hD : 3 <= D)
    (h : (b=2 ∧ k=2) ∨ (b=1 ∧ k=1) ∨ (b=1 ∧ k=0)) :
    0 <= D-b-(2-k) ∧ D-b-(2-k) <= D-2 := by
  omega

-- Degree-d capped residual edges touching a ball cannot exhaust the pool.
theorem residual_pool_far (d j B r R bad : Nat) (hd : 0 < d)
    (hj : B < j) (hR : R = d*j+r) (hb : bad <= d*B) : bad < R := by
  have h := Nat.mul_lt_mul_of_pos_left hj hd
  omega

-- At a given orientation each vertex touches at most one selected cycle edge.
theorem opposite_pool_far (j B bad : Nat) (hj : B < j) (hb : bad <= B) :
    bad < j := by omega

-- A new cycle using just one switched edge is longer than the old girth.
theorem one_new_edge (s l : Nat) (hl : s <= l) : s < l+1 := by omega

-- Two switched edges and two old paths around the old endpoint pairs.
theorem two_new_edges_same (s l1 l2 : Nat) (hs : 2 <= s)
    (h1 : s <= l1+1) (h2 : s <= l2+1) : s < l1+l2+2 := by omega

-- Two switched edges and two paths between the far endpoint sets.
theorem two_new_edges_far (s l1 l2 : Nat) (h1 : s <= l1) (h2 : s <= l2) :
    s < l1+l2+2 := by omega

-- At least two fixed small-side matching edges occur in a fixed-subgraph cycle.
-- Each intervening tree path has length at least 2s0.
theorem fixed_matching_cycle (g s0 l1 l2 : Nat) (hg : g <= 4*s0+2)
    (h1 : 2*s0 <= l1) (h2 : 2*s0 <= l2) : g <= l1+l2+2 := by omega

-- The total number of path components in the chosen spanning path forest is j.
theorem path_components (x j n e c : Nat) (hn : n=2*x+j) (he : e=2*x)
    (hc : c+e=n) : c=j := by omega

-- Exact leaf capacity in the optimal tree (including the two endpoint leaves).
theorem leaf_capacity (D x j r : Int)
    (hr : r=(D-2)*x-j+1) : (D-2)*x+2-r=j+1 := by omega

#print axioms cross_pool_identity
#print axioms residual_pool_identity
#print axioms residual_vertex_degree
#print axioms residual_pool_far
#print axioms opposite_pool_far
#print axioms one_new_edge
#print axioms two_new_edges_same
#print axioms two_new_edges_far
#print axioms fixed_matching_cycle
#print axioms path_components
#print axioms leaf_capacity
end HamiltonianGirthAgent72
