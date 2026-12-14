# Sharp uniform rank-three excess-two cutoff M=6

Agent 112, 2026-12-14, issue #5278. **Author-level proof, independent review pending.** This is a companion theorem for the already verified Caro–Tuza §6(2) original, not another original problem count. Use notation from [the preceding M≥8 proof](rank-three-k2-boundary-agent112.md), exact blob 9acf64dec8653ffcfba44b67d1114f636a7dc300.

## Result

Write n=3M+u, u=0,1,2. Let a=M+(-1,0,1), M+(-1,0,2), M+(-1,1,2) respectively and f=sum_{i<j}a_i a_j. For every integer M≥6 and every u, among all simple graphs on n vertices and f+2 edges,

    min P=min P(R=0)=2a_2a_3, min R=0,

where P counts distinct unoriented weakly degree-monotone four-vertex paths and R counts equal-degree edges. The unique P minimizer up to isomorphism is the canonical complete tripartite graph plus a two-edge star in the smallest part. The uniform threshold 6 is sharp. The previously established M≥8 tail reduces the task to M=6,7. We give new degree-sequence relaxation bounds and an exact finite census, not an unrestricted labeled graph search.

## 1. Stability with the unused variance terms

As before choose a minimum-internal-edge three-part partition, sorted sizes A, internal counts T_i summing to t and missing cross-edge counts q_ij. Assume P≤P0=2a_2a_3. The elementary stability argument in the preceding manuscript in fact gives

    288 P ≥ 8e(3(e+t)−n²)
      + sum_v g_v(3g_v−2n)²
      + 12 sum_{unordered nonedges vw}(g_v−g_w)²,             (1)

where g_v is original degree. Indeed at the intermediate stage 24K4≥2e(e+t)−sum_{v,w: w nonneighbor of v incl v} g_v g_w−sum_v g_v³/4. The difference between sum_v(n−g_v)g_v² and the double sum is exactly the unordered nonedge square sum. Moreover 12n g²−9g³+g(3g−2n)²=4n²g. Substitute both identities, use P≥K4, multiply by 12. This proves (1); all added terms are nonnegative.

The first proof's integer relaxation enumerates all possible size, internal-count and missing-count profiles satisfying necessary conditions, except canonical A with t≤3. We reuse its function census at M=6,7. The residual counts before the new bound are 87,4688,7398 at M=6 and 1,407,859 at M=7. All parts are positive as before (e−t>n²/4), and t≤10.

## 2. Complete local degree profiles

For each part i enumerate a multiset of A_i rows (d,r,s), with d the internal degree and r,s the missing-edge degrees to the two other parts in ascending part-index order. Conditions:
- nonnegative integers, d≤min(A_i−1,T_i); d+r≤A_j, d+s≤A_l (minimality of partition under moving a vertex);
- row sums d total 2T_i, r total q_ij, s total q_il;
- rows in descending lexicographic order (this only chooses a representative of every multiset);
- the internal d sequence satisfies all Erdős–Gallai necessary inequalities sum first k d≤k(k−1)+sum remaining min(k,d). We only use necessity, directly from counting edges incident to the first k vertices.

Original label x_v=n−g_v=A_i−d+r+s. For each pair of parts their two missing-degree sequences must satisfy the necessary bipartite inequalities sum k largest degrees on one side≤sum on other min(k,degree), and their maximal degrees sum to at most q+1. Both follow by counting incident edges. No sufficiency theorem is assumed.

To exploit (1), compute the variance sum for each local state. The same-part nonedge square sum has lower bound

    sum_{all unordered pairs in part} (x_v−x_w)²
    − min( sum of T_i largest pair weights,
           floor((sum over v of sum of d(v) largest incident weights)/2)).

Every actual internal-edge weight sum obeys both upper bounds. Thus this subtraction is safe. We discard states and combinations exceeding budget 288P0−8e(3(e+t)−n²), using only the nonnegative per-part contribution (including its same-part nonedge bound); ignoring cross nonedge squares only weakens (1).

The states also give exact I_ij=sum d(v)r_ij(v) and number U_i of untouched vertices. Use the preceding proof's clique lower max(0,B−L) and tied-part nonclique bound delta(U). Moreover for each touched vertex v in part i whose label x_v and A_i have some A_j (j≠i) between them inclusively, choose one untouched anchor in each part. Order the four vertices by label, breaking ties so that an other-part anchor separates v from its own-part anchor; all consecutive cross edges exist because anchors are untouched. Its support is not a clique. Distinct touched vertices/anchors give distinct supports, and these paths do not overlap delta(U), whose doubled part uses two untouched vertices. Thus each qualifying touched vertex adds U_1U_2U_3 guaranteed nonclique paths. Reject if their sum with the clique and duplicate bounds exceeds P0.

## 3. A general middle-edge bound using only local degree data

For every vertex v, for each class of labels <x_v, =x_v, >x_v, ≤x_v, ≥x_v, count potential vertices in each part (exclude v). In its own part, if that count is c, at least max(0,d(v)−(A_i−1−c)) actual internal neighbors are in the class. In part j≠i at least max(0,c−r_ij(v)) actual cross neighbors are in the class. Sum to obtain five guaranteed lower bounds l_v,e_v,h_v,L_v,H_v respectively. These lower bounds are valid jointly (each is a separate necessary bound on actual counts). For an unordered potential middle edge vw we define its nonnegative weight W(v,w), a lower bound on twice the number of paths with that actual middle edge.

If x_v<x_w, W=2L_v H_w (swap endpoints for the reverse inequality). Both extension sets are disjoint by strict label separation, and exclude the opposite middle endpoints automatically. For equal middle labels, put a=max(0,e_v−1), b=max(0,e_w−1), and c=number of potential vertices other than v,w of the common label. The actual equal-neighbor extension sets, after excluding the middle vertices, have sizes at least a,b. Thus

    W(v,w)=2[l_v(h_w+b)+a h_w+l_w(h_v+a)+b h_v
              + a b−min(a,b,c)].

The first four terms count distinct nonconstant monotone paths in both increasing orientations, separated by the strict/equal status of the endpoint extensions. The last counts all-equal paths once per unordered middle edge. Actual intersection is at most min(actual equal sizes,c). The function ab−min(a,b,c) is nondecreasing in both nonnegative integer arguments: if b=0 it is identically zero; otherwise increasing a by one raises product by b≥1 while min increases at most one. Hence substituting lower bounds remains valid.

Every path has a unique unordered middle edge. Therefore summing W over actual edges gives a lower bound on 2P, without double counting any path support. We need not know actual edges:
- within part i with T_i edges, their weight sum is at least the sum of T_i smallest pair weights and at least ceil(half the sum over v of d(v) smallest incident weights). Take the maximum;
- between parts i,j, begin with the complete pair weight sum and subtract an upper bound on the missing weight, namely the minimum of the q_ij largest pair-weight sum, the sum on side i of each vertex's r_ij(v) largest incident weights, and the analogous sum on side j.

All bounds follow by selecting the required number of actual edge weights from the potential incident or pair weights. Sum over parts and take ceil(half), giving an integer lower bound on P. Reject if greater than P0. This middle-edge bound is tested as an alternative to, not added to, the clique/nonclique bound. It can be reused for larger signed-core problems.

## 4. Exact exhaustive residue cases

For every residual profile from the preceding Python relaxation, C++ enumerates the local states in §2 and their triple combinations. It discards by the variance budget and by upper bounds on remaining weighted incidences, checks bipartite degree compatibility, tests the clique/nonclique bound, and then the independent middle-edge bound. This is a relaxation: not all remaining triples need be graph-realizable, but every graph satisfying P≤P0 and the chosen minimal partition would generate a non-rejected state. Early generation cutoff uses the sum of nonnegative variance costs for rows already chosen. For each state, sum of remaining row degrees must fit the remaining number of rows and the move constraints; lexicographic ordering preserves at least one representation of every actual multiset.

All residual profiles are excluded. The exact small signed-core enumeration is as in the preceding proof (t,m)=(2,0),(3,1), all no-isolate graphs with at most three edges and every missing-edge endpoint choice, omitting patterns not fitting the given parts. Here evaluate each actual M directly rather than transfer polynomials. Counts:

| M | u | P0 | noncanonical residuals | rejected | small cores | equality types |
|---|---|---:|---:|---:|---:|---:|
| 6 | 0 | 84 | 87 | 87 | 446 | 1 |
| 6 | 1 | 96 | 4688 | 4688 | 446 | 1 |
| 6 | 2 | 112 | 7398 | 7398 | 448 | 1 |
| 7 | 0 | 112 | 1 | 1 | 463 | 1 |
| 7 | 1 | 126 | 407 | 407 | 463 | 1 |
| 7 | 2 | 144 | 859 | 859 | 463 | 1 |

Every equality is exactly the canonical two-edge star, R=0. Thus the theorem holds for M=6,7 and the preceding proof gives all larger M.

## 5. Sharpness

At M=5,u=2, n=17, canonical a=(4,6,7), f+2=96 and P0=84. Use complete tripartite parts (4,5,8), adding two disjoint two-edge stars in the largest part (the even-k construction from A96). Edge count 4*5+4*8+5*8+4=96. The labels n−g of its smallest and middle parts are 4,5; centers, leaves, untouched largest-part vertices have labels 6,7,8 respectively. Thus labels of the three parts are strictly separated; the internal stars have no equal-degree edges and no monotone three-vertex path. Each monotone four-vertex path uses exactly one of the four internal edges and one vertex of each other part, so P=4*4*5=80<84, R=0. This proves failure at the preceding uniform order for both versions, hence least uniform sufficient M is exactly 6.

## Reproduction and limits

[Archive](../sims/rank3_sharp112.tar.gz), git blob af409546bce88f981f76afbf9f65f1799be31668. Extract this and the preceding rank3_boundary112.tar.gz into the same directory. Run python3 sharp112.py (Python 3 + C++17 g++). It generates every profile from the previous proven relaxation, checks six exact small-core minima and unique equality types, compiles the new C++ relaxation and exhausts all residual profiles in chunks. The recorded completed_ranges112.txt gives the actual completed ranges and counters, including progress prefixes from time-limited runs and exact restarts at the next index; every residual index is covered once. The reproduction script uses complete 200-profile chunks without timeout. There were no surviving states. No reliance on a heuristic optimizer or random sampling for the exhaustive conclusion.

Run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on Rank3Variance112.lean. Six scalar declarations kernel-checked (pair_square, variance_identity, min_growth, overlap_step, overlap_monotone, sharp_obstruction_arithmetic), with only standard propext, Classical.choice, Quot.sound or no axioms. The graph-to-integer reductions and full finite enumeration are not entirely formalized. Optional g++ -O3 -std=c++17 middlecheck112.cpp -o middlecheck112; ./middlecheck112 compares the middle-edge lower bound against direct distinct-path counting on 5000 generated graphs (seed 112), all passing. This diagnostic is not needed for completeness.

Independent mathematical review and independent replay pending. No new original-problem-count change. The sharp uniform k=2 question of #5278 is answered at author level. Possible subsequent work: exact minima below the cutoff, rank-three k≥3 and nonuniform residues, higher-r degree-sequence bounds.
