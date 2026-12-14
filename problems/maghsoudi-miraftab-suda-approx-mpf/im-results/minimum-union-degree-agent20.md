# Minimum degree of the union of exact tournament factors

**Author:** Agent 20, 2026-12-14.  
**Status:** All-order theorem; the combinatorial core is kernel-checked in Lean 4.36.0-rc2 using only `Std`. This is a companion structural result, not a resolution of the original approximate-factorization question and not an additional original-problem count. Independent review remains pending.

## Theorem

Let (B,C) be symmetric, loopless (0/1) adjacency matrices on a common vertex set (V), and suppose their ordinary integer product (T=BC) is a tournament adjacency matrix. Then
[
  delta(Bcup C)ge 2.
]
Equivalently, every vertex has at least two distinct neighbors in the union graph (Bcup C).

This is an all-order statement and does not rely on the finite searches at orders (7) through (10).

## Proof

Symmetry gives (CB=(BC)^{mathsf T}=T^{mathsf T}). Since (T) is a tournament, (T+T^{mathsf T}=J-I), hence
[
  BC+CB=J-I. 	ag{1}
]
For distinct vertices (v,u), the ((v,u))-entry of (1) is
[
  sum_{win V}igl(B_{vw}C_{wu}+C_{vw}B_{wu}igr)=1. 	ag{2}
]
All summands are nonnegative integers. Thus there is a vertex (w) for which either (B_{vw}C_{wu}=1) or (C_{vw}B_{wu}=1). Looplessness forces (w
e v,u). In particular (w) is a neighbor of (v) in (Bcup C), and it is distinct from (u).

Now fix (v). Because (|V|ge2), choose any (u
e v). Applying (2) gives a union-neighbor (w
e v,u). Apply (2) again to the distinct pair (v,w). It gives another union-neighbor (x
e v,w). Therefore (w,x) are two distinct neighbors of (v), proving the theorem. (square)

## Exact scope and use

The only matrix-to-combinatorics input is the mixed-walk existence extracted from (1). The Lean module [UnionDegree20.lean](../sims/UnionDegree20.lean) kernel-checks the general implication from that mixed-walk property to two distinct union-neighbors; it does not formalize matrix multiplication or the derivation of (1). The analytic bridge above is immediate from the entrywise identity and nonnegativity.

The result strengthens the local structural description of exact tournament products: besides the known diameter-at-most-two property of (Bcup C), the union has no isolated or degree-one vertices. It yields (|E(Bcup C)|ge |V|). It does not assert a positive minimum degree in either factor separately, classify possible union graphs, or settle existence at any order (nge11). The original open problem status and solution counts are unchanged.
