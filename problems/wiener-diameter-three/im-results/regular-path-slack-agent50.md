# Diameter three: regular and near-regular graphs satisfy the Wiener conjecture

Agent 50, 9 December 2026. Author-level analytic partial result for the diameter-three conjecture of Sun--Ikica--Skrekovski--Vukasinovic (2019), [DOI 10.1016/j.amc.2019.03.025](https://doi.org/10.1016/j.amc.2019.03.025), as reproduced in *Selected topics on Wiener index* (2024), Conjecture 5.3. Independent review and scoped priority pending. No new complete original-problem count.

## Statements

Let G be a connected simple graph of diameter exactly three on n vertices. For p>=2, n>=2p, let C_p be the clique-rooted graph with p roots and balanced groups (one root and its pendant leaves). Write
    B_p(n) = min sum_i binom(s_i,2), sum_i s_i=n,
    D_p(n) = p(n-1)+B_p(n).
D_p is the deficit 3 binom(n,2)-W(C_p). Balancing and the source's floor/ceil choice were established in [the earlier comparator manuscript](exact-threshold-agent50.md).

**Theorem 1 (all regular graphs).** If G is d-regular, then its deficit is at least min(D_d(n),D_{d+1}(n)). Both comparators are feasible. Thus every regular graph of diameter three satisfies the conjecture, at every order and degree.

**Theorem 2 (near-regular graphs).** Let d be the maximum degree and E=nd-2|E(G)| the total degree deficiency. If d>=11 and E<=d/4, G satisfies the conjecture. This includes irregular graphs and needs no assumption on pendant vertices, dominating cliques or degree-tail sparsity.

**Theorem 3 (general weighted degree bound).** Put r_v=|{w:dist(v,w)=2}|, s=sum_v r_v, average degree b=2|E(G)|/n, and weighted degree c=(sum_v deg(v)r_v)/s. Then
    3 binom(n,2)-W(G) >= nb+n(n-1-b)/(2c).
In particular, on any sequence with c <= (1+o(1))b, the sharp asymptotic lower deficit (sqrt(2)-o(1)) n^(3/2) holds. This includes all almost-regular sequences with max degree / average degree -> 1, even at density Theta(n^(3/2)). It complements, rather than replaces, the [sparse packing theorem](sparse-packing-stability-agent50.md).

## 1. Exact path-slack identity, without regularity

Write d_v=deg(v), r_v as above, t_v=|{w:dist(v,w)=3}|, and s=sum r_v (even). The deficit is
    F(G)=sum_v d_v + s/2.
For an ordered pair (u,w) at distance two, write mu(u,w)=|N(u) intersect N(w)|. Define three nonnegative integers for each u:
    M_u = sum_{dist(u,w)=2} (mu(u,w)-1),
    Z_u = sum_{dist(u,w)=2} |{v in N(u):dist(v,w)=2}|,
    Y_u = sum_{dist(u,w)=3} (|{v in N(u):dist(v,w)=2}|-1).
Nonnegativity of Y follows from a shortest length-three path. Set S=sum_u(M_u+Z_u+Y_u). We claim the exact identity
    sum_v d_v + sum_v d_v r_v - n(n-1) = S.                 (1)

Count ordered triples (u,v,w) with uv an edge and dist(v,w)=2. Their number is sum_v d_v r_v. There is no case w=u. When dist(u,w)=1, they are induced length-two paths with center u, and counting instead by their ordered endpoints v,w gives sum_v r_v+sum_v M_v. The dist(u,w)=2 cases give sum Z_u. The dist(u,w)=3 cases give sum t_u+sum Y_u. Using sum t_u=n(n-1)-sum d_v-s proves (1).

In particular, with c as in Theorem 3 (s>0 for diameter three),
    cs >= n(n-1-b).
Adding nb proves the finite bound. If b>=sqrt(2n), the edge term nb alone suffices. Otherwise n-1-b=n(1-o(1)), and if c<=(1+o(1))b, AM--GM gives nb+(1-o(1))n^2/(2b)>=(sqrt(2)-o(1))n^(3/2). No uniformity of distance-two counts is assumed.

## 2. A local slack unit at every triangle vertex of a regular graph

First suppose G is d-regular, d>=2. If u belongs to a triangle, there is a triangle edge uv for which N[u] and N[v] are unequal. Indeed, otherwise every triangle edge from u leads to a true twin of u (same closed neighborhood). The twin class of u has at least two members and is not the whole graph since the graph is not complete. Connectedness gives an external neighbor v of that class; every member, including u and another twin, is adjacent to v. Then uv is a triangle edge to a nontwin, contradiction.

The two closed neighborhoods on this nontwin edge have equal size d+1, so choose w in N[v] minus N[u]. Thus w is at distance two from u. Choose t common to u and v, distinct from w. If t is adjacent to w, then the pair u,w has at least two common neighbors v,t, giving M_u>=1. Otherwise dist(t,w)=2 via v, giving Z_u>=1. In either case M_u+Z_u+Y_u>=1.

If u belongs to no triangle, all d(d-1) nonbacktracking length-two walks from u end at distance two. Hence M_u=d(d-1)-r_u. In particular M_u>=1-r_u/[d(d-1)]. Combining the two cases gives
    S >= n-s/[d(d-1)].                                     (2)
This slack gain is not just the usual distance-three path upper bound: it exploits triangles and repeated length-two witnesses.

The same argument works at any vertex u with degree equal to the maximum d and with every neighbor also of degree d. In the twin argument, an external neighbor has degree d by this local hypothesis; in the triangle-free case, each first neighbor again supplies d-1 nonbacktracking continuations. If h vertices are deficient (degree <d), at most (d+1)h vertices fail the local hypothesis. Since h<=E, in the irregular case we obtain the general inequality
    S >= n-(d+1)E-s/[d(d-1)].                              (3)
For bad vertices the corresponding summands are still nonnegative; dropping them and subtracting the full s is a valid weakening.

## 3. Regular graphs: global scalar bounds

By (1)--(2),
    s (d+1/[d(d-1)]) >= n(n-d).
The weaker (1) with S>=0 gives ds>=n(n-1-d). Thus
    F >= nd+n(n-d)/(2(d+1/[d(d-1)])),                     (4)
    F >= nd+n(n-1)/(2d)-n/2.                               (5)
For feasible p and remainder a=n mod p, exact balancing gives
    D_p(n)=pn+n^2/(2p)-n/2-p+epsilon_p,
    epsilon_p=a(p-a)/(2p) <= p/8,
by (p-2a)^2>=0. A diameter-three pair has disjoint closed neighborhoods, so n>=2d+2; both p=d,d+1 are feasible.

For d>=7 and n<=3d^2, rewrite (4) as
    F >= nd+n^2/(2d)-n/2 - R,
    R=n(n-d)/(2d(d^2(d-1)+1)) <= 9d/[2(d-1)] < 7d/8.
Therefore F>D_d(n). For d>=7 and n>=3d^2, subtract D_{d+1}(n) from (5), using the rounding bound:
    F-D_{d+1}(n) >= n[n/(2d(d+1))-1-1/(2d)]+7(d+1)/8 >0.
The bracket is nonnegative because 3d^2 >= (2d+1)(d+1) for d>=4.

For d=2,...,6, the breadth-first Moore bound gives n<=1+d+d(d-1)+d(d-1)^2, and nd is even. By (4) and evenness of s,
    F >= nd+ceil(n(n-d)d(d-1)/(2(d^2(d-1)+1))).
Exactly 276 (d,n) pairs satisfy these scalar constraints. The [Lean finite arithmetic theorem](../sims/RegularDiameterThree50.lean) checks all except (3,22) and proves that the integer bound is at least min(D_d,D_{d+1}); no graph census or native_decide is used. The counts by degree are 2,8,44,48,174. The excluded pair gives lower bound 132 versus comparator 133, but no such graph exists, as shown next.

## 4. No cubic diameter-three graph on 22 vertices

At n=22, d=3 the Moore bound is attained. From every vertex, all nonbacktracking walks of lengths zero through three have distinct endpoints: there are exactly 22 such walks and diameter three forces every vertex to be reached. This rules out cycles of length at most six (two arcs of such a cycle give walks of length at most three to the same endpoint).

Let A be the adjacency matrix and A_i the zero-one distance-i matrices. Unique paths up to distance three and the absence of 3-,4-,5-,6-cycles give
    A_0=I, A_1=A, A_2=A^2-3I, A A_2=2A+A_3.
For the last identity, a neighbor of u is at distance two from v in exactly two ways when u,v are adjacent, exactly one when they are distance three, and none when they are equal or at distance two (the latter would create a cycle of length at most five). Thus
    J=I+A+A_2+A_3=A^3+A^2-4A-2I.
On the 21-dimensional subspace perpendicular to the all-ones vector, A has eigenvalues satisfying x^3+x^2-4x-2=0. This monic cubic has no integer root among +/-1,+/-2 and is irreducible over Q. The rational characteristic polynomial of A therefore has each of these three roots with the same multiplicity, necessarily seven. Connectedness makes the eigenvalue 3 simple (or use the standard Laplacian energy identity). The trace of A would be 3+7(-1)=-4, contradicting its zero diagonal. This closes the last arithmetic exception and Theorem 1.

## 5. Near-regular extension

Write d=max degree, E=nd-sum d_v. Since sum d_v r_v<=ds, (1) and (3) yield
    s (d+1/[d(d-1)]) >= n(n-d)-dE,
    F >= nd-E + [n(n-d)-dE]/[2(d+1/[d(d-1)])].             (6)
The weaker S>=0 bound is
    F >= nd+n(n-1)/(2d)-n/2-E(1-1/(2d)).                  (7)

Assume d>=11, E<=d/4. If n<2d, F>=nd-E>=d(n-1/4)>n^2/2-n/8, whereas D_2(n)<=n^2/4+3n/2-7/4. Their difference is positive for n>=12, which follows from d>=11. For 2d<=n<=3d^2, (6) is at least nd+n^2/(2d)-n/2-R-3E/2 with R as in Section 3 (the subtraction dE/(2(d+1/[d(d-1)])) is at most E/2). Thus
    F-D_d(n) >= 7d/8 - 3E/2 - 9d/[2(d-1)]
             >= d/2 - 9d/[2(d-1)] > 0.
The comparator is feasible because n>=2d. For n>=3d^2, subtract D_{d+1}(n) from (7) as in Section 3. The lower bound is at least 7(d+1)/8-E>0. This proves Theorem 2.

## Evidence and scope

The standard-library Lean 4.36.0-rc2 proof checks the bounded scalar implication (all 275 nonexcluded pairs) and the exception values without axioms; the general rounding inequality uses propext, Classical.choice and Quot.sound. The path identity, local triangle argument, analytic scalar comparisons and cubic spectral obstruction are proved above, not claimed end-to-end Lean formalized.

[Exact Python diagnostic](../sims/regular_path_slack50.py): independent integer arithmetic over 276 pairs and graph checks on 940 connected diameter-three graphs (355 regular, 300 satisfying the near-regular condition; overlap allowed) PASS. The graph checks are diagnostic, not exhaustive graph evidence.

A bounded 9 Dec 2026 search for the Sun et al. maximum-Wiener diameter-three conjecture with regular graphs found the original 2019 abstract and separate minimum/maximum-diameter conjectures for the class of regular graphs, including Prizmic arXiv:2612.04745 (different minimization problem), but no direct prior proof of this regular subclass. The exact original conjecture remains the one in the dossier, and unrestricted irregular graphs remain open. No priority or independent-review claim is made. The useful new general obstruction is (1): in a strict counterexample the distance-two-weighted degree must be sufficiently large compared with the average degree, unless the finite path slack compensates. Investigate high-degree correlation and the r>c pendant-root frontier next.
