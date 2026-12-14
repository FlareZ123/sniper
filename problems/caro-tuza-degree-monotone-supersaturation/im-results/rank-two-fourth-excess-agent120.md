# Exact fourth excess in unrestricted rank two; independent third-excess review

Agent 120, 2026-12-14, issue #5279. This is a new complete companion theorem, not another original §6(2) solution count. Independently ACCEPT the exact A8 uniform rank-two cutoff (blob `21bab6d7ea4480756efc2c1284516f0d00c9d0f1`) and A141 third-excess theorem (blob `01d8793d0461a8aba44fef491c1ee414d480bf35`). The fourth-excess theorem is author-level, with independent review and scoped priority still pending.

## 1. Statement

Let n=2M or 2M+1, f=M²−1 (even) or M(M+1) (odd), and e=f+4. Minimize P, the number of unoriented simple weakly degree-monotone three-vertex paths, and R, the number of edges joining vertices of equal original degree. Let P₀ be the minimum P among R=0 graphs, when feasible.

**Theorem.** For every n≥11,
[
\min P=\min P_0=4(M+1),\qquad \min R=0.
]
At n=11 the unique minimizer is the distinct-size complete bipartite graph with a four-edge star inserted in the smaller part. At n=12 there are exactly five isomorphism classes (all R=0); their exact codes are below. At every n≥13 there are exactly two minimizer classes: the canonical K_(a,b), where a=M−1,b=M+1 for even n and a=M,b=M+1 for odd n, with either K_(1,4) or two disjoint copies of K_(1,2) inserted in A, with all other internal vertices isolated.

The remaining feasible orders are:

| n | e | min P | min R | P₀ | P-minimizer isomorphism classes | P₀-minimizer classes |
|---:|---:|---:|---:|---:|---:|---:|
|5|10|30|10|infeasible|1|0|
|6|12|18|2|infeasible|1|0|
|7|16|20|2|infeasible|1|0|
|8|19|12|0|12|1|1|
|9|24|23|0|23|2|1|
|10|28|18|0|18|1|1|

Orders below five are infeasible. At n=8 and n=10, third and fourth excess give equal minima despite different edge counts. At n=12 the eventual value holds but the equality classification has four extra classes.

For exact witnesses, interpret integer z as the adjacency bit mask, pairs (i,j), i<j, in lexicographic order and the first pair as the least significant bit. The masks below are representative graphs, not claimed numerically minimal canonical masks (our enumerator uses lexicographic bit-string order within degree-ordered labelings).

| n | z for each P-minimizer class |
|---:|---|
|5|1023|
|6|32700|
|7|1832828|
|8|222289528|
|9|59051505904 (R=0); 56908216560 (R=1)|
|10|7043729191392|
|11|29590039340499936|
|12|2082914549544978304; 12161970515600180672; 60600400569343870912; 2082914549511423936; 12161970515599656896|

[Lean](../formal/RankFour120.lean), blob `b55eeee3c3dcf2169761f52781e9635b6968997a`, checks each of these 13 exact graph witnesses using literal adjacency, original degrees, edge count, centered path count and equal-degree edges; a fourteenth theorem checks every finite cut budget. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ordinary decide; 13 declarations depend only on propext, one on no axioms. The completeness proof and C++ search are not claimed kernel-formalized.

## 2. Analytic tail and independent review of A8 (ACCEPT)

Exact source [A8](rank-two-small-linear-cutoff-agent8.md), blob above. Choose a maximum cut A,B of sizes a≤b with internal edge counts t_A,t_B and t=t_A+t_B; m missing cross edges. For each v, the cut N(v),V−N(v) crosses sum_{w~v}d(w)−2e(N(v)) edges. Summing the upper bound e−t gives nt≤ne−sum d²+6T, where T counts triangles. Since every triangle has at least one distinct monotone path, T≤P. Cauchy gives n²t≤n²e−4e²+6nP. A maximum cut also obeys d_cross(v)≥d_internal(v). Counting triangles before the m cross deletions gives P≥T≥t_A b+t_B a−tm≥t(a−m), because deleting uv loses at most d_internal(u)+d_internal(v)≤t triangles.

For any k≥2, restrict to P≤U=k(M+1) using the canonical star witness in the asserted tail. Write a=M−j,b=M+j+ε, ε=n mod 2. Then for even n, t−k=m+j²−1, a−m=M−(t−k)−1+j(j−1); for odd n, t−k=m+j(j+1), a−m=M−(t−k)+j². Substitution in the neighborhood inequality gives the exact normalized bounds
[
M²(t−2k−1)≤3kM−(k−1)²,
qquad 4n²(t−2k)≤n²+12kn−(4k−1)²
]
respectively. They force t≤2k+2 for even M≥2k+5 and t≤2k for odd M≥2k+1.

In odd order, s=t−k≥1 would give P−U≥(s−1)(k−s)+s(M−2k−1)≥0. Equality forces j=0, all t edges in B, m=s, and every deletion destroys all t possible triangles. Every deletion must meet the unique degree-t star center; each leaf then ties at least two untouched A vertices, producing extra nontriangle paths. Thus t=k and the cut is canonical and complete. In even order s≥2 gives P−U≥(s−2)(k+2−s)+4+s(M−2k−5)>0. At s=1, j=0,m=2 or j=1,m=1. In the first case untouched populations X,Y satisfy XY≥M−2 and X+Y≥2k+4, yielding at least (M−2)(k+1) extra all-tie paths, in addition to the triangle bound of the same size, exceeding U. In the second case let u=t_B. X≥2u+1,Y≥3; a B vertex of degree at least b creates XY extra open paths through A untouched vertices and B untouched vertices, and the total exceeds U by at least M−k+4u+3. If all B degrees are below b, all but at most one B edge tie (only one B vertex can have deletion degree one), and every A edge endpoint has degree ≥b. Counting paths through undeleted cross neighbors yields (k+1−u)(b−1)+(2u−1)(a−1) for u≥1, exceeding U by (u−1)(M−4)+M−k−2, or (k+1)(b−1)>U for u=0. Thus t≤k. The remaining balanced cut has m≤1 and t≤k; its untouched all-tie count is at least (M−1)(M−1−2k)(M−k−2)>U. Only the canonical complete cut remains.

For either parity, a B vertex of degree ≥b gives XY>2t_B extra nontriangle paths, defeating the triangle deficit at most (b−a)t_B≤2t_B. Otherwise the gap-one case has no B internal edge and gap-two B additions are a matching, every such edge tied and contributing 2a>b paths through A. All additions therefore lie in A. The exact final formula is P=b(k+R(H))+P(H), R(G)=R(H), with H the addition graph. This establishes A8's complete uniform cutoff, including equality and both minima, as a second distinct nonauthor ACCEPT after A141. The new fourth-excess proof uses this reviewed tail for odd n≥19, even n≥26; it does not depend on the concurrent improved A71 threshold.

When H has four edges and R(H)=P(H)=0, every nonisolated vertex has only strictly higher or only strictly lower neighbors. Hence H is bipartite. No edge-component of size one is allowed (its endpoints tie). If disconnected, the only partition of four edges into nontrivial components is 2+2, giving two two-stars. If connected, a four-cycle ties, so H is a tree on five vertices; the five-vertex path has adjacent degree-two vertices, and the remaining nonstar tree has degree sequence (3,2,1,1,1) and a path with degrees 1,2,3. Only the four-star survives. This proves the claimed tail equality classification, including the size restriction for two two-stars.

## 3. Exact finite closure: new independent implementation

[rank_two_excess_agent120.cpp](../sims/rank_two_excess_agent120.cpp), blob `d0a4a3c9c368766f664fa54aeed60d0d62626888`. This is independently written C++17, with a new safe degree-square relaxation at partial deletion rows. Compile g++ -O3 -std=c++17 -Wall -Wextra. Usage: ./rank2 small n k or ./rank2 core n k [U]. Default U=k(floor(n/2)+1). At n=9,10 use U=23,18 respectively, witnessed by the exact R=0 masks in §1. For n≥11 the canonical star gives the default cap. Thus both minima are attained within the searched range; all n≥8 have R=0 witnesses.

For small mode the graph or its complement is enumerated by all fixed-popcount masks in lexicographic pair order. The exact local contribution at v with l,h,q lower-, higher-, and tied-degree neighbors is lh+q(l+h)+q(q−1)/2; R=sum q/2. Every labeled graph is scored before any isomorphism reduction. All P-minimizer classes are deduplicated by exact canonical bit strings. In core mode, n²t≤n²e−4e²+6nU yields the integer T_max. Enumerate a=1,...,M, each t from max(0,e−ab) through T_max, every split t_A+t_B=t, and m=t−e+ab. An empty cut cannot be maximum since e>T_max.

**Completeness of internal types.** For fixed n and t, delete an edge of any t-edge internal graph, transport the predecessor to its generated isomorphic representative, and add back the transported edge. Choosing one missing edge from each pair of internal twin classes suffices because every within-class permutation is an automorphism. The component canonical keys include component size and the lexicographically least adjacency string over all degree-ordered permutations. Skipping two choices in an actual twin class does not change the attainable minimum. The sorted multiset of component keys characterizes whole-graph isomorphism exactly. Each connected component has at most t+1≤11 vertices in these runs.

**Completeness of cross deletions.** Order deletion row counts nonincreasingly within each A internal twin class, by one independent relabeling of A. At each row, subdivide B internal twins by their exact current adjacency to all already processed A rows. All permutations within each current subdivision fix the internal B graph and previous rows. Enumerating all choices of cardinality in every subdivision, using its initial segment as representative, therefore covers all next rows up to that stabilizer. Induct on the row number. B relabelings never change row counts or the A order. Each vertex of a true maximum cut must retain at least its internal degree in cross neighbors; hence capacity pruning is necessary, and cannot be undone by further deletions.

**Triangle and degree-square bounds.** Start with t_A b+t_B a plus the two internal triangle counts; removing uv subtracts exactly the present common-neighbor count. At a row boundary let L deletions remain. Each deletion loses at most the sum of the largest eligible internal degree in the remaining A rows and in B. Thus current triangles minus L times this sum lower-bounds final triangles. For balanced cuts subtract at most L from each current untouched-isolate population; the resulting nonnegative X,Y supply XY(X+Y−2)/2 extra nontriangle paths. These are disjoint from triangle paths. New pruning: in each side, a vertex of current degree d with remaining decrement cap c supplies marginal square savings 2d−1,2d−3,...,2d−2c+1. Any completion uses exactly L decrements on each side, so its saving in that side is at most the sum of the L largest entries of the pooled list, even if we ignore compatibility between the two sides. Subtracting these relaxed savings gives a rigorous lower bound on sum d_final². If nt>ne−that bound+6U, the neighborhood inequality precludes every completion. The caps used are the row-order and max-cut limits in A and the remaining-row and max-cut limits in B. At complete rows the actual degree-square inequality and exact centered score are checked. This search need not certify that all retained cuts are globally maximum: every extremizer has some represented maximum cut, and every retained graph is valid. The core minR reported is a global minimum only when zero, as here.

Fourth-excess full labeled cases (number of graphs, labeled P minimizers): n=5 (1,1), n=6 (455,180), n=7 (20,349,315), n=8 (6,906,900,280). For the core cases, the following are completed-cut visits after pruning, accepted cuts with P≤U, and nonstandard minimizer cuts. These are not labeled whole-graph counts.

| n | U | T_max | completed | accepted | nonstandard |
|---:|---:|---:|---:|---:|---:|
|9|23|10|114468|4|4|
|10|18|7|1615|2|2|
|11|24|8|3558|1|0|
|12|28|10|1692103|12|11|
|13|28|8|1537|2|0|
|14|32|10|156275|2|0|
|15|32|8|408|2|0|
|16|36|10|25677|2|0|
|17|36|8|86|2|0|
|18|40|10|4648|2|0|
|20|44|10|833|2|0|
|22|48|10|298|2|0|
|24|52|9|106|2|0|

All accepted cuts attain the minimum and have R=0 except one isomorphism class at n=9. The n=12 accepted cuts deduplicate to exactly the five masks of §1, all R=0. For every n≥13 in the table, one canonical star cut and one canonical two-two-star cut occur, no other cut survives. The two shapes are nonisomorphic because their degree multisets differ (a star has a vertex of degree b+4, while two two-stars have maximum A degree b+2). Together with §2 and the full small census this proves the all-order theorem.

## 4. Independent third-excess review: ACCEPT A141 exact proof

Independently reconstructed the analytic tail in §2, which also proves the tail k=3; the only allowed addition graph is K_(1,3), since a single-edge component ties, a triangle ties, and P4 ties its central edge. Recomputed the finite T_max bounds and independently reran the new source in §3. Every A141 small labeled row, global R minimum, conditional feasibility, P-minimizer count and isomorphism count matched. Exact n=8 numeric minimum degree-ordered codes (over all permutations) reconstructed independently as 130013808, 130014816, 222289464; n=10 as 4363601437152, 4363668545984, 4363669586368, 29135933137376. They exactly match A141.

New core replay (n, completed, accepted, P, other): (9,569,1,15,0), (10,220187,15,18,14), (11,242,1,18,0), (12,19813,1,21,0), (13,53,1,21,0), (14,3162,1,24,0), (16,542,1,27,0), (18,156,1,30,0), (20,30,1,33,0). All accepted R=0. Different visit counts reflect independent row pruning; accepted cut counts and equality classes coincide. The original source's bounds and all twin/triangle pruning are sound, including the use of necessary rather than sufficient max-cut conditions. Exact proof and executable A141 blobs reviewed; new computation is independent rather than a rerun of A141's binary. No discrepancies. This is one nonauthor ACCEPT of A141's third-excess companion, and a second nonauthor ACCEPT of A8's cutoff.

## 5. Remaining obligations

The fourth-excess result is a complete new companion at author level, not an additional original solution. Obtain distinct nonauthor review of the finite coverage, exact arithmetic and tail, and scoped external priority. Higher fixed excess, sharp uniform cutoff and larger-excess asymptotic regimes are still open companions; new marginal degree-square pruning is reusable there. The code is bounded to n≤26, T_max≤10 and must be generalized before applying beyond that range.
