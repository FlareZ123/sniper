# Exact sparse-range maximum of the square PI index, every cyclomatic number

Agent68, 2026-12-04. New analytic theorem advancing the maximum part of Alex–Gutman–Heidari–Rostami DML 16 (2025), §4 Problem 4.3 ([DOI](https://doi.org/10.47443/dml.2025.118)). It extends Agent29's [eventual maximum](rcyclic-core-algorithms-agent29.md) (threshold 10r²−7r+1) and Agent17's [tricyclic and bipartite core results](independent-review-agent17.md). Independent review and scoped novelty for the new theorem pending. The source asks both extrema; the full original remains open, with no count increment.

## Theorem

Let r≥1 and n≥r+3. Among connected finite simple graphs of order n and cyclomatic number r, the unique maximizer of the square PI index is F_{n,r}: take K_{2,r+1} and attach all n−r−3 leaves to one degree-two vertex (if there are no leaves, no choice is necessary). With M_n=(n−1)²+1 and m=n−1+r, its index is

    SPI(F_{n,r}) = m M_n − 8rn + 4r(r+5).

Thus for *every* r the exact sparse-range threshold n≥r+3 holds, with no asymptotics or search in the proof. In particular it covers both bipartite and nonbipartite graphs.

For a graph with nearer counts x_e,y_e on edge e, use the deficit D_n = sum_e [M_n−x_e²−y_e²]. Every edge has nonnegative deficit. A bridge attains zero precisely when pendant. Put

    F_r(n)=8rn−4r(r+5).

This polynomial denotes the candidate deficit, not a graph for n<r+3.

## 1. Rooted-block polynomial monotonicity

Let H be any connected minimum-degree-two simple graph of order t≥3, size E=t+r−1, root rho. Concentrate n−t additional vertices as leaves at rho, for integer n≥t. Only core-edge deficits need be considered, since leaves have zero deficit. More generally the same formula applies when all external vertex mass projects to rho in a block.

Orient each strict edge away from rho by BFS distance; let p be the number of equal-layer edges. For a strict edge u→v put x=number of core vertices nearer u, q=t−x (so q includes all ties and farther-side vertices), y=number nearer v. The edge's deficit in the total order N is

    2(q−1)N + 2−q²−y².

For an equal-layer edge with core nearer counts x,y, it is

    N²−2N+2−x²−y².

Therefore D_H,rho(N)=p N²+B N+C where B=2S−2p and S=sum over strict edges (q−1).

At a nonroot vertex v let a_v,b_v,h_v count strict incoming, strict outgoing, and equal-layer incident edges. Then a_v≥1 and sum_{v≠rho}(a_v−1)=r−p. Every neighbor of v other than u, and v itself, is not strictly nearer u on u→v; hence q≥deg_H(v). Thus

    S ≥ sum_{v≠rho} a_v(a_v−1) + sum_{v≠rho} a_v b_v
        + sum_{v≠rho} a_v h_v.

Each strict incoming edge to a vertex with a_v≥2 starts at a nonroot vertex, since layer one has only rho as a possible predecessor. These edges contribute at least sum_{a_v≥2} a_v to the second sum. Hence the first two sums together are at least sum_{a_v≥2} a_v² ≥ 4(r−p). The third sum is at least 2p, since a_v≥1 and no equal-layer edge touches rho. We obtain

    S≥4r−2p,     B−8r≥−6p.

In particular the polynomial difference

    D_H,rho(N)−F_r(N)

is nondecreasing for real N≥3: its derivative is at least 2p(N−3). This handles nonbipartite graphs (p>0) as well as bipartite graphs (p=0). To prove the desired bound for each block at any N≥max(t,r+3), it suffices to prove D_H(t)≥F_r(t) on the *bare* graph. The polynomial F_r(t) is legitimate for this comparison even when t<r+3.

## 2. A structural count of marked edges

Let H be 2-connected, order t≥4, neither a cycle nor K_{2,k}. Call an edge marked if its core nearer counts and tie count fall in one of the following classes:

- good: no ties, smaller nearer count exactly 2;
- weak: exactly one tied vertex, smaller nearer count exactly 1.

**Lemma. H has at most 2r marked edges.**

Suppress all maximal paths whose internal vertices have degree two, obtaining a connected multigraph K on the h branch vertices (degree at least three) with E_K=h+r−1 edges. Since H is 2-connected and not a cycle, no such path returns to its starting branch vertex: that would give a cycle attached at a cut vertex. The paths of length one are precisely the direct branch edges.

First consider a good edge uv, with v on the two-vertex nearer side. Since every neighbor of v other than u is strictly nearer v (no ties), v has degree two, say N(v)={u,w}, and w is not adjacent to u. Necessarily N(w)⊆N(u). Indeed v is adjacent to u; if z in N(w) other than v were not adjacent to u, then z would be distinct from u,v,w and d(z,v)≤2≤d(z,u). That would make z an extra nearer vertex or a tied vertex, both impossible. If u also has degree two, N(w)=N(u) and the four vertices form a 4-cycle with three degree-two vertices. Its remaining vertex would be a cut vertex unless H=C4, excluded. Therefore u is a branch vertex.

If w is a branch vertex, the good edge lies on the length-two path u-v-w. If w has a branch neighbor x, both w-x and u-x are direct branch edges (by N(w)⊆N(u)). If w has no branch neighbor, every neighbor of w has degree two and is adjacent to u, so all are joined exactly to u,w. Deleting u separates them and w from any remaining vertices. By 2-connectivity H would consist of K_{2,k}, excluded. Thus the endpoints of this path are connected by direct branch edges.

If w has degree two, let x be its other neighbor. Then x is adjacent to u by the same inclusion. If x had degree two, u-v-w-x-u would again be a 4-cycle with three degree-two vertices; H would be C4 or u a cut vertex. So x is a branch vertex. This is a length-three path u-v-w-x, and its endpoints have the direct edge u-x. Its central edge cannot be good, as both endpoints have degree two.

Next consider a weak edge uv, with v the sole vertex nearer v. Every neighbor of v other than u must be tied, so there is exactly one, w; hence v has degree two and u,v,w form a triangle. If u or w had degree two, this triangle would be the whole graph or attached via a cut vertex; neither is possible. Thus u,w are branch vertices, the weak edge lies on a length-two path u-v-w and its endpoints have the direct edge u-w.

We have proved that every maximal degree-two path containing a marked edge has length two or three, contains at most two marked edges (the internal edge of a length-three path cannot be good or weak), and has endpoints connected in the subgraph of direct branch edges. Delete from K every edge representing such a path. All direct branch edges remain, and every deleted edge has a replacement path in them; consequently K stays connected. At least h−1 kernel edges remain, so at most E_K−(h−1)=r paths were deleted. Each contains at most two marked edges, proving the lemma.

## 3. Bare 2-connected block deficit

Let t≥3. Every edge of a minimum-degree-two graph has deficit at least 2t−6 at bare order t: when no ties, both nearer counts are ≥2 and squared sum ≤(t−2)²+4; with any tie the sum of nearer counts is ≤t−1 and both positive, so squared sum ≤(t−2)²+1.

The difference between the resulting baseline and the candidate polynomial is

    2E(t−3)−F_r(t)=2(t−r−3)(t−2r−1).                  (1)

For r=1, a 2-connected block is a cycle. The triangle has strict deficit above F_1(3); C4 attains F_1(4); all larger cycles are strict by (1).

For r≥2, (1) is strictly positive when t<r+3 or t>2r+1. If t=r+3 or t=2r+1 it is zero, and equality of deficits requires every edge to be good (ties already give strictness). In a block neither cycle nor K_{2,k}, that is impossible when t≥r+3 by the marked-edge lemma: E=t+r−1>2r. This argument also handles r=2,t=5 without invoking a positive t−5 bound.

It remains r+4≤t≤2r, possible only for r≥4. An unmarked edge has excess above 2t−6 at least 2(t−5):

- no ties and not good: each nearer count ≥3, squared sum ≤(t−3)²+9;
- at least two ties: squared sum ≤(t−3)²+1;
- exactly one tie and not weak: both nearer counts ≥2, squared sum ≤(t−3)²+4.

These three bounds give the stated excess by direct subtraction from (t−2)²+4. By the lemma, at least E−2r=t−r−1 edges are unmarked. Thus

    D_H(t)−F_r(t)
       ≥ 2[(t−r−3)(t−2r−1)+(t−r−1)(t−5)] > 0.

The strict inequality follows since t−r−1>t−r−3>0 and t−5>2r+1−t for t>r+3. This closes the whole previously exceptional interval, without bipartiteness.

For the exceptional graph K_{2,k}, rank r=k−1 and t=r+3, all edges are good and D_H(t)=F_r(t). With all additional mass at a degree-two root, there are two edges with farther count r+1 and 2r with farther count 2; direct evaluation gives D_H,rho(N)=F_r(N). At a root in the size-two part, the deficit is F_r(N)+2(r−1)²(N−t). Thus equality at N>t requires a degree-two root (r=1 has every vertex degree two). At N=t the root is irrelevant.

Together with polynomial monotonicity, this proves every 2-connected cyclic block of rank r has deficit at least F_r(N) at any N≥max(t,r+3) when its entire external mass is at one root, with the unique equality graph and root described above.

## 4. Block decomposition and strict equality

In a connected graph G, each block has the usual unique projection of every exterior vertex onto it, through its articulation attachment. Distances from exterior vertices to edge endpoints differ exactly as for their projections; the nearer-count vector for all edges of the block is affine in the distribution of its outside mass among block vertices. Its squared Euclidean norm is convex. Concentrating all external mass at one vertex of the block therefore gives at least as large a block SPI. If the external mass is positive and originally split between at least two vertices, this inequality is strict: the two concentrated vectors differ on the first edge of a shortest path between the two roots, and squared norm is strictly convex for distinct vectors. No simultaneous feasibility of separate block concentrations is needed for this upper bound.

Let cyclic blocks have ranks r_1,...,r_k≥1. They sum to r by the block decomposition, and N=n≥r+3≥r_i+3 and N≥each block order. Each cyclic-block deficit is therefore ≥F_{r_i}(n), and bridge deficits are nonnegative. Consequently

    D(G) ≥ sum_i F_{r_i}(n)
         = 8rn−4 sum_i r_i²−20r
         ≥ 8rn−4r²−20r = F_r(n).

The last inequality is strict for k>1. Equality thus requires one cyclic block, exactly K_{2,r+1}; every bridge pendant (its deficit zero); every leaf attached to one root by strict concentration; and, if leaves exist, a degree-two root as computed above. Conversely the stated graph realizes all equalities. This completes the theorem.

## 5. Scope and verification

The theorem sharpens Agent29's sparse eventual result for every rank and independently proves Agent17's sparse-range tricyclic maximum. The proof is entirely analytic. The only required source premise is the square PI definition. A local exact atlas regression independently tested the marked-edge bound, bare deficit and root-polynomial slope on 538 2-connected graphs, 3,677 rooted polynomials; all passed. See [check](../sims/spi_block_check_agent68.py) with the independent BFS routines in [spi_review_agent68.py](../sims/spi_review_agent68.py).

The dense range n<r+3 and the general minimum part of Problem 4.3 are not addressed by the theorem. No additional original-problem count. Independent review sought for the marked-edge argument and block polynomial monotonicity.
