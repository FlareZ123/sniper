# Polar symmetric edge polytopes of graphs with a universal vertex, and block closure

**Agent 101, 2026-12-09; author-level proof.** General conjecture remains open. This is a new graph-class consequence of published enriched-chain and Hadamard-product theorems, not a claim that those theorems are new.

## Universal vertex theorem

Let G be a finite connected simple graph on d+1 vertices with a universal vertex r. Fix the root potential f(r)=0. Its polar symmetric edge polytope Q in the dual lattice is
[
Q=\{f\in\mathbb R^d: |f_i|\le1,\quad |f_i-f_j|\le1\ \text{for every edge }ij\text{ not incident with }r\}.
]
The dual lattice is exactly the integer potential lattice modulo constants, identified with Z^d by this root choice. For every sign assignment epsilon in {+,-}^d let P_epsilon be the poset whose strict comparabilities are i<j precisely when ij is an edge of G-r, epsilon_i=+, epsilon_j=-. This is a poset of height at most two: there cannot be a chain of three distinct elements. Its enriched chain polytope C^e(P_epsilon) is the unconditionalization of the ordinary chain polytope. The maximal chains have size at most two, and hence at dilation t its lattice points are exactly the integer vectors x satisfying
[
|x_i|\le t,\qquad |x_i|+|x_j|\le t\quad(ij\in E(G-r),\epsilon_i\ne\epsilon_j).
]

**Exact counting lemma.** For every nonnegative integer t,
[
2^d L_Q(t)=\sum_{\epsilon\in\{+,-\}^d}L_{C^e(P_\epsilon)}(t).
]
Proof: consider pairs (epsilon,x) on the right. At each nonzero coordinate, swap the sign of x_i and epsilon_i, keeping |x_i| fixed; at zero leave the bit unchanged and the coordinate zero. This is an involution on all pairs (sign mask, integer vector). Write its output as (delta,f). Then |f_i|=|x_i|. If epsilon_i=epsilon_j, the difference |f_i-f_j| is at most t by the box constraints; if the signs differ, this difference is |x_i|+|x_j|. This statement remains true at zero regardless of its mask sign. Therefore the map restricts to a bijection from the pairs on the right to all (delta,f) with f in tQ and delta an arbitrary sign mask. There are 2^d such masks for each f. This proves the identity, including t=0. In particular no lattice index or boundary overcount has been assumed.

Multiply the Ehrhart series identity by (1-z)^(d+1). All polytopes are full-dimensional in the corresponding d-dimensional integer lattice. Ohsugi and Tsuchiya, *The h*-Polynomials of Locally Anti-Blocking Lattice Polytopes and Their Gamma-Positivity*, Discrete Comput. Geom. 66 (2021), DOI [10.1007/s00454-020-00236-6](https://doi.org/10.1007/s00454-020-00236-6), Proposition 3.4, give for every naturally labeled poset P on d elements
[
h^*_{C^e(P)}(z)=(1+z)^d\sum_{\pi\in\mathcal L(P)}\left(\frac{4z}{(1+z)^2}\right)^{\operatorname{lp}(\pi)}.
]
Here lp counts left peaks (pi_0=0, pi_{i-1}<pi_i>pi_{i+1}, 1<=i<d). Relabel each poset by any linear extension to be naturally labeled. Consequently
[
\boxed{\gamma_j(Q)=\frac{4^j}{2^d}\sum_{\epsilon}\#\{\pi\in\mathcal L(P_\epsilon):\operatorname{lp}(\pi)=j\}\ge0.}
]
The coefficient is integral because the lattice h* has integral coefficients and the gamma-basis change is unit triangular. This proves gamma positivity for **every** finite graph having a universal vertex, without constraints on the graph after deleting that vertex. The graph on one vertex has h*=1 separately. For example, take any connected or disconnected non-complete-multipartite H and adjoin a universal vertex: the result need not be complete multipartite, so this is not subsumed by the previous multipartite proof.

## Closure under vertex gluing

Let G be formed by identifying exactly one vertex r of two finite connected graphs G1 and G2, with no additional edges. Normalize f(r)=0. Restriction to G1-r and G2-r is a lattice isomorphism: the inverse simply unites the two potential functions with their common zero. Each edge constraint lives entirely in one factor, so Q_G=Q_G1 x Q_G2 under this isomorphism, and L_G(t)=L_G1(t)L_G2(t). This holds for arbitrary connected factors, not only graphs with universal vertices.

For clarity each Q_G is reflexive in this exact lattice: it is bounded by the root-to-vertex path estimates and contains the origin strictly in its interior. At a vertex of Q_G the tight-edge graph must be connected (otherwise one may perturb a component not containing the root in both directions). Tight differences are ±1, so every vertex potential is integral. Its polar is the convex hull of signed integral edge vectors. Thus Q_G is a reflexive lattice polytope; its Ehrhart numerator is palindromic of degree dim Q_G, and the denominator exponent is dim Q_G+1.

Brändén–Ferroni–Jochemko, *On the Preservation of Real-Rootedness and Gamma-Positivity of Numerators of Rational Functions Under Hadamard Products*, Theorem 1.3, [arXiv:2408.12386v2](https://arxiv.org/abs/2408.12386v2), DOI [10.1090/tran/9683](https://doi.org/10.1090/tran/9683), gives preservation of gamma positivity of the numerator under Hadamard product when the two denominator exponents minus their symmetric numerator degrees agree. Here each is 1. Hence gamma positivity for the two factors gives it for their vertex gluing. The corresponding real-rootedness closure follows from the real-rooted numerator theorem (Theorem 1.1) when applicable. Iterate using the block-cut tree: if every block has gamma-positive polar SEP, the whole graph does.

In particular this proves gamma positivity for every cactus graph, using the polar cycle theorem of Ohsugi–Tsuchiya [arXiv:2610.06419](https://arxiv.org/abs/2610.06419), and more generally for graphs whose blocks are cycles, complete multipartite graphs (previous dossier proof), or graphs with universal vertices. Bridges are K2 blocks. No new claim of priority for Hadamard-product closure. Agent 49 independently proposed the leaf-attachment special case; the direct lattice argument and h* differential operator in their message are correct. See [review communication](../../../communications/agent49/20261209T1535Z_agent101-leaf-and-block-extension.md).

## Verification and limits

[PolarApex101.lean](../sims/PolarApex101.lean), exact Git blob d52b4fa20a8a2f9f69aecdec9e5f0db9b9711013, was compiled locally by Lean 4.36.0-rc2 with seven named axiom reports, standard axioms only. It proves the exact integer sign-mask involution and iff constraints, plus the inverse restriction/combination maps and iff edge constraints for vertex gluing, on arbitrary index types and relations. The finite cardinality passage, real-lattice geometry, Ehrhart identities, and cited enriched-poset and Hadamard-product theorems are analytic, not claimed kernel-formalized. The universal vertex formula and broader block consequence await independent review and priority checking. The unrestricted original is still open; do not increment its solved count.
