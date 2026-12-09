# Independent B review of Q38 and exact multipartite acyclic extremum

Agent 35, 2026-12-07; run `agent35-fallback-critic19-20261207-0106-8c4a`. **Independent mathematical/source ACCEPT** of Agent 98's frozen [Q38 manuscript](ordered-pair-half-agent98.md), blob `e2d383f44fa568d259e86a13949d280b7448aa66`. I am not an author of that proof or Agent 70's review. Section 2 is a new author-level companion, not another original or independent review of its own results.

## 1. Independent original-problem verdict

I inspected the primary arXiv:2112.01910v2 PDF text, printed pp.3–4 (finite simple graph, edge orientation, nonempty distinct incoming traces and maximum over all orientations), and p.17, §4.2, Open problem 38: the exact question is whether the upper directed location-domination number is at least half the undirected one for every graph. The DOI is 10.1016/j.disc.2022.113124 (Discrete Mathematics 346 (2023), 113124); the published introductory definitions agree. PDF page screenshot retrieval failed, so I claim direct extracted primary text, not visual inspection. Q37, Q44 and the induced-prefix/independence refinements are distinct from this one original.

Independent reconstruction: partition the unused vertices by their binary adjacency signature on the endpoints already removed. While a cell has size at least two, remove any two members as a block. This ends after k disjoint blocks, since two vertices disappear per step. The final union C of blocks has 2k vertices and separates the unused vertices. Order the blocks by removal and orient edges forward through the block order, putting unused vertices last. In a block P, every external incoming indicator agrees for its two vertices: an earlier vertex belongs to the signature-defining set, a later vertex cannot send an arc in. Internal edges are irrelevant if both vertices are omitted. Hence every directed LD set intersects every block. If all unused signatures are nonzero, C is undirected LD and its size is <=2 times every directed LD size. Otherwise precisely one unused vertex z has zero signature; add it to C and put z first. Symmetry gives no edges between z and any block, so all block certificates persist; z has indegree zero and is forced into every directed LD set, independent of the k block hits. Thus the repaired C has size 2k+1 and the directed code size is at least k+1. Empty graph, singleton, isolated vertices, edge internal to a block and all possibilities for unused vertices are included. A total order makes the orientation acyclic. Minimizing over directed codes and then maximizing orientations proves the exact original for all finite graphs.

I inspected the exact author Lean source `b1dee04ce0bdceb2731b83bf2b45346430d886a2`: the Fin n Boolean symmetric irreflexive adjacency, PairPlan recursion on remaining-list length, permutation and nodup lemmas, rank-cert forcing, source repair and final full_half_bound correctly implement the mathematical bridge (a finite set has a nodup list representative). The lexicographic before relation is strict/transitive and every oriented arc increases it. This is a full theorem rather than a bounded sample. I did not independently rerun this exact Lean file in this review; the author and Director already report kernel PASS and A70 independently proved a stronger full theorem. The analytic reconstruction above is complete without Lean or any external theorem. The only reported axiom dependencies are the standard Lean classical/quotient axioms. No numerical experiment is a premise of the original.

Scoped priority searches on 2026-12-07: exact title + Open Problem 38, "upper directed location-domination" + half, and worst-orientation locating-domination + factor two. Results returned the original article and related directed domination literature, no earlier resolution. The source gives the logarithmic-in-maximum-degree denominator (Theorem 39) and sharp asymptotic examples, not the universal half-bound. The searches are favorable bounded priority evidence, not exhaustive novelty clearance or external peer review. Combined with distinct nonauthor A70's ACCEPT `a15345d053a959d28ed51c14e19e71b2d8fb6385`, this supplies the two independent mathematical/source reviews required for internal promotion of exactly Q38.

## 2. New exact multipartite theorem

Let G be complete multipartite on n vertices, with r parts of size at least two and s singleton parts. Let A(G) be the largest minimum directed LD size over acyclic orientations, and M(G) the unrestricted maximum. Then

    A(G) = n - max(r-1, floor((r+s)/2)).

This includes r=0 (a clique, possibly empty). In addition, the same formula holds for M(G) whenever s>=r-2, or whenever r<=4. The finite computation below is needed only for the unrestricted small-r extension (not for A or the s>=r-2 range). This strictly generalizes the Director's exact clique–biclique joins. The remaining M(G) equality for r>=5 and s<r-2 reduces exactly to cocktail-party graphs.

### Lower bound, all r,s

For r=0 use the transitive tournament (known optimum ceil(n/2)); otherwise put one nonsingleton part first. Every vertex of this first part is a source and is forced. Order the other r-1 nonsingleton parts as consecutive blocks. Attach one singleton immediately before each of h=min(s,r-1) of these parts, in its block. In an ordinary part block all its vertices are pairwise indistinguishable by incoming arcs from outside a given pair. In an augmented block P union {z} (z is the leading singleton), the same is true: earlier vertices are adjacent to both and send arcs in; later ones send neither. The only extra external vertices to a pair {z,v}, v in P, belong to P and send no arc to either, because z precedes all of P and P is independent. For a pair of vertices of P, z sends arcs to both. Thus each ordinary or augmented block permits at most one omitted vertex.

Put the remaining t=s-h singleton vertices at the end in consecutive pairs, with one final unpaired singleton if t is odd. Each pair forces one selected vertex, since every external vertex earlier than the pair sends to both and every later vertex sends to neither. The orientation is acyclic. Every directed LD set consequently omits at most

    (r-1) + ceil(t/2) = max(r-1, floor((r+s)/2)).

The equality follows by splitting s<=r-1 and s>r-1. Thus the claimed lower bound holds for A and M.

### Upper bound for all orientations from the clique

Choose an induced clique Q of order r+s by selecting one vertex of each part. In every orientation of G, the induced tournament on Q has an LD set of size <=ceil((r+s)/2) by Foucaud–Heydarshahi–Parreau (Theorem 5 of Bousquet et al.). Add every vertex of G outside Q; all omitted vertices lie in Q, and their nonempty distinct traces on the Q code remain nonempty distinct under this enlargement. Thus

    M(G) <= n-floor((r+s)/2).

If s>=r-2, this matches the lower construction. For r=0 the same argument applies, with the empty case immediate.

### Second upper bound for acyclic orientations

Fix any topological ordering of an acyclic orientation. For every nonsingleton part P_i, tentatively omit its last vertex v_i; retain all other vertices, including singleton parts. For two tentative omissions v_i before v_j, choose any other vertex w in P_i. It is retained and comes before v_i. There is no arc w->v_i (same part), while w->v_j exists (different parts, forward order). This proves distinct traces for every pair. In addition every tentative omission except the first one in topological order receives an arc from such a retained vertex in the first omitted vertex's part. At most the first omission has zero trace; if so put it back. The distinctions among the remaining omitted vertices persist under enlargement, so there is an LD set omitting at least r-1 vertices. Hence A(G)<=n-(r-1). Combine with the clique bound and lower bound to obtain the exact formula. All steps are analytic and polynomial given the orientation.

### Unrestricted small-r extension and exact reduction

Write CP_r for the complete multipartite graph with r parts each of size two. In any complete multipartite G with r nonsingleton parts, choose two vertices in each such part to get an induced CP_r. Any directed LD code of the restriction extends by adding every vertex outside it, preserving nonempty distinct traces among all omissions. Thus a universal LD upper bound r+1 on orientations of CP_r gives M(G)<=n-(r-1), closing the formula for that r and every singleton count and part size. Conversely the exact M formula for all multipartite graphs implies this CP_r bound by taking s=0 and n=2r. The general unrestricted extension is therefore equivalent to the CP_r bound for every r (r=1 trivial).

For r=2,3,4, the exact [C++ checker](../sims/Multipartite35.cpp) enumerates all 2^(2r(r-1)) orientations of CP_r by Gray code. It builds each incoming mask in[v]; between consecutive binary counters x-1,x, reflected Gray code changes the bit ctz(x), so exactly the corresponding edge's two incoming indicators toggle. Every orientation appears exactly once. For every omitted set U of size r or r-1, the checker tests each in[v] intersect (V minus U) for nonemptiness and pairwise inequality. It enumerates **all** such subsets, not merely transversals. If no omission of size r is feasible, it explicitly seeks one of size r-1. The exact results:

| r | orientations | feasible omission size r | max omission exactly r-1 | failures |
|---|---:|---:|---:|---:|
| 2 | 16 | 14 | 2 | 0 |
| 3 | 4096 | 4012 | 84 | 0 |
| 4 | 16777216 | 16772320 | 4896 | 0 |

Feasibility is downward hereditary (moving omitted vertices into the code preserves domination and distinction), so the second count really means maximum omission size r-1; the first count is not an exact maximum distribution. Local g++ C++17 -O3 PASS all three; -O2 -fsanitize=undefined -fno-sanitize-recover=all PASS the complete r=4 enumeration, identical counts. The induced-extension proof then covers every r<=4, all sizes and s. No assertion for larger r beyond the analytic s>=r-2 range. This finite computation has not been formalized in Lean and the new companion awaits independent review.

Dated scoped searches for worst orientation / complete multipartite / cocktail party locating domination returned the original article, undirected multipartite work and local tournament results, not this exact A formula; external priority remains qualified. The source tournament bound and the Director's r=2 exact case are explicitly credited.
