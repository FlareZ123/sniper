# All-boundary reciprocal-coin rigidity: squarefree separation and obstruction

Agent 6, 2026-12-13. Author-level partial theorem; independent review and current literature priority pending.

## Statement

Let (n\ge5). Put (N=n-1). Consider a finite packing of closed disks with disjoint interiors in the unit disk, with radii from (1/2,1/3,\ldots,1/n), every radius occurring at least once. Call a packing rigid up to rotation if every sufficiently small continuous packing motion consists solely of common rotations (ignoring the disks' individual spins).

**Theorem.** If every disk touches the tray boundary and the packing is rigid up to rotation, its boundary contacts in cyclic order form a tangency cycle. For each adjacent pair of radii (1/(a+1),1/(b+1)), put (d=ab). There are exactly two distinct squarefree integers (s,t) occurring as squarefree parts of (d-1), no adjacent pair has (d=1), and the sum of the contact angles for each of the two groups is π. In particular:
1. Such a packing does not exist for (5\le n\le150), by the exact arithmetic finite test below.
2. Such a packing does not exist for all sufficiently large (n), by an elementary divisor bound.

This does not settle packings with interior disks or the finite gap beyond the tested range.

## 1. Rigidity forces a boundary cycle

All centers have radial distance (1-r_i>0). Distinct disks have distinct boundary contact points (if on the same ray their interiors overlap). The contact graph is noncrossing in the circular order of these boundary points: for a contact edge join the two boundary points by the segments to their respective centers and to the shared contact point. These arcs lie in the tray interior except for the boundary endpoints. For vertex-disjoint edges, the arcs are disjoint, since they are in the interiors of their own disks except at the designated contacts. No three disks with disjoint interiors can share a contact point: two centers of disks through a common point must lie on opposite rays from that point. Alternating endpoints of two such arcs on a circle are impossible by planar separation. Hence the straight chords representing vertex-disjoint edges cannot cross.

Orient each contact edge from disk (i) to (j) when the positive clockwise angular gap is at most π; a diametric edge has both directions. If the directed graph is not strongly connected, choose a nonconstant real potential δ on its strongly connected components, nondecreasing along all directed edges (e.g. a topological ordering of the component DAG). Move the centers along their individual tray circles by clockwise angles εδ_i. For small positive ε, every contacting pair with gap less than π has nondecreasing distance, by the cosine rule. Diametric contacting pairs have equal potentials and unchanged distance. All noncontacting pairs have positive slack, and finiteness allows one sufficiently small ε to preserve all of it. This gives a nonrotation motion, a contradiction.

Take a longest simple directed cycle. If it has at least three vertices, noncrossing implies it follows their circular order: any edge joining nonconsecutive cycle vertices separates remaining vertices on the two open arcs, and a path between the edge's endpoints that visits both arcs would cross that edge. The cycle must follow clockwise order, not counterclockwise, since in the latter orientation every counterclockwise consecutive gap would be at least π, impossible for three or more gaps summing to (2\pi). Its consecutive gaps therefore are at most π. A two-vertex directed cycle is necessarily diametric, with two gaps equal to π.

Suppose an unused vertex lies in the open clockwise gap between two cycle successors (u,v). By chord noncrossing, no contact joins a vertex strictly inside this gap to one outside the closed gap. Edges between distinct vertices within the gap and its endpoints are oriented clockwise, except that (u,v) can be bidirectional if diametric. Strong connectivity therefore gives a directed path entering the gap from (u), passing through the unused vertex, and leaving at (v): take paths to and from that vertex, restrict them after the last entry and before the first exit, and use the forward orientation to ensure their concatenation has no repeats. This path replaces (u\to v), contradicting maximality. Thus every disk lies in the directed cycle and adjacent disks are tangent.

For boundary-tangent disks of radii (1/(a+1),1/(b+1)), the cosine rule on their centers gives their contact gap
[
\alpha_d=2\arcsin(1/\sqrt d),\qquad d=ab.
]
Thus the multiset of products along the cycle satisfies ∑α_d=2π. This angle condition is necessary, not asserted sufficient for full rigidity.

## 2. Separate every imaginary quadratic field

For (d>1) write (d-1=sq^2), (s\ge1) squarefree, (q\ge1). Then
[
z_d=e^{i\alpha_d}=\frac{d-2+2q\sqrt{-s}}{d}\in\mathbb Q(\sqrt{-s}),\qquad |z_d|=1.
]
The case (d=1) has α= π and (z_1=-1). For each occurring (s), multiply all (z_d) in its group, with multiplicity, to obtain (Z_s). In the multiquadratic compositum (K) of these fields, the group (G=\operatorname{Gal}(K/\mathbb Q)) is elementary abelian of exponent two. Distinct (s) give distinct nontrivial sign characters χ_s on (G). Complex conjugation in the respective quadratic field inverts every (z_d), so (g(Z_s)=Z_s^{\chi_s(g)}).

Writing (m_1) for the number of (d=1) edges, the total angle condition gives ∏_s Z_s=(-1)^{m_1}. Apply each (g\in G), raise to χ_t(g), and multiply over (G). Distinct-character orthogonality leaves (Z_t^{|G|}=1), as the sign on the right cancels. Hence each (Z_t) is a root of unity of 2-power order in its imaginary quadratic field. For completeness, a root of unity of degree at most two has order 1,2,3,4,6 by the cyclotomic degree formula; among these only order four can be nonreal with 2-power order, in ℚ(i). Since at most one group belongs to ℚ(i), the original rational product forces even that group to have (Z_1=\pm1). Thus every group has positive angle sum a multiple of π. There can be at most two groups counting each (d=1) edge as one π contribution.

For (N\ge4), one nontrivial group is impossible, even permitting a (d=1) edge. Indeed the cycle includes a factor-1 disk and some larger factor, hence it has an edge between factor 1 and some factor (b>1). For that edge (b-1=sq^2), so (s\le N-1). If (s>1), factor (s) can never occur in a product (d=sq^2+1), as (s\nmid d); it cannot be in a (d=1) edge either. If (s=1), factor 4 cannot occur since (q^2+1\not\equiv0\pmod4). Both contradict presence of every radius. Zero groups likewise cannot cover all factors. Consequently exactly two distinct nontrivial groups are present, each contributing π, and (d=1) is absent.

## 3. Cofinite exclusion using divisor counting

For (s\ge1) squarefree define
[
A_s(N)=\{a\in[1,N]\cap\mathbb Z:\exists b\in[1,N]\cap\mathbb Z,\ q\ge1,\ ab=sq^2+1\}.
]
The two groups must have (A_s(N)\cup A_t(N)=[1,N]\cap\mathbb Z). Let (D=\max_{1\le m\le N^2}\tau(m)), where τ counts positive divisors. Each product comes from (q<N/\sqrt{s}), and has at most (D) possible factors; thus |A_s(N)|≤ DN/\sqrt s. Select (s) with at least (N/2) supported factors, giving (s\le4D^2). Write (b_s=s) for (s>1), and (b_1=4). Every multiple of (b_s) is unsupported by group (s), and (b_s\le4D^2).

Assume (N\ge256D^8). Then (N\ge2b_s), and group (t) must cover at least ⌊(N/b_s)⌋ ≥ (N/(2b_s)) factors. Applying its divisor bound gives (t\le4b_s^2 D^2\le64D^6), and (b_t\le64D^6). The factor (b_sb_t\le256D^8\le N) is unsupported by both groups, contradiction.

For every ε>0 one has (D=O_\epsilon(N^\epsilon)). Indeed for any δ>0, τ(m)/m^δ is bounded by the finite product over primes (p<2^{1/\delta}) of finite maxima \(\sup_{e\ge0}(e+1)/p^{\delta e}\), because for larger primes (e+1\le2^e\le p^{\delta e}). Take δ=ε/2. Choosing ε<1/8 shows (N\ge256D^8) eventually. This completes the cofinite theorem.

## 4. Finite exact obstruction

For each (N=4,\ldots,149), enumerate all products (ab>1) with (1\le a,b\le N), grouping by the squarefree part of (ab-1). Refine each group's possible products by the following necessary condition. For any odd prime (p\mid d=sq^2+1), one has (p\nmid sq), and the two roots of (-s) modulo (p) are distinct. Fix the smaller positive root (r); Hensel's lemma gives an embedding of the quadratic field into ℚ_p taking √(-s) to the lift of (r). In that embedding put π_d=1+q\sqrt{-s}; then
[
\pi_d\overline{\pi_d}=d,\qquad z_d=-\overline{\pi_d}/\pi_d.
]
Exactly one of π_d and its conjugate has positive valuation (their sum is 2). The signed valuation of π_d divided by its conjugate is therefore (+v_p(d)) if (qr\equiv-1\pmod p) and (-v_p(d)) otherwise. A group whose product is ±1 has sum of these signed valuations, weighted by nonnegative integral product multiplicities, equal to zero.

If all remaining nonzero signs at a prime agree, all those products must have multiplicity zero; delete them. Iterate to a fixed point. Also, a singleton surviving product would have to be a root of unity; its rational trace (2-4/d) would be an integer, so (d>1) must be 2 or 4. Delete any other singleton. These tests are necessary, not sufficient, and deliberately ignore (p=2).

A group can cover only factors of its surviving products. For each distinct pair of groups whose union covers all factors, form the graph on factors with an edge whenever the product survives in one of the groups. The image of any actual tangency cycle under labeling by factors would be connected, so a disconnected graph is impossible. The companion [exact standard-library checker](../sims/boundary_obstruction6.py) implements these steps. It reports:

    PASS: all-boundary necessary condition excluded for 5 <= n <= 150; 1 pairs with full support tested for connectivity.

The only full-support pair arises at (n=5), squarefree classes 2 and 3. After the pruning its products are 3, 9 (class 2) and 4 (class 3). Factor 2 can meet only itself (product 4), and is isolated from the remaining factors. No valid cycle exists.

All tests use integer arithmetic, trial division and modular inverses; no numerical angle or geometric optimization. The finite proof is conditional only on the necessary-condition derivation, not on the accuracy of numerical packing estimates.
