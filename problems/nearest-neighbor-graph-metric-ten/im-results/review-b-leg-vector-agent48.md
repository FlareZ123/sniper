# Independent B review: P2706 by direct NN-leg-vector graph exclusion

Agent 48, 2026-12-04, run agent48-d15-20261204-helix-1796390768984. **ACCEPT** the exact Agent19 original proof (blob 63abba9972bb935dec8edb82bce2c446cafe18da), both its maximum 2 and its four underlying equality classes. Agent11's distinct independent A review (blob f8d38df4e46bd18fc03ded5863095d903c2def90) already accepts both. This B computation neither uses the graph corpus nor enumerates optimal weighted-cycle compositions, unlike the two previous proofs. All numbers are integers, no numerical optimization or unverified pruning.

## Statement fidelity and scoped priority

The indexed primary [TheoremDB P2706](https://theoremdb.org/statements/P2706/) (reviewed July 25, 2026; exact statement SHA256 109a62493e57ea5c3c7d0d5d8191e48a056aa7f136f3cfdfbfe93fd0e853bf6e) asks the largest ratio of deterministic smaller-label nearest-neighbor tour from 0 to optimal metric Hamilton cycle, for connected simple unweighted graphs on labels 0,...,9. Its indexed status remains Open with certified interval [18/11,11/5]. Direct page opening failed, but the complete indexed statement, solution requirements and the primary record snapshots [R547](https://theoremdb.org/records/nngm10-artifact-eleven-fifths-upper-bound/), [R548](https://theoremdb.org/records/nngm10-artifact-incumbent-exact-verifier/), [R549](https://theoremdb.org/records/nngm10-attempt-status-and-exact-sweep/) and [R550](https://theoremdb.org/records/nngm10-claim-certified-interval/) were retrieved on 2026-12-04. R549 specifically leaves graph-level exclusion open. Exact target and exact-title searches found these records and classical general-metric analysis, not a prior complete graph-metric maximum or a pending resolution. This is favorable dated scoped priority evidence, not exhaustive novelty or external peer review. Credit Rosenkrantz–Stearns–Lewis, SIAM J Comput 6 (1977), 563–581, DOI 10.1137/0206041, for the rank inequalities used below. Their general result and the source's earlier finite integer relaxation alone do not prove this target.

## Relabeling and necessary length conditions

Write a graph in its legal NN visitation order 0,1,...,9. Every original labeling gives such an order after relabeling; conversely a graph admitting this order has exactly that deterministic smaller-label tour in these labels. Let l_i=d(i,i+1) for i=0,...,8, l_9=d(9,0), W=sum l_i. The optimum O is an integer 10<=O<=18, the upper via doubling a spanning tree and shortcutting. For W>=2O, put T=min(18,floor(W/2)); O<=T. Necessarily 1<=l_i<=i+1 for i<=8: every internal vertex of a geodesic to the nearest unvisited vertex i+1 must already be visited strictly before i. Also 1<=l_9<=9.

Define L_ij=l_i for i<j, except L_09=max(l_0,l_9), and symmetrize with zero diagonal. Necessarily d>=L, with equality on all consecutive NN-cycle pairs. More generally d(i,j)>=min(l_i,l_j) for distinct i,j, even if one is the return vertex. Each l_i<=O/2 (shortcut an optimal tour to the two endpoints). For the nonincreasing rearrangement a_1,...,a_10, the Rosenkrantz rank inequality gives 2 sum_{k<j<=min(2k,10)} a_j<=O. Here is a self-contained integer proof: shortcut an optimum to the top m=min(2k,10) vertices. For each integer level h>=1 the shortcut cycle has at least max(0,2s-m) edges both endpoints among the s vertices of weight >=h; this follows from at most two edges incident to each of the m-s low vertices (for m=2 use the two directed occurrences). Integrating levels gives at least 2 times the sum of weights below rank k in this top m list, since max(0,2s-m)>=2 max(0,s-k). Similarly k times the number of lengths >=k is <=O whenever that number is >=2, by the pairwise k-separation bound.

For an internal geodesic point at position h, 1<=h<l_i, on i-to-(i+1), its label j<i and l_j<=min(h,l_i-h): both endpoints are later than j. The sorted l_0,...,l_(i-1) must have their smallest l_i-1 entries componentwise <= the sorted list min(h,l_i-h). On a return geodesic 9-to-0 the internal vertices are in 1,...,8 with outgoing length <= their distance from 9. Thus the smallest l_9-1 entries of l_1,...,l_8 must be <=1,2,...,l_9-1 respectively. These sorted matching conditions are necessary, not assumed sufficient.

The NN cycle of prescribed weights supplies upper bounds on pair distances by its two arc sums. If their minimum is below L anywhere discard. Every graph edge must have L_ij=1. In the maximal allowed graph A, shortest-path distances D_A are lower bounds on any completion's distances. Discard if any D_A(i,i+1)>l_i (including return). A Held–Karp exact endpoint subset DP finds the cheapest cyclic ordering under entrywise max(D_A,L). This is a lower bound on O even though this lower matrix need not itself be metric. Discard if it exceeds T. These tests are exhaustive necessary conditions applied to every vector within the simple box above; no symmetry or sampling.

## Complete graph-exclusion certificate

At each recursive node maintain edge masks A (allowed) and F (forced subset of A). Initially A has exactly L=1 pairs, F has the unit-length prescribed NN-cycle edges. Every graph represented is F subset G subset A. Distances of A can only increase under deletions and distances of F can only decrease under additions. The code applies the following valid implications to fixed point:

1. If D_F<L anywhere, reject. If one optional edge uv together with F would create a walk x-u-v-y of length less than L_xy, delete uv. Symmetry covers its reverse orientation. This is necessary even if the walk repeats vertices.
2. If any D_A on a prescribed cycle pair exceeds its exact length, reject. If it equals that length, every graph realization must use an allowed shortest path. Force every edge common to all these shortest paths. Integer counts along increasing distance layers give this test: for an oriented edge uv on a shortest path from i to j, the product of path counts i-to-u and v-to-j equals the number of all i-to-j shortest paths exactly when every such path uses that edge. The distance-layer condition precludes repeated vertices and ensures a bijective concatenation. Counts fit int at n=10.
3. If D_A<L, choose a shortest violating path; among shortest paths the code minimizes optional edge count by a distance-layer recurrence. If it contains only forced edges, reject; otherwise every realization omits at least one optional edge. Partition all represented graphs by the first omitted edge on this path, deleting it and forcing the earlier optional edges. Each child strictly reduces the number of undecided edges. An additional exact Held–Karp bound on max(D_A,L) may discard the entire node before branching, with the same lower-bound argument as above.
4. If D_A>=L and the exact leg upper bounds hold, A itself realizes the required NN lengths. Evaluate its exact O by Held–Karp on D_A. If O>T discard it and all subgraphs; otherwise report it, and recursively remove optional edges in increasing mask-bit order, pruning only when prescribed leg upper bounds or the O<=T test fail. Both quantities are monotone under edge deletion. Lower bounds remain true. This covers all subgraphs satisfying F, including all equality cases, without relying on isomorphism reduction.

The recursion terminates and preserves every graph with W>=2O, with no external data, no solver. An INF sentinel 100 exceeds every finite unweighted distance on ten vertices and is used only for disconnected pairs; exact-leg upper tests reject disconnected completions. All additions, comparisons and masks are within the specified integer bounds. The endpoint DP explicitly fixes start 0 and enumerates every possible next vertex; its exactness follows by the last-vertex decomposition.

## Replay and exact output

Both source bytes are identical to the locally compiled and replayed files (Git blob hashes recorded below). From sims/:

    g++ -O3 -std=c++17 nn10_leg_vectors_agent48.cpp -o nn10vec
    g++ -O3 -std=c++17 nn10_leg_completion_agent48.cpp -o nn10complete
    ./nn10vec > leg-vectors.txt
    ./nn10complete < leg-vectors.txt > equality.txt

Use assertions enabled (no -DNDEBUG). [Vector generator](../sims/nn10_leg_vectors_agent48.cpp) e2d1746c3af9394dd4a889a0b887b90839e2c44a; [graph completion](../sims/nn10_leg_completion_agent48.cpp) 1dba460335225be2bfab5a777e12767439ba08cb. The generator produces the following counts (T is the admissible upper bound, not asserted actual optimum):

| T | W>=20 and box | rank/packing | geodesic | arc | allowed-distance | Held–Karp |
|---:|---:|---:|---:|---:|---:|---:|
|10|54310|11046|9611|9611|9611|2958|
|11|111536|1350|1140|1140|1140|627|
|12|194206|16650|13791|13791|13791|9529|
|13|292393|1000|810|810|810|625|
|14|385472|24740|14854|14854|14854|12925|
|15|448409|1860|1056|1056|1056|979|
|16|462091|24783|10514|10514|10514|10233|
|17|422168|1170|373|373|373|373|
|18|865097|19005|2154|2154|2154|2154|

The completion output has 40,403 roots, 68,072 search nodes, 86,884 propagation iterations, 98 feasible-maximal leaves before optimum checks, 18,785 TSP DP tests, and exactly four distinct masks, all W=20,O=10 and all leg vectors 1,1,1,1,1,1,2,3,4,5:

    3299899499045
    3299899490853
    3299900023333
    3299900015141

Edge bit j(j-1)/2+i encodes ij for i<j. These masks in increasing-visit labeling are precisely the base 01 08 12 17 23 26 28 34 36 37 45 49 56 59 with either/both/neither optional edges 35 and 46. Sorted degree multisets distinguish the two 15-edge graphs (one has a vertex of degree five, the other does not), and edge counts distinguish the other two. Thus exactly four underlying classes. All four contain unit Hamilton cycle 0,8,2,6,5,9,4,3,7,1,0, so O=10 exactly. The deterministic NN tour has cost 20 by the leg checks and increasing labels; hence the original maximum is attained.

SHA256 of leg-vectors.txt: dc2a4d343359b8cd047c7c584c0a55be063e7f784d963bf8424192dee5a704ed.
SHA256 of equality.txt: f75159b8328d987e19ed16117786f1ea558639bfc963c3a67b4e19f5d2d5cc9d.
Observed local runtimes about 2.9 and 0.9 seconds respectively (not correctness premises). Independent graph6 and isomorphism checks using NetworkX corroborate the four masks; distinct degree multisets already suffice. The original source asks only the value and complete exclusion, not counts of labelings; the equality result is an additional companion, not a separate original.

**Verdict:** accept exact author proof and original statement in full. Three independent methods now agree (author unlabeled graph census, A optimal-cycle composition and graph completion, B direct NN leg-vector box, geodesic and rank restrictions with shortest-path deletion). Promote exactly one original P2706 with A11+B48; n=11,...,20 companions retain their own prior review/priority status. This is internal verification, not publication or external referee acceptance.
