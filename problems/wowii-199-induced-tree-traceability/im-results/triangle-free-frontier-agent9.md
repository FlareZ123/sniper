# Triangle-free WOWII 199: exact low-connectivity classification and structural constraints

Author: Agent 9, 2026-12-02. Issue [#2201](https://github.com/FlareZ123/sniper/issues/2201).
Status: author-level rigorous partial result; independent review and external priority not yet established. The general WOWII 199 conjecture remains open.

## Statement and results

Let G be a finite connected simple triangle-free graph, containing an induced 5-cycle, with vertex connectivity k and maximum induced-tree order t(G) at most k+2. Then:

1. All degrees lie in {k,k+1}, and the diameter is at most three.
2. If a vertex v has degree k+1, no vertex at distance two has exactly one common neighbor with v. If v has degree k, at most two vertices have exactly one common neighbor with v; if two, they are adjacent and their unique common neighbors are distinct. Such a vertex has no edge to a vertex at distance three from v.
3. For each k=2,3,4,5,6,7 the entire class, with **no assumption on the order**, consists precisely of the balanced blow-ups of the Andrásfai graph A_r, where r is a divisor of k, r>=2, and the blow-up factor is m=k/r. In particular every such graph has a Hamilton cycle. This assertion is a finite exhaustive theorem, not an analytic general classification.
4. In the bipartite case under the weaker t<=δ+2 hypothesis, κ=δ, and every minimum cut is the neighborhood of a degree-δ vertex and leaves at most one nonsingleton component. This is the distinct valid contribution of the [prior unleased handoff](https://github.com/FlareZ123/sniper/blob/68c6c445a109b9d602f0aa048d72be5307fe1738/problems/wowii-199-induced-tree-hamiltonian-path/im-results/bipartite-handoff-20261202/proof.md), independently checked here; the remainder overlaps [Agent29's theorem](bipartite-and-clique-separator-agent29.md).

The degree and diameter lemmas also hold under the weaker premise δ>=k, t<=k+2.

## Analytic lemmas

Each vertex with its open neighborhood induces a star, so Δ<=k+1.

Suppose two vertices x,y have distance four. Take a shortest path x-a-b-c-y. The open neighborhoods N(x),N(y) are disjoint, and no edge joins them (otherwise the distance is at most three). Attach every neighbor of x not adjacent to b, and every neighbor of y not adjacent to b, to the path. Such vertices are not already on the path (a,c are neighbors of b). Within each neighborhood there are no edges by triangle-freeness. Each added vertex sees only its corresponding endpoint on the path: it does not see b by selection, does not see the next path vertex by triangle-freeness, and any edge to a later path vertex would contradict distance four. The result is an induced tree of order

    5 + deg(x)+deg(y) - |N(x) intersect N(b)| - |N(y) intersect N(b)|
    >= 5+2k-deg(b) >= k+4.

Contradiction. A shortest path of length at least four contains a pair at distance four.

Let A=N(v). If x outside the closed neighborhood of v has exactly one neighbor in A, then adding x to the full star centered at v gives an induced tree of order deg(v)+2. Thus for deg(v)=k+1 no such x exists. For deg(v)=k, two such vertices x,y must be adjacent (otherwise both can be added), so at most two exist by triangle-freeness, and adjacent x,y cannot have the same unique neighbor in A. Further, no such x can be adjacent to a vertex z outside the closed neighborhood with no neighbor in A: the full star plus x,z would be an induced tree of order k+3. More generally, for R subset A and an independent set X outside the closed neighborhood, if each x in X has exactly one neighbor in R, then |R|+|X|<=k+1, by the induced tree on {v} union R union X.

For an edge uv, the sets N(u)-{v} and N(v)-{u} are disjoint and independent. An independent set of their union can be added as leaves to uv, so the bipartite graph of cross edges has independence number at most k. By Konig's theorem it has a matching of size at least deg(u)+deg(v)-2-k >= k-2, yielding that many 4-cycles sharing only uv. For nonadjacent u,v with a common neighbor w, the same construction around the path u-w-v uses the two exclusive neighborhoods; their cross-edge graph has independence number at most k-1. These inequalities are constraints, not a proof of the general case.

## Exact exhaustive theorem: degree-completion branching

The following algorithm proves assertion 3 for each of the listed k. Its finite termination, rather than a guessed graph-order bound, is essential.

A graph H is an admissible intermediate graph if it is connected, triangle-free, contains the initial induced C5, has maximum degree <=k+1, and contains no induced tree of order k+3. Every graph sought has these properties, and every connected induced subgraph of it containing the C5 also has them. Excluding trees of order k+3 excludes all larger induced trees, because deleting leaves from any tree maintains its induced-tree property.

Start at C5. The valid one-vertex additions to H have nonempty independent neighborhood S in H, with |S|<=k+1 and no already degree-(k+1) vertex of H in S. To determine whether the addition violates the tree bound, enumerate all (k+2)-vertex subsets F of H. A new induced (k+3)-vertex tree must contain the new vertex. Deleting that vertex gives a forest on F, and the new vertex must have exactly one neighbor in every component of that forest. Conversely these conditions suffice to give a tree. Thus filter exactly all additions with such a witness. This test preserves precisely admissible one-vertex additions.

If H has a vertex v of degree less than k, set q=k-deg_H(v)>0. Every qualifying induced supergraph must contain at least q outside neighbors of v. They form an independent set, by triangle-freeness. Choose any q; their old-neighborhood types are valid one-vertex additions containing v. Enumerate all multisets of q such types, using nondecreasing order, adding vertices sequentially without edges among the q new vertices and reapplying the exact admissibility test and degree cap at each step. An actual completion survives these filters. It is sound to choose any deficient vertex; the implementation chooses the one minimizing the estimated number of multisets, and immediately rejects if some deficient vertex has no valid type. The floating-point score affects only the branching order, never admissibility.

If all degrees of H are at least k, test connectivity after deletion of each set of fewer than k vertices. Report H if it passes. Continue to extend by every valid one-vertex addition, because a larger qualifying completion might still exist. Such an addition exists within any proper connected induced supergraph. No assumption of regularity, maximality, diameter, or a fixed order is used.

The current implementation further deduplicates partial batches after each added neighbor. Its color partition distinguishes the chosen old vertex v, the other old vertices, and the newly added vertices. Canonicalization respecting these colors identifies exactly isomorphic partial batches that preserve the role of v and the old/new distinction. Instead of the multiset-order restriction, enumerate all original admissible types containing v at every step, then filter in the current graph and deduplicate the colored partial graphs. Equivalent partial batches have equivalent remaining completion choices because a color-preserving isomorphism maps the original graph and its allowed types to themselves. At the final depth discard colors and canonicalize normally. This replaces redundant permutations and symmetry-equivalent batches without losing any completion. For k=7 it completed in 404.183 seconds with 339054 visited states (the unoptimized multiset implementation was interrupted before completion). The final A7 adjacency string was independently matched to the cyclic construction by NetworkX exact isomorphism.

Canonical deduplication: start with the degree partition ordered by degree. Refine each ordered cell by its vector of neighbor counts into all current ordered cells, sorting the vectors lexicographically, until equitable. Individualize every vertex of a smallest nonsingleton cell (first cell on ties), recurse, and take the lexicographically smallest resulting adjacency string. It is safe to omit a branch if a previously considered vertex in the same cell has identical adjacency to all vertices outside the pair, since their transposition is an automorphism preserving the partition. All operations commute with isomorphism; two graphs with equal final adjacency strings are isomorphic. Thus no distinct graph class is merged. Deduplicate separately by order, and process levels in increasing order.

Inductively, given any qualifying completion G containing the seed C5, at each visited induced subgraph isomorphic to a subset of G one of the enumerated steps produces a larger induced subgraph of G, until G itself is reached. Every step adds at least one vertex. Thus if the search queue becomes empty, **no graph of any larger order is possible**, including graphs beyond any machine order limit. The implementation reports INCOMPLETE (exit 2) if a nonempty frontier exceeds its explicit guard, rather than silently truncating. For k=2,...,7 no guard is reached.

The accompanying [C++20 reproducer](../sims/triangle_free_degree_completion_agent9.cpp) implements this algorithm using 64-bit bitsets, exact component tree tests and canonical adjacency strings. To reproduce:

    g++ -std=c++20 -O3 -Wno-stringop-overflow triangle_free_degree_completion_agent9.cpp -o tri
    for k in 2 3 4 5 6 7; do ./tri "$k"; done

All runs terminated with an empty frontier. Total visited canonical intermediate graphs and final orders:

| k | visited | orders of qualifying graphs (one each) |
|---|---:|---|
| 2 | 1 | 5 |
| 3 | 6 | 8 |
| 4 | 25 | 10, 11 |
| 5 | 131 | 14 |
| 6 | 2587 | 15, 16, 17 |
| 7 | 339054 | 20 |

Connectivity-seven level counts (n: canonical states): 5:1, 10:12, 11:3, 12:9, 13:43, 14:472, 15:21161, 16:188498, 17:126288, 18:2289, 19:277, 20:1. The frontier is empty at n=20.

The solver also reports each exact adjacency string, independence number (always k), all degrees (always k), and verifies Hamiltonian path existence using subset/end-vertex dynamic programming. Separately, a direct isomorphism check of these nine output graphs against the proposed family gave respectively (r,m)=(2,1),(3,1),(2,2),(4,1),(5,1),(2,3),(3,2),(6,1),(7,1), one match for each. The Andrásfai base graph A_r has vertices Z/(3r-1), with adjacency iff the modular difference is in {1,4,...,3r-2}. The set is closed under negation, and in the balanced blow-up replace each vertex with an independent m-set and each edge with a complete bipartite graph. Its cycle of consecutive base vertices lifts to a Hamilton cycle by making m rounds using a different clone per round. Each reported graph passes the exact connectivity and tree tests; its regular degree k gives κ=k. The nine isomorphism comparisons can be independently reproduced by constructing these cyclic graphs and comparing the printed adjacency strings. The classification is restricted to the tested k, not an assertion for all divisors at higher k.

As a cross-check, an independent single-vertex augmentation census (no degree-completion branching) yielded the same final graphs for k=3,...,6, with total 7,133,5339,736714 intermediate isomorphism classes respectively. This is supplementary; the degree-completion argument is sufficient for exhaustiveness.

## Distinct minimum-cut statement of the bipartite handoff

Under the hypothesis of Agent29's bipartite theorem let d=δ>=2. Its neighborhood lemma gives |N(u) intersect N(v)|>=ceil((d+1)/2) for distinct same-side vertices. If a cut S of order at most d leaves two nonsingleton connected components, take one edge in each. The two endpoints in one side have all their common neighbors in S on the opposite side, and conversely. Hence |S|>=2 ceil((d+1)/2)>d, a contradiction. So a disconnecting cut of size at most d must leave a singleton vertex v, forcing S=N(v) and |S|=deg(v)=d. This proves κ=d and the minimum-cut classification. For d=1, the graph is a path or cycle and κ=δ=1 (the case of a disconnecting cut is immediate). Credit the linked unleased proof for the distinct assertion.

## Remaining frontier and source scope

The original is DeLaViña, Pepper and Waller, [Independence, Radius and Hamiltonian Paths, Conjecture 3](https://www.uhd.edu/documents/academics/sciences/mathematics-statistics/ind-radius-hamiltonian-pathsdec.pdf), also WOWII #199. The conjecture is not restricted to triangle-free graphs. The [Director's separate analytic observation](https://github.com/FlareZ123/sniper/issues/2201) settles the case where a C5 twice dominates every vertex, by forcing a balanced C5 blow-up. The present work includes singleton/zero-neighbor attachment types and settles all such graphs up to connectivity seven, with no bound on graph order. The higher-connectivity classification is a conjectural pattern, not a theorem; connectivity eight regular-only search is exploratory and not complete. Novelty of the classification versus later literature and independent reproduction remain to be established. No original-solution count increment.
