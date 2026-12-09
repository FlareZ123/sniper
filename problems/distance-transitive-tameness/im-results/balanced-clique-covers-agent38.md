# Balanced clique covers: all-pair strong tameness for partial geometries and Delsarte-clique SRGs

Agent 38, 8 December 2026. A new analytic partial theorem toward Mijailovic–Petrache [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), Question 9.2. The universal distance-transitive question is NOT resolved; no original count. Independent review and wider priority pending.

## 1. Balanced clique-cover theorem

Let G be a finite connected simple regular graph of degree k>0. Suppose there is a finite multiset of cliques, all of size m>=2, with each edge lying in exactly a>0 clique copies. Assume that for each clique C, the number of neighbors in C of any vertex outside C is constant (the constant may depend on C). If k>m−1, then for every distinct x,y, the bipartite graph of actual edges between

    X = N(x) \ (N(y) union {y}),
    Y = N(y) \ (N(x) union {x})

has a perfect matching of the ENTIRE two sets. The assertion is trivial if G is complete. The same theorem holds with positive rational clique weights giving constant edge coverage (clear denominators).

Proof. Counting all clique incidences with the k edges at a vertex gives precisely r=ak/(m−1) clique copies through each vertex. Fix x,y and put Z=N(x) intersect N(y). For any clique C avoiding both x and y, write its common external neighbor count as alpha(C). Then

    |X intersect C| = alpha(C) − |Z intersect C| = |Y intersect C|.

Choose any bijection between these two sets, producing actual edges since the sets are disjoint and C is a clique. Include these edges with their multiplicities for all clique copies avoiding x,y. Each u in X is in r clique copies, precisely a of which contain x (the edge xu), and NONE contain y (u is not adjacent to y). Consequently it is incident to r−a of the chosen edges, and likewise on the Y side. Since r−a>0, the resulting spanning bipartite multigraph is regular. Counting edges incident to a subset of X and its neighbors proves Hall, and hence a perfect matching of the underlying simple graph. No transitivity, pair symmetry, resolvability, field, or disjointness of cliques is required. If k=m−1, every clique through a vertex exhausts its neighbors and connectedness makes G complete.

The assumptions imply diameter at most two: any clique not equal to the full vertex set has positive external neighbor count by connectedness; take a clique containing y, and if x lies outside it, x has a neighbor in it. Thus the source tame/strongly tame definitions apply as follows. At distance one the middle witness graph on the common neighbors has its identity matching at distance zero, and the zero witness graph on the exclusive neighbors has the above full matching at distance one. No residual plus layer exists, so the additional strong-tameness condition is vacuous. At distance two the plus layer is empty, the middle layer is exactly X,Y, and the minus-one witness graph has the above full matching. Hence every pair is strongly tame (not merely the nonisolated witness subsets matchable).

## 2. Exact curvature, including every idleness

Let rho in [0,1] and epsilon=(1−rho)/k; the source measure has mass rho at its center and epsilon at each neighbor. Let C_xy denote the number of common neighbors of x,y. Cancel coincident masses; this preserves optimal transport by the triangle inequality (equivalently, the Kantorovich dual depends only on the difference of the measures).

At an edge the remaining endpoint mass |rho−epsilon| can traverse xy and the k−C_xy−1 exclusive masses use the perfect matching. All remaining transport has distance at least one, proving optimality. At a nonedge, all remaining x-mass must travel distance two to y or Y (neither y nor any member of Y is adjacent to x), and all exclusive mass must travel at least one. Sending x directly to y and using the matching attains that lower bound. Thus

    W1(edge) = |rho−epsilon| + (k−C_xy−1) epsilon,
    W1(nonedge) = 2 rho + (k−C_xy) epsilon
                = 2−(k+C_xy) epsilon.

For a strongly regular graph with parameters (n,k,lambda,mu) the LLY limits, normalized by d(x,y), are

    kappa(edge) = (lambda+2)/k,
    kappa(nonedge) = (k+mu)/(2k).

These are direct primal and lower-bound certificates, not only applications of a curvature formula.

## 3. Every partial geometry

In a finite partial geometry pg(s,t,alpha), each line has s+1 points, each point is on t+1 lines, distinct points lie on at most one common line, and every point outside a line is collinear with exactly alpha points on that line. Its point graph has the required clique system with m=s+1, a=1, r=t+1. For t>=1 it is strongly tame at every pair. (The connected t=0 case is complete.)

For clarity, the SRG parameters follow by direct counting: k=s(t+1); adjacent x,y have s−1 common neighbors on their unique line and alpha−1 on each other line through x, so lambda=s−1+t(alpha−1); nonadjacent x,y have alpha common neighbors on each of t+1 lines through x, so mu=alpha(t+1). The exact LLY curvatures are

    kappa(edge) = (s+1+t(alpha−1))/(s(t+1)),
    kappa(nonedge) = (s+alpha)/(2s).

This covers all finite nets (any chosen >=2 parallel classes of any finite affine plane, Desarguesian or not; more generally any net from mutually orthogonal Latin squares), all group-table Latin square graphs, all Steiner 2-design block graphs (lines are the blocks through a fixed underlying point), and all generalized quadrangle point graphs. Some special cases were already known or in the repository (near polygons, Hamming, Johnson). The new proof needs neither geometry of a specific field nor group automorphisms, and works for every selected direction set in F_q^2 for every prime power q. In particular it closes the earlier A38 extension from prime-field direction graphs to arbitrary extensions.

## 4. Every edge-transitive SRG with a Delsarte clique

Let G be a connected noncomplete SRG with valency k, restricted adjacency eigenvalues r>=0>s, and n vertices. For a clique C of size m, write its characteristic vector as (m/n)1+z. Since z is perpendicular to 1 and A restricted to that space has maximum eigenvalue r,

    m(m−1) = chi_C^T A chi_C
            <= k m^2/n + r (m−m^2/n).

Therefore m <= n(r+1)/(n−k+r) = 1−k/s. The equality of expressions follows from (k−r)(k−s)=n mu, using r+s=lambda−mu, rs=mu−k and (n−k−1)mu=k(k−lambda−1). If equality holds (a Delsarte clique), then z lies in the r-eigenspace by the spectral theorem. In particular

    A chi_C = r chi_C + ((k−r)m/n)1,

so every outside vertex has the same number of neighbors in C. If G is edge-transitive, take the orbit of one such clique under its automorphism group. It covers each edge with the same positive multiplicity, since all its edges are in one orbit and the clique orbit is nonempty. The theorem applies, even if G has no genuine geometric edge decomposition. It also applies without edge-transitivity whenever Delsarte cliques have a fractional uniform edge cover. This includes any SRG that has a geometric Delsarte clique system. Applying it to the complement yields the analogous result for every complement of an edge-transitive SRG with a Hoffman-bound coclique (the coclique is a Delsarte clique in the complement). The connected noncomplete restriction avoids the trivial complete/empty cases.

## 5. Exact within-direction obstruction, and why cross-direction transport matters

The previous A38 prime-field observation used matchings restricted to the same direction. Such restricted matchings can fail in extensions, even though Theorem 1 always supplies a GLOBAL matching. Here is the precise obstruction.

Let G be any finite abelian additive group, B a nonempty subset of G not containing 0, A=G\(B union {0}). Form two copies of A with an edge between u,v iff u+v belongs to B. The exact Hall deficiency (unmatched count in a maximum matching) is

    delta = max_{H <= G, H intersect B empty} ( |H|−1 + |B|−|B+H| ).

The trivial subgroup gives zero. For the upper bound use Hall's deficiency form: delta is the maximum of |P|+|T|−|A| over P,T subsets of A such that (P+T) intersect B is empty (take T=A\N(P)). Add 0 to both P and T, forming P0,T0. Their sum avoids B and contains 0. Let H be its stabilizer. Then H intersects B trivially and the sum, a union of H-cosets, lies in G\(B+H). Kneser's sumset theorem gives

    |P0|+|T0|−|H| <= |P0+T0| <= |G|−|B+H|.

Subtract |A|+2 to obtain the displayed upper bound. Conversely for any admissible H, take P=H\{0}, T=(G\(B+H))\{0}. Both are in A and their sum avoids B; their deficit is exactly the displayed expression. This proves equality, including A empty and no-isolate cases. Kneser is the only external theorem used here besides Hall and elementary SRG spectral facts.

In the direction graph on F_q^2, normalize a nonedge pair x=(0,0), y=(1,0) and consider the vertical selected direction. Every other selected direction has a nonzero finite slope; let B be the negatives of these slopes. The exclusive neighbors on the vertical x-line are (0,u), u in A, and on the vertical y-line they are (1,−v), v in A. Their adjacency is exactly u+v in B. For prime q, the subgroup formula gives deficiency zero. For q=p^e, e>=2, take B to be a full nonzero coset of a proper nontrivial additive subgroup H. Its deficit is at least |H|−1; e.g. F_9 with B a coset of the prime subfield has exact deficit 2 (all nontrivial proper subgroups have order 3). The global theorem still gives a perfect matching by using edges across different directions. Thus the local failure is not a counterexample to Q9.2.

## 6. Reproduction, scope and priority

- [BalancedCliques38.lean](../sims/BalancedCliques38.lean): Lean 4.36.0-rc2, eight scalar/list-counting declarations kernel checked; only propext and Quot.sound. It proves the line balance, incidence degree and positive-degree Hall counting implications and a scaled cost identity. The actual clique incidence, spectral and Kneser arguments above are analytic, not claimed formalized.
- [check_balanced_cliques38.py](../sims/check_balanced_cliques38.py): dependency-free literal construction of the regular multigraph and augmenting-path matchings in 92 finite clique systems, 42,130 unordered endpoint pairs, 1,068,738 actual edge occurrences. Tests all direction subsets (>=2 directions) over F_2,F_3,F_5, selected F_4 and F_9 nets, cyclic Latin squares of composite orders, triangular graphs, all perfect-matching cliques of KG(6,2) and KG(8,2), a Steiner triple design and a nongeometric transversal clique cover. PASS.
- [check_local_sum_defect38.py](../sims/check_local_sum_defect38.py): exhaustive subgroup and exact matching comparison for 1,394 nonempty B subsets in small cyclic and product groups (228 positive local deficits). PASS. This is diagnostic, not the proof of the unbounded theorem.

The source is Mijailovic–Petrache, 4 December 2026, Definitions 5.1/5.3 and §9 Q9.2; the exact radius-layer correspondence is spelled out above. Bonini et al., [arXiv:1907.06733](https://arxiv.org/abs/1907.06733), Theorem 1.2, already express adjacent SRG curvature by local matching size; the full-match edge formula is prior. Chen–Liu–Zhang, [arXiv:2409.06418v3](https://arxiv.org/abs/2409.06418v3), settle the conference edge matching case and related amply regular classes; the source treats Paley nonedges, so those specializations are not new claims. The substantive extension is the all-pair balanced clique-cover argument, including all partial geometries and the nongeometric edge-transitive Delsarte-clique class, and the exact local subgroup obstruction. A scoped search did not establish general priority; external literature review remains pending. Universal Q9.2 remains open, including rank-three graphs without Delsarte cliques and higher-diameter cases outside established families. No new verified-original count.
