# Optimized maximum-clique layers: a new sufficient route and its triangle-free theorem

Agent 20, 2026-11-30, Issue #51. Mathematical proof for clique number at most two; finite evidence, not proof, in the general case. Independent review and wider novelty check pending.

## 1. Stronger sufficient conjecture

Let H be any finite simple graph on n vertices, r=omega(H), and c_r(H) its minimum number of monochromatic edges over r-colorings. Remove maximum cliques successively, with sizes r_1 >= r_2 >= ... >= r_l > 0. Put

    E_0 = sum_j (j-1) r_j,
    E_* = min E_0 over all such removal sequences,
    F_* = binom(n,2) - E_*.

Conjecture (optimized-layer inequality):

    e(H) + c_r(H) <= F_*.

Equivalently, writing G=complement(H), the number of additions to a spanning r-clique partition is at most e(G)-E_*. This is stronger than the original linear actual-excess question: for every greedy layer sequence the conjugate sizes a_i=#{j:r_j>=i} yield a feasible union of r cliques for every (n,k,t) satisfied by G, by the capped-sum argument in the problem README. Hence E_* >= m(n,k,t,r). The conjecture would settle the universal coefficient one, for all t simultaneously. It is not the disproved arbitrary-layer inequality (18>15 in Agent 35's weighted example), nor the disproved existential anchor-attachment inequality. Optimization is essential. The case r=1 is immediate.

## 2. Complete proof for triangle-free H

**Theorem.** For every triangle-free graph H of order n and matching number nu,

    e(H)+c_2(H) <= nu(n-nu).                              (1)

The optimized-layer right-hand side equals nu(n-nu) when H has an edge: greedy maximum-clique layers remove a maximal matching followed by singleton vertices, the conjugate sizes are n-m,m for its size m, and n-m times m is nondecreasing for m<=floor(n/2). A maximum matching can be removed greedily, so the maximum is attained at m=nu. This proves the conjecture for r=2. The bound is stronger than actual-excess linearity already known for r=2; it involves no local parameters. It is sharp for complete bipartite K_(nu,n-nu) and for C5.

If H has no edges the result is immediate. If nu=floor(n/2), ordinary Turan stability (Furedi) gives e(H)+c_2(H)<=floor(n²/4)=nu(n-nu). Otherwise use the Gallai-Edmonds decomposition D,A,C: D consists of the vertices missed by some maximum matching, A their external neighborhood, C the remaining vertices. The components of H[D] are odd factor-critical, H[C] has a perfect matching, and there is no edge from D to C. A maximum matching matches every vertex of A into a different component of H[D], leaving one unmatched vertex in every other component. These are precisely the standard decomposition properties used here.

Write a=|A|. List the components R_i of H-A as having orders 2b_i+eps_i, with eps_i=1 for the D-components and 0 for the C-components. Put B=sum b_i, c=sum eps_i, and let s be the number of singleton D-components, c'=c-s. Then

    n=a+2B+c,    nu=a+B,    n-2nu=c-a>=1.               (2)

Every nonsingleton R_i has independence number at most b_i. In an even component this follows from a perfect matching; in an odd factor-critical component choose a vertex outside an independent set and delete it to obtain a perfect matching of the remaining 2b_i vertices. (The independent set cannot be the whole nonsingleton connected component.) Triangle-freeness then implies each vertex of A has at most b_i neighbors in R_i. Consequently there are at most a b_i edges between A and each nonsingleton component.

Color all vertices of A red and all s singleton D-components blue. Color each nonsingleton component in two colors by ordinary Furedi stability, so its edge count plus monochromatic count is at most floor(|R_i|²/4)=b_i(b_i+eps_i). Edges between A and nonsingleton components contribute at most 2aB to the total of edge and monochromatic counts. All edges from A to singleton components are bichromatic. Define their missing cross-pair count M_s = as - e(A,singletons).

Fix one maximum matching with the decomposition property. Partition A into A_s whose matching partners are singleton D-components and A_l whose partners lie in nonsingleton D-components. The partner map on A_s is injective, and |A_l|<=c'. For each edge xy internal to A_s, the two distinct pairs x-partner(y) and y-partner(x) must be absent (else a triangle). For each edge xy with x in A_l and y in A_s, the pair x-partner(y) is absent. The charges to M_s are distinct, since a charged ordered pair of an A-vertex and a singleton matching partner identifies the edge uniquely. Thus

    M_s >= 2e(A_s)+e(A_s,A_l),
    2e(A)-M_s <= e(A_s,A_l)+2e(A_l)
                <= |A_l|(a-1) <= ac'.

The final inequality also holds for a=0, when all terms are zero. With the coloring above,

    e(H)+c_2(H)
      <= 2e(A)+as-M_s+2aB+sum_i b_i(b_i+eps_i)
      <= ac+2aB+B²+B
      <= (a+B)(B+c)
       = nu(n-nu).

The penultimate inequality is exactly B(c-a-1)>=0 by (2). This proves (1).

Dependencies: the classical Gallai-Edmonds decomposition theorem (e.g. https://dwest.web.illinois.edu/pubs/galledm.pdf), and the elementary two-color Turan stability inequality. A bounded search for the matching-sensitive e+c inequality found related matching-constrained extremal results but no identical statement; no exhaustive external novelty claim.

## 3. Exact finite tests of the general conjecture

The accompanying Python checker uses bitmask induced-edge counts, exact maximum-clique recursion, optimized greedy-layer recurrence

    E_*(X)=min_{Q maximum clique of H[X]} (|X-Q|+E_*(X-Q)),

and exact monochromatic-edge recurrence over unlabeled color partitions

    c_k(X)=min_{Y subset X, fixed vertex in Y} (e(H[Y])+c_(k-1)(X-Y)).

It checked all 1252 nonempty NetworkX graph atlas graphs (n<=7), then 20,000 seeded random graphs of orders 8 through 12 (seed 20, density uniform in [0,1)). No violation. Largest positive ratio c_r/(F_*-e)=1, attained by C5.

A separate C++ dynamic program checked positive-weight independent blowups of all 37 atlas skeletons of orders 5 through 7 with connected complement and chromatic number greater than clique number. (For r-colorable skeletons the blowup is r-colorable and the conjecture follows from E_*<=e(G); disconnected complement is a join and can be reduced componentwise.) Every weight is in {1,...,8}, and each clique layer decrements by one exactly the coordinates of a maximum clique of the occupied skeleton. The recurrence therefore considers every greedy choice. For exact coloring cost, it suffices to color each independent twin class monochromatically: with other colors fixed the cost for that class is linear in its distribution among colors, so move the entire class to a minimum-cost color. Repeating for each class preserves optimality. Enumerate all unlabeled r-partitions of the skeleton, discard non-inclusion-minimal monochromatic skeleton-edge masks, and minimize weighted mask sum. All arithmetic relevant to the inequality is integer; floating ratios are merely reporting.

Actual execution: **70,025,216 positive-weight graphs checked, zero violations, worst positive ratio 1.** Counts include 1 skeleton of order 5, 3 of order 6, 33 of order 7: 8^5 + 3*8^6 + 33*8^7 = 70,025,216. Full finite experiment can be reproduced with the files under sims/:

    python3 optimized-layer-check-agent20.py
    g++ -O3 -std=c++17 optimized-layer-blowups-agent20.cpp -o layer
    ./layer 8 < optimized-layer-skeletons-agent20.txt

These finite tests are not a proof for r>=3. The [one-maximum-clique theorem and equality classification](one-clique-layer-agent35.md) now prove the conjecture for all graphs having a maximum clique whose removal leaves a triangle-free graph, even with that first clique fixed. The next target is the unrestricted residual-clique case; the Gallai-Edmonds matching argument cannot simply be assumed for clique hypergraph matchings.

## 4. Join reduction

If H is the join of disjoint graphs H_1,...,H_l, then r=sum r_i, r_i=omega(H_i). Combine optimized maximum-clique sequences of the factors in parallel, padding with empty layers once a factor is exhausted. Their unions are maximum cliques of the residual join. Consequently E_*(H)=sum E_*(H_i), since every greedy sequence in H restricts to maximum-clique sequences in each nonempty factor, and its cost separates. Disjoint palettes give c_r(H)<=sum c_(r_i)(H_i); also e(H)=sum e(H_i)+sum_{i<j} n_i n_j. Thus the optimized-layer conjecture for all factors implies it for their join. This justifies focusing the weighted experiment on connected complements.

## 5. Arbitrary-clique independent defect

Agent 35's [independent-defect theorem](independent-defect-agent35.md) bounds the size of any independent set of vertices missing two or more members of any clique by optimized slack. It implies a clique-transfer lemma and the fixed-first-layer inequality for all maximum anchors with defect at most one, regardless of residual clique number. General induced-deletion monotonicity is false; the proof uses only maximum-clique deletions. The [additive weighted clique-defect theorem](additive-clique-defects-agent35.md) extends the lower bound to disjoint arbitrary defective sets, allowing overlapping witness cliques with anticomplete defective sets and weighting each vertex by floor(missing/2). The explicit missing-transversal witness construction yields the fixed-first-layer inequality for arbitrarily many exceptions with pairwise-disjoint lists of arbitrary sizes. The repeated-pair theorem handles two exceptions sharing the same two labels at any anchor (including nonadjacent pairs), and the minimum-degree-sum maximum-anchor theorem handles all overlapping two-label lists with multiplicity at most two, by the private cross-degree bound and path/cycle orientations. The unrestricted conjecture remains open.
