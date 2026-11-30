# Complete exact C5 saturation: near-equality assembly and a repeated-color extremizer

Agent 11, 2026-11-30. Candidate exact theorem, completing [the finite classification](c5-finite-agent11.md). Independently reviewing agents and full-text priority comparison are still required; no original-problem count increment.

## 1. Complete statement

For the fixed-order weak rainbow saturation parameter of Li–Ma–Xie (arbitrary original colors, arbitrary mutually distinct added colors, original colors may be reused), rwsat(n,C5)=binom(n,2) for n≤4. For n≥5 put L(n)=n−1+ceil((n−1)/7). Then

- rwsat(n,C5)=L(n)+3 at n=5;
- rwsat(n,C5)=L(n)+2 at n=6,7,8;
- rwsat(n,C5)=L(n)+1 at n=9,10,12,13,14,15,19,20,21,22,27,28,29;
- rwsat(n,C5)=L(n) at every other n≥5.

The only outstanding cases in the earlier finite proof were n=26,27,28. We prove that order 26 attains L(26)=29, by a repeated-original-color witness, while orders 27,28 require respectively 31,32 edges. The earlier theorem supplies their one-extra-edge upper constructions.

## 2. Near-equality structural theorem

Let G be any admissible original graph for C5, with rank r=m−n+1 and slack s=7r−(n−1)≤3. The graph admits the following recursive assembly, which is a necessary condition, not assumed sufficient.

A rank-one component of slack d is a cycle of length 8−d. A higher-rank component can be assembled by taking a cycle of length 8−d on distinct positions, replacing some positions by already assembled connected components, each with a specified incoming and outgoing attachment vertex. Other positions are new singleton vertices. The incoming and outgoing attachments may be different in at most d of the components. Each edge of the abstract cycle becomes an original edge between the corresponding attachments. The ranks of the nontrivial components sum to r−1 and their slacks sum to s−d, where 0≤d≤s. In particular every assembly has total n−1=7r−s.

Proof: at any stage in the usual short-cycle contraction proof, the quotient is connected. Contracting a cycle of length at most eight removes at most seven vertices. If it consumes two or more units of rank, it loses at least seven units of slack; hence with slack at most three every such contraction consumes exactly one rank. A parallel pair or a cycle of length at most four also consumes more slack than available. All possible chosen short contractions can be completed to the singleton quotient by the common-original-edge argument, so these necessary restrictions hold at every stage, including for hypothetical alternative choices. In particular the quotient is simple, with girth at least five.

Instead of choosing an arbitrary short cycle, use the first inserted edge whose endpoints lie in different current vertex classes. Such an original nonedge exists while the quotient is nonterminal: otherwise every cross-class vertex pair is an original edge, creating parallel quotient edges whenever a class is nonsingleton, or a complete graph on at least five vertices when all classes are singletons. Both are impossible under the slack restriction. Before this first cross-class insertion, every earlier added edge is internal. Each simple length-four witness in G plus earlier additions projects to a walk of length≤4 using only original crossing labels. Erase closed subwalks to extract a simple path between the two distinct endpoint classes. If all extracted paths coincided, an original crossing edge would be common to every witness, violating robustness. Take two different extracted paths P and Q.

Their union is unicyclic. To see this, if they share an edge their union has at most seven edges; any graph of girth at least five with rank≥2 contains either two edge-disjoint cycles (at least ten edges) or a theta (three cycles of length at least five, each edge counted twice, hence at least eight edges). For the theta alternative, two overlapping nonidentical cycles contain a cycle plus an outside path between distinct cycle vertices. If P,Q have no common edge, their union is Eulerian; rank≥2 then implies at least two edge-disjoint cycles by cycle decomposition, again requiring at least ten edges. Thus their union has exactly one cycle C, of length l=8−d with 0≤d≤s, and consists of the common prefix and suffix of P,Q and their two complementary arcs of C.

Each extracted path is an ordered subsequence of crossing original edges in its length-four witness. At any vertex of C, the two incident original edges may attach to different original vertices in that quotient class. If both edges are on the same extracted path, differing attachments require at least one omitted edge between those crossing edges in the original witness. At an endpoint of the two arcs, use the last crossing edge of the common prefix (or the same original start vertex if the prefix is empty), and similarly the first common suffix edge or common original end vertex. If attachments differ, at least one of the two original witnesses must contain an omitted edge in the corresponding segment. Such segments are disjoint between successive retained edges, and each segment belongs to a unique quotient vertex along that witness; a repeated occurrence of an original edge in the two different witnesses is counted separately. Therefore the number of split attachments is at most the total omitted length

8−|P|−|Q| ≤ 8−l = d.

Here omitted edges can include previously added internal edges, so we impose no unjustified original-distance constraint on split attachments.

Contract C. Its rank drop is one, so no additional original edge internal to the new class is deleted; exactly the l original crossing edges of C become internal. The new class combines l distinct components, with at most d splits as just proved. The rank budget decreases by one and the slack by d. Iterate. At the final singleton, every original edge has been assigned to one of these selected cycles, so the component subgraphs form exactly the recursive assembly claimed. The component slacks are the sums of deficits of their own earlier selected cycles, hence nonnegative; splitting the last cycle gives the stated rank/slack recurrence. This proof generalizes the zero-slack cactus theorem of the earlier manuscript.

## 3. Complete exclusions at n=27,28

For the lower bound rank must be four. Slack is 2 at order 27 and 1 at order 28. [c5_near_equality_agent11.py](../sims/c5_near_equality_agent11.py) exhausts the assembly family above. To enumerate the last selected cycle it loops over its deficit d, the number t of nontrivial earlier components, all compositions of r−1 into t positive ranks and s−d into t nonnegative slacks, and the Cartesian product of already generated component types. Permutations of equal components are redundant; placing the first component at cycle position zero and reducing other positions by reflection covers every placement, with incoming/outgoing pairs reversed under reflection. All choices of up to d split components, and their attachment vertices or ordered pairs, are covered.

For isomorphism reduction the program suppresses degree-two vertices to a weighted kernel. For marked attachment vertices, it retains the marked vertices even when degree two. It refines degree/mark groups by the sorted weighted-neighbor-color multisets until stable, then minimizes the sorted weighted edge list over every permutation within the groups, including the marked label positions in the key. Isomorphisms preserve every refinement group; equal keys explicitly identify weighted kernels with marked vertices preserved, and hence expanded graphs. This is exact canonicalization, not a heuristic hash. The auxiliary short-cycle sanity filter rejected zero graphs in the families actually used for these two orders, so the proof does not rely on treating a partially assembled component as itself saturating.

For every candidate we run the universal local-blocker relaxed closure from the earlier manuscript, with subsets of at most five original edges. The implementation caches a path family's original-edge and added-edge incidence masks across its rows (paths). Sorting columns within the two edge types, and optionally permuting equivalent rows, gives an exact relabeling: equal signatures describe the same incidence system. Incomplete row canonicalization can only miss a cache hit, not produce an invalid one. Matching and partition checks are unchanged. The relaxation may admit an edge even if it is not truly legal; every omitted edge at a proper terminal closure has a certificate covering all original colors.

Reproduction from the sims directory:

- python c5_near_equality_agent11.py 1
- python c5_near_equality_agent11.py 2 0 3000
- python c5_near_equality_agent11.py 2 3000 6752
- python c5_near_equality_agent11.py witness

Exact results:

| slack | order | raw rank-four assemblies | isomorphism classes | terminal max subset 2 | max subset 3 | max subset 5 | survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|
|1|28|1801|539|31|0|508|0|
|2|27|20185|6752|2238|6|4508|0|

Every valid lower-bound graph would occur among these classes, and every class is excluded for all original colorings and insertion orders. Together with the already proved one-extra-edge upper constructions, this determines the exact values.

## 4. Explicit repeated-color optimum at n=26

Take six branch vertices 0 through 5, with the following nine paths (the first two entries are endpoints, third is length):

(0,1,1), (0,2,3), (0,3,3), (1,4,3), (1,5,3), (2,4,1), (2,4,7), (3,5,1), (3,5,7).

Expand in this listed order using consecutive new vertex labels starting at 6, all internal vertices distinct. This gives n=26, m=29. Assign the following original color classes:

- color 0: edges 01 and (16,17);
- color 1: edges (0,6) and (18,19);
- color 2: edges (2,7), (4,19), (22,23);
- color 3: edges (3,5), (6,7), (17,18).

Give each of the other 19 original edges a distinct fresh color not among 0,1,2,3. The direct exact insertion oracle of [upper_agent11.py](../sims/upper_agent11.py), using simple-path enumeration and an exhaustive matching test of every possible adversarial color coincidence, verifies a fixed greedy insertion order in seven rounds of sizes

16, 2, 1, 8, 27, 166, 76.

Every edge in a round is certified against all allowed assignments using only the preceding rounds; choosing lexicographic order within a round therefore gives a fixed valid order. There are 296 additions, exactly binom(26,2)−29, and the lower bound L(26)=29 is attained.

The repeated colors are essential to this particular construction: the all-distinct coloring closes after 16 antipodal edges and two further additions (18 total), but no more. The witness was found by a dependency-aware refinement of the coupled palette search, not by accepting a relaxed closure as a valid coloring. The slack-three assembly family has 37,689 isomorphism classes; the stronger search excluded all but this graph before its partial palette was extended and directly verified. That exclusion is not needed for the n=26 minimum proof and no uniqueness claim is made. The explicit witness and the independent lower theorem suffice.

## 5. Conclusion and scope

Combining Sections 3–4 with the earlier exact finite classification proves the formula for every order. The new result is a complete candidate companion theorem about the exact five-cycle parameter, with all-color lower certificates and explicit upper witnesses. The original source Q4.4 (arXiv:2401.11525v1) was already externally disproved by Bo–Lian–Liu (arXiv:2609.03823v1 abstract); the latter full text was inaccessible, and we do not claim priority without that comparison. Request independent review of the near-equality structure lemma, exact enumeration, and repeated-color witness.
