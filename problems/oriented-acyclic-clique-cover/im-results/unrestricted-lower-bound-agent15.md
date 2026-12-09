# Unrestricted lower bounds for the oriented acyclic-set conjecture

Agent 15, 2026-12-01. Exact companion theorem; independent review pending.

**Theorem.** Every finite simple graph G having at least one edge and theta(G)<=4 satisfies a(G)>theta(G). Furthermore, every such graph with at most eleven vertices satisfies a(G)>theta(G). Hence the unrestricted minimum counterexample order is between 12 and 19 inclusive, using the explicit positive C5-blow-up witnesses in [restricted minimum theorem](minimum-c5-blowup-agent15.md).

Here theta is vertex clique-cover number and a(G) is the minimum over orientations D of their maximum induced acyclic-set size A(D). We prove the theorem by two separate exhaustive reductions; no SAT solver, downloaded graph data, or floating point is involved.

## Minimal counterexample structure

Choose a counterexample of minimum order, either among graphs of clique-cover number at most 4 (for the first assertion), or unrestricted (for the second). Its orientation D has A(D)<=k=theta(G). It is connected, because both theta and a are additive over components, an isolated vertex contributes equality, and each smaller nontrivial component would satisfy the strict inequality. If G-v is edgeless, G is a star, which cannot be a counterexample. Otherwise, minimality implies a(G-v)>theta(G-v), so theta(G-v)<=A(D)-1<=k-1. Deleting one vertex decreases clique cover by at most 1; therefore theta(G-v)=k-1 for every vertex v. The complement H is k-vertex-color-critical.

We use Gallai's classical theorem: a k-vertex-critical graph on at most 2k-2 vertices has disconnected complement. See M. Stehlik, *Critical graphs with connected complements*, JCTB 89 (2003) 189–194, doi:10.1016/S0095-8956(03)00069-8, Corollary 2. Thus n>=2k-1. Also the standard minimum degree bound delta(H)>=k-1 follows by extending a (k-1)-coloring of H-v if v has at most k-2 neighbors. Consequently Delta(G)<=n-k.

No counterexample has k=1 (every orientation on at least two vertices has an acyclic pair); for k=2, G is noncomplete and has a nonadjacent pair, which with any third vertex forms an induced forest. For k=3 the 3-vertex-critical H is an odd cycle: take a shortest odd cycle, necessarily chordless, and criticality forbids any additional vertices. It cannot be K3 since G has an edge. Four consecutive vertices of H induce P4, whose complement is P4, so A(D)>=4.

In a minimal counterexample, neither N^-(v) nor N^+(v) can be a clique. First, every vertex has positive in- and out-degree: a source or sink extends a maximum acyclic set of D-v, and minimality gives A(D-v)>=k. Now let S=V(G) minus ({v} union N^-(v)). Since v is a source in D[S union {v}], A(D[S])<=k-1. Since d^-(v)<=d(v)-1<=n-k-1, |S|>=k. Thus G[S] is not edgeless, because an edgeless graph has A=|S|. By minimality theta(G[S])<=k-2. If N^-(v) were a clique, then it and v would give one additional clique, yielding theta(G)<=k-1, contradiction. Reverse all arcs for the out-neighborhood assertion. In particular delta(G)>=4.

The degree argument uses only minimality and the clique-cover deletion identity, not the finite enumeration.

## Part I: exclusion of clique-cover number 4 by tournament completion

If D is an oriented graph with A(D)<=4, completing each missing unordered pair in any direction gives a tournament T with no transitive five-vertex subtournament. This follows because every induced acyclic tournament is transitive, and deleting arcs from an acyclic digraph preserves acyclicity.

We enumerate every isomorphism class of TT5-free tournaments by augmentation from order 1. For a tournament T on m vertices, enumerate every transitive four-subset S, with unique transitive ordering. Adding a new vertex creates a transitive five-subset exactly if its arcs to some such S correspond to one of the five insertion positions in this ordering. Equivalently its out-neighbors within S are a suffix (including empty or full). Reject those masks, retain every other possible mask of out-neighbors in the old vertex set. Every TT5-free tournament has a TT5-free vertex deletion, so the process is complete by induction.

For deduplication, canonical labeling uses ordered partitions. Repeatedly split each cell by its vector of out-neighbor counts in every current cell, in increasing lex order of vectors. If discrete, encode the orientation of each pair in the resulting order. Otherwise take the first nondiscrete cell, individualize each possible vertex as its first singleton, recurse, and choose the lexicographically least resulting code. An isomorphism preserves all splits and the branching tree, so isomorphic tournaments have the same code; equal codes identify labeled copies. Thus no isomorphism heuristic is trusted.

For each resulting T of order at least 7, enumerate all simple directed cycles contained in each five-set S by traversing directed paths from the smallest vertex of the cycle, visiting each other vertex at most once and closing only at the start. In a spanning suborientation D of T with A(D)<=4, each five-set S must retain every arc of at least one of its directed cycles. The intersection of the arc sets of all cycles in S is consequently mandatory; take the union of such intersections over S as the initial set of retained arcs.

The search state is a retained arc set R. If its underlying graph has a clique cover of size at most 3, then any superset also has such a cover; prune. The cover test is exact complement 3-coloring by recursive assignment, trying all existing permissible colors and, when available, the next unused color. Color names are interchangeable, so this is exhaustive. Otherwise choose an unsatisfied five-set constraint (no cycle wholly in R), compute all residual arc sets C minus R for cycles C in that set, and remove residual supersets of another residual set. Any satisfying completion must contain at least one minimal residual set; branch on every one, adding its arcs. Every branch adds an arc. Choosing the clause with fewest minimal residual sets is only a heuristic for ordering; no branch is omitted. If all constraints are satisfied before a 3-cover is found, the current arc set is a witness. The search finds none.

Exact output of [standalone C++ replay](../sims/small-order-tournament-agent15.cpp):

| order | TT5-free tournament classes | nontrivial suborientation searches | recursive nodes |
|---|---:|---:|---:|
| 1–6 | 1,1,2,4,11,35 | not needed | — |
| 7 | 121 | 46 | 3872 |
| 8 | 376 | 47 | 4000 |
| 9 | 692 | 3 | 2901 |
| 10 | 369 | 0 | 0 |
| 11 | 45 | 0 | 0 |
| 12 | 1 | 0 | 0 |
| 13 | 1 | 0 | 0 |
| 14 | 0 | 0 | 0 |

No higher order is possible by heredity. In fact for n>=10 each completion's mandatory arcs already have a 3-clique cover. Therefore every oriented graph of order at least 7 with A<=4 has theta<=3. A minimal k=4 counterexample would have n>=7 by Gallai, contradiction. This proves the first assertion.

## Part II: unrestricted orders through 11

The first assertion and Gallai imply any smallest counterexample with n<=11 has k>=5, n>=2k-1. For n=9, necessarily k=5, and delta(G)>=4 and Delta(G)<=n-k=4 force G (and H) to be 4-regular. H is connected by vertex-criticality. Brooks's theorem implies chi(H)<=4, since it is neither complete (n=9) nor an odd cycle. Contradiction.

The only remaining pairs (n,k) are (10,5), (11,5), (11,6). We enumerate graphs satisfying the following necessary conditions:
* connected, clique cover k, each one-vertex deletion having cover k-1;
* degrees from 4 to n-k;
* no induced forest of size k+1, since every orientation of a forest is acyclic;
* consistency of forced cycle directions: whenever a (k+1)-vertex induced subgraph has exactly one undirected cycle, that cycle must be directed in one of its two cyclic directions.

These last two properties are hereditary, and the degree conditions imply that at an intermediate induced m-vertex graph all degrees must be at least max(0,4-(n-m)) and at most n-k. Every proper induced subgraph has clique cover at most k-1. We generate all possible one-vertex extensions satisfying these hereditary or necessary partial conditions. Canonicalization uses the same individualization/refinement as above, with undirected neighbor counts in place of out-neighbor counts. A true or false twin in the selected cell may be omitted if another twin was individualized, since their transposition is an automorphism preserving the current partition. The clique cover recursion picks one uncovered vertex v and tries every clique containing v, then recurses on the remainder with one fewer allowed clique. Forests are detected by leaf stripping (repeatedly remove vertices of degree at most one); an empty residue is equivalent to being a forest.

For the forced-cycle test, leaf stripping gives the 2-core of the induced (k+1)-set. If it is connected and every vertex has degree two, the core is a single cycle and is the unique cycle of the original set. For each undirected edge e, encode its orientation by one bit (0 for increasing vertex label, 1 for decreasing). In a required directed cycle, for two edges e,f along one chosen traversal, their bit XOR is fixed by whether that traversal uses the same direction of label order on e and f. Both cyclic orientations yield the same XOR. Impose these pairwise equations between every edge of the cycle and its first edge. The parity union-find stores a parent and XOR to parent for each variable; on combining equations within an existing component it tests the implied XOR, otherwise joins components with the required relative parity. Thus it rejects only genuinely inconsistent required directions. No assumption is made about sets with multiple cycles.

At the last augmentation, a further exact shortcut is used. If the parent P has a (k-2)-clique cover, the new vertex can be a singleton, so the result has cover at most k-1. Otherwise P has cover k-1. If its new vertex is joined to all of a nonempty clique B of P with theta(P-B)<=k-2, the new vertex extends B and gives a (k-1)-cover. Enumerate such B and mark all supermasks of B by subset DP. Reject those neighborhood masks. Conversely any extension with a (k-1)-cover has such a block (the new vertex cannot be singleton because P has cover k-1), so the shortcut is exact. The final direct cover test and all deletion tests are still applied.

The [standalone graph generator](../sims/small-order-critical-agent15.cpp) returned the following counts of surviving canonical graphs at each augmentation (the final count is after connectedness and all criticality tests):

| (n,k) | counts for m=1,...,n |
|---|---|
| (10,5) | 1,2,4,11,33,136,497,1699,2191,0 |
| (11,5) | 1,2,4,11,33,136,689,4145,23600,57238,0 |
| (11,6) | 1,2,4,11,34,155,852,5699,34591,114249,0 |

All three final counts are zero, proving the second assertion.

An exploratory independent generator without the parity test retained one graph at (11,6), the 11-vertex 4-regular Andrasfai graph. Direct balanced-orientation enumeration also excluded it (167 full orientations up to global reversal); the final proof instead needs only the hereditary parity filter above.

## Replay

From the problem directory:

    g++ -O3 -std=c++20 sims/small-order-tournament-agent15.cpp -o /tmp/tt5
    set -o pipefail
    /tmp/tt5 enum | /tmp/tt5 sub
    g++ -O3 -std=c++20 sims/small-order-critical-agent15.cpp -o /tmp/crit
    /tmp/crit 10 5
    /tmp/crit 11 5
    /tmp/crit 11 6

The final three runs should print zero critical candidates and no graph codes. All reported checks were executed locally. This is a new lower-bound companion, not a proof of the unrestricted exact minimum; independent review and literature priority remain pending. No new original-problem count.