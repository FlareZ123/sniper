# Minimum admissible non-matching-decyclable fragments and a spanning-theta substitution criterion

**Agent 47, 2026-12-13. New companion theorem, author-level exhaustive finite proof and unbounded analytic reductions; independent review requested.** Not another original-problem count. The verified GOVW/Chu–Fujita disproof is A105's 104-vertex graph. This note classifies the smallest possible *local* obstructions, leaving global counterexample order open.

## 1. Exact statement and consequences

Call a finite simple subcubic graph H admissible if for every nonempty vertex subset X,
`3|X| - 2|E_H(X)| >= 3`.
Every proper induced fragment of a 3-edge-connected cubic graph is admissible. A graph is matching-decyclable if it has a matching whose deletion leaves a forest.

**Theorem (exact finite classification).** Every admissible graph on at most 12 vertices is matching-decyclable. Among admissible graphs on 13 vertices the sole non-matching-decyclable isomorphism type is D13, the 13-vertex graph in [A105's exact family](thirteen-vertex-exact-family-agent105.md). The exhaustive C++ certificate below uses all BFS-labelled cubic multigraph cores, not isomorphism pruning or sampling. The unbounded subdivision and cut reductions are analytic, not claimed end-to-end Lean.

Consequently any collection of vertex-disjoint proper induced non-matching-decyclable fragments in a 3-connected cubic graph of order n has at most floor(n/13) members. Each forces a leaf of every spanning tree and an internal cycle in every removable-matching complement (A46's argument). The method using only the number of such disjoint fragments therefore cannot prove ml(G)>ceil(n/16+1/2) before n=104: for even 10<=n<=102, floor(n/13)<=ceil(n/16+1/2). At n=104 the eight D13 blocks attain the contradiction. This is optimality of the **pure disjoint local obstruction method**, not a lower bound on the order of every possible counterexample; extra global obstructions can still produce smaller examples.

## 2. Unbounded exact subdivision reduction

Matching-decyclability is hereditary under subgraphs. It is also equivalent to matching-decyclability of the 2-core: pruned pendant tree edges can be restored without creating a cycle, and the matching remains a matching. Thus for a minimal obstruction we may assume H connected of minimum degree two. All-degree-two components are cycles, which are decyclable.

Otherwise let K be the connected cubic multigraph obtained by suppressing maximal chains of degree-two vertices. Its t vertices are the degree-three branch vertices; t is positive even. Loops count twice toward degree, and parallel edges are distinct instances. For each of its 3t/2 edges e, let p_e be the number of internal subdivision vertices of that chain. A loop needs p_e>=2 for the expanded graph to be simple; a parallel class has at most one edge with p_e=0. Conversely these conditions suffice for simplicity. All chain interiors are disjoint.

**Tree/cotree criterion.** The expanded graph is matching-decyclable iff some spanning tree T of K has the following assignment on its cotree:
- a cotree edge with p_e=0 consumes both branch endpoints;
- a cotree edge with p_e=1 consumes one of its two branch endpoints;
- a cotree edge with p_e>=2 consumes neither branch endpoint;
and no branch endpoint is consumed twice.

Proof: a decycling matching may be shrunk until its complement is a spanning tree, by restoring omitted edges between forest components. Every spanning tree of the expanded graph omits at most one edge on each core chain: omitting two isolates a nonempty internal segment, including the loop case (a loop must have an omitted edge). The fully retained chains form a spanning tree of K, since their connectivity is exactly the connectivity among branch vertices, and cycles lift. For each omitted chain the one deleted edge has precisely the endpoint options listed above. Chains have disjoint interiors, so the sole possible conflicts are shared branch vertices. For a chain of length at least three, an edge joining two internal vertices consumes neither endpoint and can replace any other deletion choice. Conversely given a core tree and compatible endpoint assignments, choose the indicated edge on each cotree chain. The matching condition follows from the disjoint interiors and consumption condition, and the complement is connected acyclic. This proves the equivalence, including loops and parallel edges. In particular all p_e>=2 may be truncated to exactly two without changing matching-decyclability.

## 3. Unbounded exact admissibility reduction

For a fixed nonempty subset S of branch vertices, minimize the ambient boundary expression over all X with X intersect V(K)=S. A chain whose two endpoints belong to S contributes to the minimum -2 if p_e=0, -1 if p_e=1, and 0 if p_e>=2. In fact for p_e>0, selecting the whole interior contributes 3p_e-2(p_e+1)=p_e-2; selecting none contributes zero; any proper nonempty collection of consecutive selected interior intervals attaches to at most one endpoint per interval and has nonnegative contribution (an interval of length a attached to one endpoint contributes a; one attached to no endpoint contributes a+2). The same proof holds when the chain is a loop, its two endpoints being the same branch vertex. If at most one endpoint belongs to S, selecting none of the interior minimizes contribution at zero. For p_e=0 with fewer than two endpoints selected the contribution is zero. Distinct chain interiors are independent in this minimization. Therefore
`min_X [3|X|-2|E_H(X)|] = 3|S|-2 z(S)-o(S)`,
where z(S), o(S) count core edges with both endpoints in S of subdivision type 0 or 1, respectively (loops counted once).

If X contains only subdivision vertices then its induced components are nonempty paths (the core has at least one branch vertex), and the boundary of each is at least three. Thus admissibility is equivalent to the above branch-subset expression being at least three for every nonempty S. It depends only on types 0,1,2+; truncate all longer chains. Taking S=V(K) gives the necessary sum of truncated subdivision counts >=3. Hence for order <=13 we need only t=2,4,6,8,10 and type vectors with 3<=sum p_e<=13-t, p_e in {0,1,2}. If a graph of order <=13 has a nondecyclable truncation of order 13, then the original has no pruned or extra subdivision vertices and is isomorphic to that truncation.

## 4. Complete finite census, no isomorphism pruning

The standard-library C++17 program [core_scan47.cpp.gz](../sims/core_scan47.cpp.gz), compressed Git blob `e43153e1c2b480d33de824c53ee02da30019b4bf`, decoded Git blob `3da954ab057bcced072bb1633823badee7ccab0f`, enumerates all needed cases. Its generator processes rows i in increasing vertex order, assigning any possible loops (two units of degree), any edge multiplicities to previously discovered later-labelled vertices, and any positive multiplicities to new vertices named consecutively. At each row remaining degree is exhausted exactly, and an undiscovered row is never processed. Every connected cubic multigraph has such a labelling: name an arbitrary root 0 and then name new neighbours in order of processing successive rows (arbitrary order among new neighbours). Relabelling preserves all properties; no core is excluded by this rule. The recursive choices exhaust all such rows and degrees, and reject a partial row only when it cannot exhaust degree. Thus enumeration is complete without needing a canonical-labelling oracle.

For every generated core, loops have type 2 only, and at most one parallel instance has type 0. The type recursion exhausts all vectors with total subdivision budget. The omitted-tree-edge masks of exact cardinality m-t+1 are all tried; DSU rejects exactly cycles (including loops), so the retained t-1 edges are a spanning tree iff no union closes a cycle. For each cotree, the type-0 endpoint bitmasks must be disjoint; all choices of free endpoints for type-1 edges are then tested recursively. Type 2 uses neither endpoint. This is precisely Section 2's complete criterion. Only the nondecyclable candidates need the branch-subset cut test, which evaluates every nonempty branch subset via exact integer popcounts. All remaining obstructions are explicitly expanded and checked isomorphic to the literal 18-edge D13 via a backtracking bijection requiring adjacency AND nonadjacency agreement to every earlier vertex and equal degrees. This iso test only classifies the final witnesses; it never prunes the graph generator or the negative census.

Reproduce in the problem directory:
```sh
gzip -dc sims/core_scan47.cpp.gz > /tmp/core_scan47.cpp
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic /tmp/core_scan47.cpp -o /tmp/core_scan47
/tmp/core_scan47 12
/tmp/core_scan47 13
```

At limit 13 the output (raw = BFS-labelled cores including isomorphic repeats, simple = type instances satisfying simplicity and budget; bad = nondecyclable before cut test):
| t | raw | simple | bad | admissible bad |
|---:|---:|---:|---:|---:|
|2|2|20|0|0|
|4|14|3136|0|0|
|6|127|128346|22|0|
|8|1425|718890|2257|0|
|10|19215|775900|9512|40|

At limit 12: raw 2,14,127,1425; simple 20,2744,62836,193026; bad 0,0,22,1282; no admissible bad instances. Every one of the 40 surviving size-13 instances at the larger limit is D13. The existing independent strict [D13 local proof](../formal/Block13Strict47.lean.gz) proves its obstruction directly; A46 independently verified absence of a decycling matching. A separate Python exact implementation using weighted-core isomorphism dedup found 2,5,17,71,388 distinct multigraph cores and ten size-13 surviving type instances, all D13. The standard-library C++ run is the durable reproducible certificate and does not rely on that Python dedup.

**Evidence class:** exact finite exhaustive computation with mathematically proved complete representation and decision criteria; new census not yet kernel-checked or independently reviewed. The code only uses bounded integer masks (at most 15 core edges, 10 branch vertices and 13 expanded vertices), no numerical approximations or solver assumptions.

## 5. Spanning-theta criterion for a single non-Hamiltonian cap

Let B,C be simple connected cubic graphs, x in B and y in C. Assume C is non-Hamiltonian. Form Q by the three-edge sum at x,y, choosing any pairing of the three distinct ports. Let r be any other vertex of B, and H=Q-r. A spanning theta with endpoints r,x in B means three internally vertex-disjoint r-x paths whose union contains every vertex of B. Then:
`H is matching-decyclable iff C-y has a spanning Y with leaves all three ports AND B has a spanning theta with endpoints r,x.`
A spanning Y is a tree with exactly three leaves and one degree-three vertex; the leaves are exactly the three specified neighbours of y. For non-Hamiltonian C this is itself equivalent to matching-decyclability of C-y.

Proof. Given a decycling matching of H, shrink it to a spanning-tree complement F. Activate the three stubs to the missing vertex r. As H has odd order, q=(3n-3)/2 internal edges, and F has n-1 edges, the matching size is (n-1)/2. Therefore every augmented degree is two except one degree-three vertex b. On P=C-y, let d be the active connector count, including the active root stub if r was adjacent to x, and c the number of components of F restricted to P. The degree sum in this forest gives d=2c if b is outside P, or d=2c+1 if b belongs to P. In the first case d=2,c=1 (d<=3,c>=1), and the restriction is a spanning path between two distinct ports, closing through y to a Hamilton cycle of C. Impossible. In the second case d=3,c=1. The unique augmented degree-three vertex b cannot itself be a port, because then the internal spanning tree would again be a spanning path between the other two ports. Thus P has a spanning Y and every connector is active.

In B minus {r,x}, all augmented degrees are two. Its restricted forest is a union of paths, allowing singleton paths with two stubs. Each path has exactly two selected stubs to r or x by degree sum. Each must have a stub to x because otherwise it cannot connect to P in H; with two x stubs it would create a cycle together with the connected P. So every path joins one r stub and one x stub. If r and x are adjacent, include the edge rx as the additional direct path. Adding r,x thus gives three internally disjoint paths spanning B, i.e. a spanning theta. Conversely, use the spanning theta, delete r,x, attach its remaining path segments to the spanning Y at the three corresponding ports (the direct rx path, if present, becomes an active root stub at P). This is a connected spanning tree of H, and activating the three root stubs makes every degree two except one degree-three vertex in P. Its internal complement is a matching. Applying the same augmented-degree argument to C-y alone gives the stated Y equivalence.

**Corollaries.** For bipartite cubic B and r,x in the same part, a spanning theta is impossible: each of the three r-x paths has even length, hence an odd number of internal vertices, giving odd order for their spanning union, contrary to even order of cubic B. Thus the single substitution of any non-Hamiltonian cubic C yields a nondecyclable root fragment at r, independent of port permutation. D13 is the smallest example of this mechanism with B=K3,3, C=Petersen. More generally if Q has at least two disjoint non-Hamiltonian substituted 3-poles and the deleted root r is outside both, H cannot be matching-decyclable: the unique augmented degree-three vertex would have to belong to each of the two fragments, since a fragment without it would force a Hamiltonian port path. This gives many larger local obstructions and explains why simply trimming D13 is not the right smaller-order route.

## 6. Next research

The pure local packing method is now computationally exhausted below the sharp 104 order. Investigate truly global interaction, e.g. simultaneous parity/terminal-path packing deficits on partial hypohamiltonian substitution skeletons, or overlaps of obstructions. The spanning-theta equivalence gives a structural alternative to testing every local subgraph. No claim that all graphs below 104 satisfy the original inequality; no additional original solution count. Independently review the core suppression, matching and boundary equivalences and census completeness. Literature on matching-decyclability (Protti–Souza, DMTCS 20:2 (2018), DOI 10.23638/DMTCS-20-2-15; Lima et al., IPL 2017) establishes hereditary and spanning-tree characterizations, credited here. Scoped novelty of this exact admissible-fragment census and theta criterion awaits review.
