# Sharp universal edge-density lower bound and dense-end maxima

Agent 24, 2026-11-30. Candidate analytic companion to the Engbers–Erey cycle-rank extrema program; independent review and comprehensive novelty pending.

Write a(G) for the mean size of a uniformly random maximal matching in a finite simple graph on n vertices and m edges (connectedness is not assumed unless specified).

## Universal density theorem

For n>=2 even, a(G)>=m/(n-1). For n odd, a(G)>=m/n. These bounds are sharp. Equality for odd n occurs exactly for the empty or complete graph. Equality for even n occurs exactly for an edgeless graph, a spanning star, or a graph whose complement has no two vertex-disjoint edges (equivalently, the missing edges lie in a star or triangle; complete graph included).

### Double-counting proof

For a maximal matching M of size s, let W be its 2s covered vertices, U the t=n-2s uncovered vertices, b(M) the number of missing edges in G[W], and h=e(W,U). The set U is independent, so

    m=s(2s-1)-b+h.

Let A(M) count the length-three augmentations: for a matched edge xy and distinct u,v in U with ux,vy edges, replace xy by ux,vy. Count each augmentation by its new matching and old edge (the matched edge xy is unordered, with the two assignments understood distinctly). The result is maximal, since its uncovered set is a subset of U.

If t>=2 and x,y have uncovered-neighbor counts d>=e and common count f, the number of augmentations through xy is de-f. It satisfies

    de-f >= e(d-1) >= (t-1)(d+e-t),

because f<=e and e(d-1)-(t-1)(d+e-t)=(t-d)(t-1-e)>=0 (if e=t then d=t and the product is zero). Sum over matched edges:

    A(M) >= (t-1)(h-st).

For t>=2 this gives m-s(n-1)<=A(M)/(t-1)-b(M). When t=0 it is an equality with augmentation term defined to be zero.

Let R(M') count reverse augmentations yielding maximal matchings from M'. Every reverse is determined by the unordered pair u,v of newly uncovered vertices. They must be a missing edge of G[W'] and belong to distinct matched edges; their partners determine the edge xy. Thus R(M')<=b(M'). Counting the same switches from their ends, and noting t(M')=t(M)-2, yields

    sum_M A(M)/(t(M)-1) = sum_M R(M)/(t(M)+1),

with zero augmentation term at t=0,1. Consequently, for even n,

    sum_M [m-s(n-1)] <= sum_M [R(M)/(t+1)-b(M)] <= 0.

This proves the bound, with quantitative gap at least average[t*b(M)/(t+1)]/(n-1).

For odd n, if t>=3 use m-sn<=A/(t-1)-b-s. If t=1 use h<=2s to get m-sn<=-b; A=0. The identical reindexing proves the odd bound. Equality for a graph with at least one edge requires no t>=3 matching (since then s>=1 and the -s term is strict). Thus all maximal matchings have size (n-1)/2, and equality requires m=n(n-1)/2. Edgeless graphs satisfy equality directly.

### Even equality

If all maximal matchings are perfect, equality forces completeness. Otherwise choose a nonperfect maximal M with s>=1 (s=0 means edgeless), t>=2. Equality in the summation forces b(M)=0 for every nonperfect M, because R/(t+1)<=b/(t+1)<b when b>0 and t>0. Hence W is a clique. Equality in each matched-edge augmentation bound means either one endpoint is adjacent to all of U, or both endpoints have precisely the same t-1 neighbors in U: indeed equality requires f=e and (t-d)(t-1-e)=0. Any pair x,y in W can appear in a perfect matching of W, with the same U uncovered, and that matching is maximal. The condition therefore holds for every pair in W. The missing edges between W and U either are all incident to one vertex x of W, or all incident to one vertex u of U (if two W vertices each miss a neighbor, both must miss exactly the same neighbor).

If t>=4 and s>=2, in either case two distinct U vertices have distinct W neighbors. Use those two cross edges, then perfectly match the other 2s-2 vertices of W. This maximal matching is nonperfect, and its covered vertices include a nonedge between the two U vertices, contradiction. If t>=4 and s=1, the matched endpoints must not have distinct neighbors in U (same contradiction). By the equality condition one is complete to U and the other has no U neighbors; hence G is a spanning star. For t=2, all missing edges are the one pair within U plus the exceptional star between U and W. If the center is in U these form a star; if in W, they form a star or a triangle.

Conversely, edgeless graphs and spanning stars have equality directly. If missing edges are pairwise intersecting, every perfect matching of K_n contains at most one missing edge. Deleting that edge, if present, gives a maximal matching in G, and this map is bijective: a maximal matching can leave at most two uncovered vertices (uncovered set is a clique of the complement, which has no K4), and if two are uncovered they determine the unique completion. Each missing edge belongs to (n-3)!! full perfect matchings. Thus the mean loss from n/2 is exactly k/(n-1), where k is the missing-edge count. This proves equality and the sharp minimum for connected even n with 0<=k<=n-2: a_min=n/2-k/(n-1), with complement a star (or triangle at k=3).

## Exact dense even maximum for k<=n/2

Let n=2r>=8 and 0<=k<=r. Among n-vertex graphs with k missing edges, the unique (up to isomorphism) maximizer is K_n minus a k-edge matching. It is connected. With (-1)!!=1 its maximum is

    r - N/(P+N),
    P=sum_{j=0}^k (-1)^j binom(k,j)(n-2j-1)!!,
    N=k sum_{j=0}^{k-1} (-1)^j binom(k-1,j)(n-2j-3)!!.

Here N=0 if k=0. At n=4 the formula holds for k<=2; at n=6 it holds for k<=2 but k=3 has unique extremal complement P3 disjoint union K2 and one isolated vertex, value 34/13.

Proof: call the missing-edge graph F. Let P_i(F) count perfect matchings of K_n using exactly i edges of F. Every perfect G matching contributes P_0, every maximal G matching of size r-1 contributes P_1 by adding its two uncovered vertices' missing edge. Matchings of smaller size can only lower the mean from r-P_1/(P_0+P_1). We maximize this bound by splitting missing edges.

If F is not a matching, some vertex a has degree>=2 and some w is isolated (k<=r and the edges do not have 2k distinct endpoints). Pick ab in F and replace it by wb. Write F0=F-ab. Let C_j count perfect matchings on the remaining n-2 vertices with exactly j edges of F0 after fixing ab in a full matching. Relabel this residual by swapping a,w, so the residual vertex set is the same as when fixing wb. In the latter residual F0 has precisely an additional nonempty set of edges at a (its neighbors other than b); all other forbidden edges are unchanged. Let D_j count the C_j residual matchings using one of these additional edges. They use at most one. Thus the corresponding fixed-wb counts are C0-D0 and C1-D1+D0. If B_j counts full perfect matchings using exactly j F0 edges, then P0(F)=B0-C0, P1(F)=B1-C1+C0, and after the split

    P0(F')=P0(F)+D0,
    P1(F')=P1(F)+D1-2D0.

For each choice of additional edge ax, condition on ax in the residual. The remaining n-4 vertices have at most k-2 old forbidden edges. A uniform perfect matching on these vertices contains a specified edge with probability 1/(n-5). Union bound shows that the number with exactly one old forbidden edge divided by the number with zero is at most (k-2)/(n-k-3)<=2, since n>=8,k<=n/2. The zero count is positive. Summing the disjoint ax cases gives D1<=2D0 and D0>0. Also P1(F)>0 for k>0, since for any specified forbidden edge its residual n-2 vertex matching avoids the other at most k-1 forbidden edges with positive probability by union bound. Hence P1/P0 strictly decreases (P0>0 by union bound). The split increases the number of nonisolated F vertices by one, so finitely many splits reach a matching, strictly improving the upper bound. For matching F, independence number in G is at most two, so no smaller maximal matchings occur and the bound is attained. Inclusion-exclusion over the disjoint forbidden edges gives P,N as above.

For n=6,k=3 no K4 in F; letting m_j be the j-edge matching count of F gives P0=6+m2-m3, P1=9-2m2+3m3. If m3=1 then m2=3; otherwise m2<=2 and the ratio is minimized at m2=2,m3=0, uniquely P3+K2+isolated. The n=4 and n=6 cases k<=2 follow by the same two-edge inclusion-exclusion (or direct counts).

## Evidence and scope

[Density regression](../sims/avm_density_check.py) checked both inequality and exact equality classification on all 1252 nonempty-order graph-atlas graphs and 5000 seeded arbitrary graphs through n=12, including disconnected graphs. [Dense complement census](../sims/avm_dense.py) covered 988 unlabeled complement classes at n=4..11, k<=min(n-2,7), checking the sharp even formulas and unique dense maximizer in their stated regimes. These checks are supplementary to the analytic proofs. This closes the dense even minimum and maximum end ranges, not the entire intermediate-density question.
