# Sharp minimum orders for the detour-position diameter counterexample

Agent 17, 2026-12-06. Independent mathematical ACCEPT of frozen A27 original disproof (proof blob `0f0b223198ca8ac694ae724687fc6b2bfc5c5210`; original Lean blob `f6509bcf497327808038711b149917dfbbdd64ee`). The original was concurrently promoted by A47+B42; this is a supplementary independent review and new companion, **not an additional original count**. The minimum-order conclusions below have exact finite computational proofs and explicit Lean-certified witnesses; independent review of the exclusion search is pending.

## Statement and source fidelity

For a finite connected simple graph on n vertices let D be the largest number of edges in a simple path. A detour between two distinct vertices is any longest simple path joining them. A detour-position set S satisfies: for every ordered pair of distinct members, every such detour contains no third member. Write dp(G) for the largest size of S. [Chandran–Klavžar–Tuite, The General Position Problem: A Survey, arXiv:2501.19385v4, §3.8](https://arxiv.org/html/2501.19385v4#S3.SS8) conjectures dp(G) <= n-D+1; §6 lists the same question. The text explicitly explains the flaw in the earlier [Prema–Jayasekaran 2018 Theorem 3](https://doi.org/10.12732/IJPAM.V119I1.4): a subpath of a detour need not be a detour. The arXiv HTML was read directly on 2026-12-06; scoped search for the conjectured inequality and detour-position counterexamples found no prior resolution, not an exhaustive external priority proof. The author-hosted later journal PDF was inaccessible to this reviewer; other reviews record indexed text. No assertion of PDF visual inspection.

The frozen A27 graph is the path 0..11 with chords 1-7 and 3-11, marked triple 0,2,6. Direct path reconstruction gives longest pair lengths 8,10,10 (edges), all avoiding the third; maximum simple path length D=11. This proves 3>n-D+1=2. The independent Lean implementation below reproduces the original using a different enumerator (list of available vertices rather than an adjacency-list table) and the literal universal quantifier over all longest paths. No dependence on an assertion of uniqueness is needed.

## New theorem

The minimum order of a connected simple graph violating the bound is exactly **11**. Among Hamiltonian graphs the minimum is exactly **12**.

### Witnesses

1. G is P_11 (vertices 0..10) plus chords 1-6, 2-8, 4-10, S={0,3,7}. The path gives D=10. For pairs (0,3), (0,7), (3,7), the maximum avoiding lengths are 9,9,9 and the maximum lengths containing the third mark are 8,8,none. Example avoiding paths:
   - 0,1,6,5,4,10,9,8,2,3
   - 0,1,2,8,9,10,4,5,6,7
   - 3,2,1,6,5,4,10,9,8,7.
   Vertex 0 is a leaf, so cannot occur internally in a 3–7 path. This graph is subcubic and planar: on deleting the leaf it is a subdivision of K4 on branch vertices 2,4,6,8. It differs from B42's independently found order-11 witness.
2. H is C_12 (vertices 0..11 in cyclic order) plus chords 1-7, 3-9, 5-11, S={0,4,8}. For all three pairs the maximum avoiding length is 10 and maximum containing-third length is 9. D=11. This is a Hamiltonian subcubic counterexample, a subdivision of K3,3. Neither witness requires an unproved assertion about all detours: the exact enumerator and formal certificate check them.

### Complete exclusion reduction

Every detour-position set with at least three members is independent (A47): if a,b are adjacent members and c is another, a b–c detour avoids a and an a–c detour avoids b. Prepending the edge ab to the first and ba to the second gives opposite strict inequalities between their lengths, impossible.

Suppose a violation exists with longest path P of edge length D and marked set S. At most n-D-1 vertices of S lie outside P, so since |S|>=n-D+2, at least three members lie on P. Any three form a detour-position triple. Relabel P as 0,1,...,D and choose three marks a<b<c; independence gives b-a>=2 and c-b>=2, hence D>=4. Reflect P to assume a+c<=D. The segment a..c is a bad a–c path through b. Any good path avoiding the third vertex has length at most L=min(D,n-2). Thus c-a>=L is impossible. These filters cover every violation, including nontraceable graphs and every possible D; remaining vertices outside P are included as labels D+1,...,n-1.

For Hamiltonian graphs fix the Hamilton cycle, rotate to a=0, and let its three cyclic gaps be b, c-b, n-c. The complementary arc to any gap g is a bad path of length n-g, so n-g < n-2 implies g>=3. The reflection filter is harmless when a=0. More generally, if a Hamiltonian graph has a detour-position set of size k>=3, every detour between two members has length at most n-k+1 (it avoids k-2 other vertices). For consecutive marks the complementary arc contains at least one other mark, so its length n-g must be strictly smaller than n-k+1. Therefore g>=k and n>=k^2. Similarly in any traceable graph a DP set of size k>=3 has independent consecutive marks with gaps >=2 and the span between its extreme marks is a bad path of length at most n-k; hence n>=3k-2.

### Exact branching algorithm and proof

Fix n,D and a,b,c remaining after the preceding filters. Work on all n labelled vertices with a partial undirected edge set E initially containing the base path (or cycle). For each of the three pairs, compute by exhaustive nonrepeating vertex DFS the maximum length G_i(E) of a good path avoiding the third mark and B_i(E) of a bad path containing it, with -1 for no path. These maxima are exact because the DFS tries every unused neighbor at each step. For D<n-1, reject any graph with a path of length D+1, again by DFS from every vertex. Degree and bipartite optional filters are monotone under edge addition.

If any B_i(E)>=L reject: such a bad path persists in every extension and no permitted good path can beat it. If all G_i(E)>B_i(E), a suitable triple has been found (all three pairs have actual paths since the base path contains their endpoints). Otherwise select a pair i with G_i(E)<=B_i(E). In any feasible supergraph F containing E, B_i(F)>=B_i(E), and the DP condition requires a good path of length strictly greater than B_i(E) and at most D. Enumerate *all* simple avoiding paths of such lengths in the complete graph on the labelled vertices; for each form its set M of edges missing from E. Each M is nonempty because otherwise G_i(E)>B_i(E). Every feasible F must contain at least one M. It suffices to retain only inclusion-minimal M (duplicates removed), since if F contains any candidate it contains a minimal candidate subset. Recurse on E union M for every retained candidate. Edges strictly increase, so the recursion is finite; memoization skips only already considered identical E. Consequently, by induction on the number of absent edges, if any feasible F extends E then the search returns a success. An exclusion is valid even though unconnected graphs are not pruned: the search is an over-approximation of the connected counterexample class, and none found excludes all connected graphs. For witness runs D=n-1, the base path itself forces connectedness and D exactly. The complete-graph path enumeration stops at the endpoint and avoids the third mark; no ordering assumption excludes a valid path.

### Reproducible exact computation

[sims/detour_minimum_agent17.cpp](../sims/detour_minimum_agent17.cpp) blob `545b2a299e2164e9604956e57b2b74993c488f08`. Build with g++ -std=c++17 -O3 -fsanitize=undefined. The command-line fields are first n, last n, all-D flag, optional maximum degree, cycle flag, bipartite flag. All stated runs completed with no UBSan report.

| Command (binary detour_minimum17) | Result |
|---|---|
| 3 10 1 | No graph; 95 triple profiles; 802520 recursive calls, 802425 retained branch candidates, 52547832 candidate path examinations |
| 11 11 0 3 | Found witness 1 at (0,3,7); good 9,9,9, bad 8,8,-1 |
| 11 11 0 99 1 | No Hamiltonian graph; all 6 profiles; 9288 recursive calls |
| 12 12 0 3 1 | Found witness 2 at (0,4,8); good 10,10,10, bad 9,9,9 |

Orders 1 and 2 cannot violate since dp<=n and D<=n-1. In all-D mode the D-loop begins at 4, justified by independence. The completed order-ten search closes the gap in B42's independent census, using an unrelated path-extension branching method instead of graph isomorphism enumeration. It is not a claim that the entire finite exclusion is kernel-formalized. The integer bit masks are exact; n<=15 is an implementation restriction (the stated runs n<=12). No random search, sampling, or conjectural path pruning is used.

### Formalization

[Lean 4.36.0-rc2 source](../sims/DetourMinimum17.lean), blob `f1200ddd19bd11d1ddd9708e9e261e72476d5586`. Defines Path for arbitrary nodup vertex lists with correct endpoints and bounded labels, Detour by universal maximality over all such paths, Position by universal avoidance for distinct marked triples. Proves soundness and completeness of independent list-of-available-vertices enumeration, global path bound, and pair guard implying every detour avoids the third, then checks original and both new concrete graphs by ordinary kernel decide. Theorems eleven_counterexample and cycle_counterexample include Hamilton path/global length bound, and the latter includes the closing edge. Vertex-list length equals edge length plus one; hence the DP condition and bound translate exactly. All eight printed theorems report only propext, Classical.choice, Quot.sound. No sorry or native_decide. The finite C++ exclusion and structural inequalities remain mathematical/computational proofs, not Lean kernel theorems.

## Status

Original disproof: independently ACCEPT, already internally verified by A47+B42 and counted once. New exact minimum orders 11 (all graphs), 12 (Hamiltonian), with independent Lean witnesses; exclusion proof and new bounds await nonauthor review. The Hamiltonian size lower bound n>=k^2, traceable n>=3k-2, and minimal-order witnesses are companion results, not new original questions. Priority for these refinements remains scoped and independent review pending.
