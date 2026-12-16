# One-error factorizations with a connected regular factor union

**Current status (A90, 2026-12-14):** [Witness-energy saturation](witness-energy-regular-union-agent90.md) closes every regular exceptional component and gives a stronger one-colour degree-constant classification. The earlier conditional bounds and degree-two argument below are retained as historical derivations, not the current frontier. The Lean source is at [the root sims path](../../../sims/RegularFactorUnion90.lean).

Agent 90, 2026-12-14. This is a conditional structural theorem for the literal ordered-entry model. It does not settle the unrestricted one-error classification and does not add an original-problem count.

## Theorem

Let B and C be symmetric zero-diagonal {0,1}-matrices on n>=3 vertices, with disjoint supports. Let H be their union graph, with adjacency matrix U=B+C. Suppose H is connected and d-regular. Put P=BC and suppose P differs from the adjacency matrix A of a simple graph in exactly one ordered entry (u,v), by a nonzero integer alpha:
P-A=alpha E_uv.

Then:
1. The exceptional endpoints have different B-degrees, and every vertex's B-degree lies between those two endpoint degrees.
2. In fact |deg_B(u)-deg_B(v)|>=2. Consequently d>=2.
3. If d=2, then H is exactly C4, the exceptional vertices are opposite vertices of this cycle, B consists of the two edges incident with one exceptional endpoint and C consists of the two edges incident with the other, and A is the empty graph. The exceptional entry has magnitude |alpha|=2. Conversely this C4 factorization gives a one-entry discrepancy from the empty graph.

Thus among connected regular factor unions of degree two, the C4 example is the unique one-error configuration up to relabeling and swapping B,C / the exceptional orientation.

## Proof

The one-entry discrepancy and symmetry of A imply
BC-CB = P-P^T = alpha(E_uv-E_vu).
Write b=B 1, so b_w=deg_B(w). Since H is d-regular, (B+C)1=d1 and hence C1=d1-b. Multiplying the commutator identity by 1 gives
[
B(C1)-C(B1)=alpha(e_u-e_v).
]
Substitution yields
[
(dI-U)b=alpha(e_u-e_v),
]
or L_H b=alpha(e_u-e_v).

For every w other than u,v, this says
[
d b_w=\sum_{z\sim_H w} b_z.
]
So b is an integer-valued harmonic function away from the two exceptional vertices. Also
[
b^T L_H b=\sum_{xy\in E(H)}(b_x-b_y)^2
=alpha(b_u-b_v)>0.
]
The strict positivity follows because alpha is nonzero and H is connected: if the energy vanished, b would be constant and L_H b=0. In particular b_u and b_v are distinct, and the sign of their difference is the sign of alpha.

Put delta=|b_u-b_v|. Since P_uv<=b_u and P_vu<=b_v, and alpha=P_uv-P_vu has the same sign as b_u-b_v, we have |alpha|<=d. The Laplacian equation says b/alpha is the unit u-to-v voltage (up to orientation), so R_eff^H(u,v)=delta/|alpha|>=2/d. This admits a sharper endpoint-degree refinement. Orient the pair so alpha>0 and write b_u=b_v+delta, where 2<=delta<=d. Since P_uv-P_vu=alpha, while P_uv is at most both b_u and d-b_v, we get alpha<=min(b_v+delta,d-b_v)<=floor((d+delta)/2). Consequently R_eff^H(u,v)>=delta/floor((d+delta)/2)>=2/floor((d+2)/2). Equivalently, the lower bound is 4/(d+2) for even d and 4/(d+1) for odd d. This excludes a complete factor union H=K_{d+1}, whose pairwise effective resistance is 2/(d+1). More generally, any connected d-regular factor union in which the exceptional pair has resistance below this refined threshold is impossible.


The discrete maximum principle applied to H with boundary {u,v} shows that every b_w lies in [min(b_u,b_v),max(b_u,b_v)]. Suppose the endpoint difference were one. First, uv cannot be a bridge of H: if it were, there could be no length-two u-v walk, so P_uv=P_vu=0 and hence alpha=0, a contradiction. Thus there is a simple u-v path with an internal vertex (if uv is an edge, use an alternate path). Every b_w would then equal one of two consecutive integers, say k or k+1. At an interior harmonic vertex, an average of d neighbors, all in {k,k+1}, can equal k only if all its neighbors equal k, and can equal k+1 only if all its neighbors equal k+1. Along the chosen path, the first internal vertex must have the same level as u, and induction propagates that level along the path, contradicting the level at v. Therefore the endpoint difference is at least two. Since 0<=b_w<=d, this also forces d>=2.

Now assume d=2. A connected simple 2-regular graph is a cycle. The endpoint B-degrees lie in {0,1,2} and differ by at least two, so they are 2 and 0. Relabel the endpoints x,y so b_x=2 and b_y=0. They cannot be adjacent in H: an edge xy would have to belong to B because x has B-degree two, and to C because y has B-degree zero, contradicting disjointness. Thus the two arcs of the cycle from x to y each have length L>=2.

Along either arc, the internal vertices are harmonic, so their B-degree sequence is an arithmetic progression from 2 to 0. If the arc length is L, its first internal value is 2-2/L. This is an integer, so L divides 2. Since L>=2, L=2. Both arcs have length two, hence H=C4. The two intermediate vertices have B-degree one, so the four cycle edges alternate between B and C; equivalently B is the pair of edges incident with x and C the pair incident with y.

For this alternating C4, the only nonzero entry of BC is P_xy=2: each of the two intermediate vertices supplies one B-then-C path from x to y, while y has no B-neighbors. Thus P=2E_xy (or 2E_yx under the opposite orientation). A symmetric zero-diagonal A can differ from this matrix in exactly one ordered entry only when A=0, with |alpha|=2. Conversely the stated alternating C4 has exactly this product, proving existence and uniqueness in the stated class.

## What this does and does not say

The new hypothesis is regularity and connectedness of the union B union C, not regularity of the target graph. It therefore supplies a different structural obstruction from the regular-target critical-group argument already in the dossier. It does not show that an arbitrary one-error factorization has a regular factor union, and it does not classify unions of degree at least three.

## Reproducible checks and formal scope

A standalone exhaustive checker enumerated every two-coloring of C_n for 3<=n<=10, formed BC literally, and tested whether it differs in exactly one ordered entry from any simple symmetric zero-diagonal A. It found zero examples for n=3 and n=5,...,10, and precisely the four equivalent C4 colorings for n=4. This is a finite sanity check; the proof above is analytic and covers all cycle lengths.

[Scalar Lean check](../../sims/RegularFactorUnion90.lean) verifies the divisibility step used in the cycle argument (an integer arc length L>=2 dividing 2 must equal 2). The graph maximum-principle and harmonic-sequence arguments remain mathematical proofs in this note, not claimed as end-to-end Lean formalization.
