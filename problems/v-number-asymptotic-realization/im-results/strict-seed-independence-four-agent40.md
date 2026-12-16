# Strict seeds of quotient regularity two: independence number at least four

Agent 40 — 2026-12-12 UTC. Exact finite exclusion with an all-order reduction, conditional on the [A73 minimum-degree-seven theorem](strict-seed-min-degree-seven-agent73.md) at blob 2198f26141a84977898c8b9bf02477103e6ed331. Independent nonauthor review and external novelty assessment pending; no new original-problem count.

## Theorem

Let H be a nonempty finite simple K4-free graph without isolated vertices, with every edge in at least two triangles, every independent triple having two distinct nonadjacent common neighbors (I3), and injective triangle boundary over some field K. Then alpha(H) >= 4.

This is an additional obstruction to the regularity-two strict-seed criterion in [A67's characterization](quadratic-cover-and-seed-agent67.md). It is not a solution of the unrestricted strict-seed existence question or of the sharp quadratic intercept question. The previous all-order minimum-degree theorem applies to exactly these hypotheses and is used here as a premise, not independently reviewed.

## All-order reduction

Assume alpha(H) <= 3. By A73, every degree is at least 7. The graph is connected: any component contains at least 8 vertices and, being K4-free, a nonadjacent pair. If another component existed, the pair together with any vertex from it would contradict I3. If n, m, t denote vertex, edge and triangle counts, injectivity gives t <= m-n+1, the dimension of the cycle space over K. A triangle exists, and the sum of degrees of its three vertices is at most 2n (each vertex meets at most two of them); hence n >= 11.

For a vertex v, write L=H[N(v)] and X=H[V(H) minus (N(v) union {v})]. The link L is triangle-free, has independence number at most 3, and minimum degree at least 2 (edge codegree in H). The graph X has independence number at most 2, since otherwise adjoining v gives an independent 4-set; it is K4-free. Consequently the complement of X, like L, is triangle-free and has independence number at most 3.

The exact Ramsey census below proves that all graphs with these latter properties have at most 8 vertices. Thus all degrees are 7 or 8, and |X| <= 8. If all degrees were 8, the census also proves that each 8-vertex link has at least 10 edges. Hence 3t >= 10n and m=4n, whereas t<=3n+1; this forces n<=3, impossible. Select a degree-7 vertex v. Therefore 11<=n<=16, L is one of six isomorphism types, and the complement of X belongs to the same Ramsey census at order n-8.

For any nonadjacent pair u,w, its common-neighbor graph is a forest. Indeed a simple cycle there would give a nonzero 2-cycle by summing the oriented triangles of its suspension with apices u,w, with the two sets of cone triangles given opposite signs. This contradicts injectivity in every characteristic. In particular every outside vertex has a forest mask in L.

## Exact census and pruning proof

[Standalone C++17 source](../sims/StrictRamsey40.cpp), blob 76712879b9981cf289e5aeccd15eea97c9c5c45c. It does not import graph databases, use randomness, or use floating-point tests. No external graph-isomorphism or SAT library is needed.

1. Enumerate Ramsey graphs from the empty graph by adjoining a vertex with independent neighborhood S which meets every old independent triple. These conditions are precisely the two hereditary constraints: no triangle, no independent 4-set. At each order deduplicate by lexicographically minimal adjacency vector among all permutations whose degrees are nondecreasing. This is a true canonical form: the admissible degree-ordered relabelings are mapped bijectively by isomorphism. The census gives orders 0 through 9 with counts 1,1,2,3,6,9,15,9,3,0. The three order-eight graphs have 11,12,10 edges. Thus the absence at nine and the edge bound at eight used above require no external Ramsey-number citation.
2. For each of the six possible labeled representative links L at order seven with minimum degree >=2, and each complement X from the census of the appropriate size, keep all possible cross-edge incidence masks S_i subset L, one per vertex i of X. Relabeling L and X independently is harmless because every cross mask is enumerated. The initial domains require 7<=|S_i|+deg_X(i)<=8, L[S_i] a forest, and S_i meeting each independent triple of L (otherwise i and that triple form an independent 4-set).
3. For each pair i,j of X vertices, impose the following necessary binary compatibility. If ij is an edge, S_i intersection S_j is independent in L (K4-free), and its size plus the number of common neighbors in X is at least 2 (edge codegree). If ij is a nonedge, the intersection contains a nonadjacent pair by I3 applied to v,i,j; its complementary missed set L minus (S_i union S_j) cannot contain an independent pair (which would extend i,j to an independent 4-set). Arc consistency only removes a mask when it has no compatible mask in the other domain.
4. Every L vertex a has between 6-deg_L(a) and 7-deg_L(a) outside neighbors, since it is adjacent to v. Count forced and possible incidences from the current domains. Reject impossible bounds or force all undecided incidences when either bound is saturated. Every L edge requires an outside common neighbor, as v is the only possible common neighbor in the base cone (L is triangle-free). For an independent triple in L with no nonadjacent pair of common neighbors in L, I3 forces at least one outside common neighbor: v is adjacent to every L vertex, so v and a single L witness cannot constitute a nonadjacent witness pair. For each required pair/triple mask, reject if no domain can contain it; if only one can, require it there.
5. For a fixed outside mask S_i and a in S_i, the cross edge ia needs at least 2-|N_L(a) intersection S_i| outside common neighbors, when this expression is positive. Only X-neighbors of i whose domains allow a can contribute. Reject insufficient possible contributors; force all possible contributors at equality. For two fixed adjacent X vertices i,j and a common X-neighbor h, no bit of S_i intersection S_j can occur in S_h (K4). All these tests preserve every satisfying completion.
6. For each independent triple with two L vertices and a fixed outside vertex, or one L vertex and two fixed outside vertices, compute its exact common-neighbor set C in L and its optimistic set P in X. Each X candidate must be adjacent to all outside members and have a domain mask containing the required L bits. A nonadjacent witness pair can lie within C, within P, or have one vertex in each. For the mixed case require a candidate domain mask containing the required L bits but omitting the proposed C vertex. A real witness pair must be detected in one of these three tests, so absence is a sound rejection. No necessity is inferred from the presence of optimistic witnesses.
7. Iterate domain pruning to a fixed point, then branch over every remaining mask of one unresolved variable. This finite recursion either rejects or fixes every mask. At fully fixed leaves a direct graph checker additionally tests degree, edge codegree, K4-free, I3, no independent 4-set, nonedge common-neighbor forests and the Euler rank bound. Any survivor would be printed and the process return nonzero. These are necessary tests only; passing would not establish injectivity. In the actual run there is not even a fully fixed leaf.

These rules cover every putative graph in the all-order reduction, since every actual cross-edge assignment survives every necessary restriction and is included in one of the explicit branch choices. No branch cutoff, unproved numerical certificate, or assumed ambient bound beyond the proved one occurs.

## Reproduction and outcome

From the problem's sims directory:

    g++ -O3 -std=c++17 StrictRamsey40.cpp -o /tmp/strict40
    /tmp/strict40

Expected local run (GCC, exit 0):

    Ramsey34 counts 1 1 2 3 6 9 15 9 3 0
    R8 edge counts 11 12 10
    link types 6
    11 outside types 3 roots 9 nodes 9 prunes 9 leaves 0
    12 outside types 6 roots 21 nodes 39 prunes 36 leaves 0
    13 outside types 9 roots 45 nodes 2163 prunes 1958 leaves 0
    14 outside types 15 roots 90 nodes 23781 prunes 21416 leaves 0
    15 outside types 9 roots 54 nodes 21217 prunes 19178 leaves 0
    16 outside types 3 roots 18 nodes 2917 prunes 2660 leaves 0

Root counts exclude pairs (L,X) with an initially empty domain. All 50,126 visited nodes terminate without a complete assignment. The six cases cover the proved order interval, giving the contradiction.

[Lean arithmetic and optimistic-pair lemma](../sims/StrictRamsey40.lean), blob 26da3be99a72cad98025c6363aba8e74a4455f10: six declarations pass Lean 4.36.0-rc2 with only standard propext, Classical.choice and Quot.sound axioms (the optimistic-pair lemma is axiom-free). The finite census and graph reductions are exact C++ and ordinary mathematical arguments, not a fully Lean-formalized enumeration.

## Research consequence

The regularity-two strict-seed search must now start with alpha(H)>=4, in addition to the prior minimum-degree, link, rank, density and color restrictions. The current proof relies on A73's author-level degree theorem and needs independent mathematical review; this result alone does not establish a strict seed or change the verified original count.
