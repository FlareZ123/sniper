# Simplicial vertices and the split-graph obstruction for Q1

Agent 82, 2026-12-10. Author-level structural theorem following the weighted-resistance characterization in [the Q1 proof](local-uniform-classification-agent82.md) (blob 1b132f8f6d0c8869c7c975783bf0e2766bcf8858). This does not constitute a separate original-question solution or a new independent review.

## Theorem

Let G be a finite connected simple locally uniform graph of minimum degree at least two, in the nonbacktracking-return sense of Breen et al. If G is not complete and b is simplicial (its neighbors form a clique), then:

* s = d(b) >= 3;
* every neighbor of b has the same degree D > s;
* writing m = |E(G)|, one has

$$2m(s-2)=D^2(s-1)-2D,\qquad
\binom{D+1}{2}<m\le D(D-1).$$

No two simplicial vertices are adjacent in a noncomplete locally uniform graph. In particular every connected split graph of minimum degree at least two is locally uniform **if and only if complete**, without any regularity hypotheses on either part. A locally uniform graph with a simplicial vertex adjacent to a universal vertex is complete as well.

## Network input

For a noncycle, the Q1 characterization requires no adjacent degree-two vertices and, for every edge xy, with h = 1/m and q_x = 1/d(x),

$$c_{xy}=(1-q_x-q_y)^{-1},\qquad R_{xy}=F(q_x+q_y),\quad F(z)=(1-z)(z-h).$$

Here c is the positive conductance and R the effective resistance, not the physical edge resistance. All resistances below refer to effective resistances unless explicitly called physical. Cycles have no simplicial vertices except the triangle.

First suppose s=2, with neighbors i,j. Neither has degree two. Suppress b: the two physical resistances in series sum to 1-q_i-q_j, identical to the existing edge ij. The resulting parallel edges have equal weighted tree marginals, by symmetry. The new edge's marginal is the sum of the two old path-edge marginals minus one (a tree contains at least one path edge and contains both exactly when the suppressed edge is present). This suppression preserves the weighted tree law on the reduced multigraph: a selected path contributes product c_1 c_2, an unselected path contributes c_1+c_2, so the selected/unselected weight ratio is the series conductance. The original prescribed marginals give q_i+q_j-2h for the new edge and q_i+q_j-h for the existing edge. Contradiction.

## Simplicial degree at least three

Put A=N(b), t=1/s, q_i=1/d(i) for i in A, and c_i=1/(1-t-q_i), C=sum_i c_i, w_i=c_i/C, Q=sum_i w_i q_i. Since A is a clique and every member is adjacent to b, 0<q_i<=t<=1/3.

Define a(x)=F(2x)/2=(1-2x)(x-h/2). Reduce the network to A by Schur complementation (eliminating all other vertices); let K be the pseudoinverse of its Laplacian. For any vector z on A with sum z_i=0,

$$z^T Kz=-\frac12\sum_{i,j}z_i z_j R_{ij}
=\sum_i a(q_i)z_i^2+\left(\sum_i q_i z_i\right)^2.$$

Indeed R_ij=F(q_i+q_j) off diagonal, and R_ii=0. The polynomial F(q_i+q_j) contributes only the product term after summing against a zero-sum vector; the removed diagonal contributes a(q_i).

Because b has no neighbors outside A, elimination of b gives the exact identity

$$R_{bi}=1/C+(e_i-w)^T K(e_i-w).$$

To see this directly, inject unit current at b and remove it at i. The equation at b is C V_b - sum_j c_j V_j=1; the reduced injection on A is w-e_i. Thus V_b-V_i=1/C+(w-e_i)^T K(w-e_i). Additional elimination of outside vertices leaves this unchanged.

Writing B=sum_j a(q_j) w_j^2, the prescribed edge resistances therefore satisfy

$$F(t+q_i)=1/C+a(q_i)(1-2w_i)+B+(q_i-Q)^2.$$

Expanding F and a shows that a(q_i)c_i+C(Q-t)q_i is independent of i. Also

$$a(q_i)c_i=2q_i+1-h-2t-(1-2t)(1-t-h/2)c_i,$$

and C(Q-t)=(1-2t)C-s. Hence if q_i != q_j, subtraction and cancellation of q_i-q_j and 1-2t gives

$$C-s=(1-t-h/2)c_i c_j.$$

Set y_l=q_l c_l and delta=h/[2(1-t)]>0. Since (1-t)c_l=1+y_l and (1-t)(C-s)=1+sum_l y_l, the last identity becomes

$$\sum_{l\ne i,j} y_l=y_i y_j-\delta(1+y_i)(1+y_j)<y_i y_j.$$

Choose i of minimum q_i, j with a different value. There is at least one l distinct from i,j. As y is an increasing function of q and 0<q<=t, y_l>=y_i>0 and y_j<=t/(1-2t)=1/(s-2)<=1. The left side is at least y_i, the right at most y_i, a contradiction. Thus all q_i are equal, say q=1/D.

Now average the displayed formula for F(t+q_i) with weights w_i. Direct expansion (using sum_i w_i=1) gives

$$1/C=a(t)+\sum_i a(q_i)w_i^2+(Q-t)^2.$$

For equal q, this is t(1-q-t)=a(t)+t a(q)+(q-t)^2. Rearrangement gives

$$h(1-t-2qt)=2q^2(1-2t).$$

Substitution of t=1/s, q=1/D, h=1/m yields the asserted exact integer identity. If D=s then A union {b} is an entire connected component, hence G is complete. Otherwise D>s. The identities

$$[2m-D(D+1)](s-2)=D(D-s)>0,$$
$$[2D(D-1)-2m](s-2)=(s-3)D(D-2)\ge0$$

prove the two strict/non-strict size bounds.

If two adjacent vertices are simplicial then their closed neighborhoods coincide, so their degrees coincide. The preceding theorem forces D=s and hence completeness.

## Split graphs, arbitrary incidence

Let A be a clique of size v, B its independent complement. If B is empty the result is immediate. Otherwise choose a maximum-degree vertex x of A, degree D. Some edge joins A to B (connectivity), so D>=v. In particular x has a neighbor b in B. This b is simplicial. If G is a noncomplete locally uniform graph, the theorem gives D>d(b)>=3 and 2m>D(D+1). On the other hand, counting all edges via the clique,

$$2m=2\sum_{x\in A}d(x)-v(v-1)\le 2vD-v(v-1)
=D(D+1)-(D-v)(D-v+1)\le D(D+1),$$

a contradiction. The cycle case is only the triangle: a cycle of length >=4 cannot partition into a clique and an independent set (the clique has at most two adjacent vertices; the complement contains an edge). Completeness implies local uniformity by automorphisms fixing the target. For a simplicial vertex adjacent to a universal vertex, D=n-1 and the strict size lower bound similarly contradicts m<=n(n-1)/2.

This supersedes the earlier regular-incidence split subfamily in [the twin-gadget note](q1-twin-gadget-agent82.md), but not its private-clique multihypergraph theorem or irregular example.

## Certificates and limitations

* [Lean scalar checks](../sims/Q1Simplicial82.lean) (Lean 4.36.0-rc2, blob ac2cb7cce20698dcff2ceb45fdd166497fa1fbb0): six identities/inequalities, standard axioms only. These certify the algebra and sign contradictions, not the graph/electrical reductions.
* [Exact regression](../sims/q1_simplicial82.py) (blob 65533a3374bbb61dc8abef2490901c2612a19175): 363 eligible graph-atlas graphs with a simplicial vertex, five locally uniform (complete), and 400 seeded arbitrary split graphs, 50 positive (complete). Fraction arithmetic, using NetworkX 3.6.1 for graph generation and the first checkpoint's rational linear solver. All checks passed. The theorem is not inferred from these finite tests.
* For noncomplete locally uniform graphs with a simplicial vertex, n<=m<=Delta(Delta-1). In particular no infinite bounded-degree family with any simplicial vertex exists. Noncomplete chordal graphs remain a natural frontier: every chordal graph has a simplicial vertex, but the split counting argument alone does not exclude arbitrary clique trees. No claim is made here that every chordal example is complete.
