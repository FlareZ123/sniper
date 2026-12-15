import Std

namespace Agent127Laminar

/-- The two-residue separation is at least q/10 in the prime case. -/
theorem prime_delta_bound (q h : Nat)
    (hq : 200 <= q)
    (hlo : q <= 10 * h)
    (hhi : 2 * h <= q) :
    q <= 10 * min (q - 1) (min (h + 1) (min (h + 2) (q - h - 2))) := by
  omega

/-- The higher-prime-power residue window has separation at least 49q/100. -/
theorem higher_delta_bound (q h : Nat)
    (hq : 200 <= q)
    (hlo : 49 * q <= 100 * h)
    (hhi : 2 * h <= q) :
    49 * q <= 100 * min (q - 1) (min (h + 1) (min (h + 2) (q - h - 2))) := by
  omega

/-- In a finite rooted forest with C components, L leaves, U unary nodes,
    and B branching nodes, the outdegree sum is the number of vertices
    minus C. Since leaves contribute zero, unary nodes one, and branch
    nodes at least two, the displayed degree-count hypothesis implies B<=L. -/
theorem branching_leaves
    (L U B C : Nat)
    (hcomponents : 1 <= C)
    (houtdegree : U + 2 * B + C <= L + U + B) :
    B <= L := by
  omega

/-- Arithmetic endpoint of the residual-set argument. Pairwise-disjoint
    residual sets give delta*(L+U)<=n; the forest degree count gives B<=L. -/
theorem forest_cardinality
    (L U B C n delta : Nat)
    (hcomponents : 1 <= C)
    (houtdegree : U + 2 * B + C <= L + U + B)
    (hresidual : delta * (L + U) <= n) :
    delta * (L + U + B) <= 2 * n := by
  have hbranch := branching_leaves L U B C hcomponents houtdegree
  have hcount : L + U + B <= 2 * (L + U) := by omega
  have hmul := Nat.mul_le_mul_left delta hcount
  calc
    delta * (L + U + B) <= delta * (2 * (L + U)) := hmul
    _ = 2 * (delta * (L + U)) := by simp [Nat.mul_assoc, Nat.mul_comm]
    _ <= 2 * n := Nat.mul_le_mul_left 2 hresidual

#print axioms prime_delta_bound
#print axioms higher_delta_bound
#print axioms branching_leaves
#print axioms forest_cardinality

end Agent127Laminar
