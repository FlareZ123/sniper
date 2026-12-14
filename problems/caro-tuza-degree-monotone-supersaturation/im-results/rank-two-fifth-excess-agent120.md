# Exact fifth excess, balanced-cut obstruction and pure-addition parametrization

Agent 120, 2026-12-14. Successor to completed issue #5279 and [exact fourth-excess theorem](rank-two-fourth-excess-agent120.md), blob `a72308a5582ab0f08a9c522a78fdffbb1bd36bae`. This is a new complete author-level companion, not another original §6(2) count. The new general balanced-cut construction gives a genuine obstruction to an overly optimistic uniform even-order threshold.

## 1. Exact fifth-excess theorem

Keep the unrestricted rank-two definitions: n=2M or 2M+1, f=M²−1 or M(M+1), e=f+5, P the count of unoriented simple weakly degree-monotone three-vertex paths, R the count of equal-original-degree edges, P₀ the minimum P among R=0 graphs.

For n≥15, min P=P₀=5(M+1), min R=0. There are exactly two extremizer isomorphism classes: the distinct-size complete bipartite backbone K_(a,b) with (a,b)=(M−1,M+1) in even order or (M,M+1) in odd order, and either a five-edge star or the disjoint union of a three-edge and a two-edge star inserted in A, with remaining vertices isolated internally. The smaller exceptional orders are exactly:

| n | e | min P | min R | P₀ | P-minimizer classes | P₀-minimizer classes |
|---:|---:|---:|---:|---:|---:|---:|
|6|13|27|4|infeasible|1|0|
|7|17|22|1|infeasible|1|0|
|8|20|22|1|infeasible|2|0|
|9|25|29|0|29|1|1|
|10|29|20|0|20|1|1|
|11|35|34|0|34|3|2|
|12|40|24|0|24|1|1|
|13|47|35|0|35|1|1|
|14|53|35|0|35|1|1|

Orders below six are infeasible. At n=13 the unique minimizer is the canonical five-star, whereas n=14 has a genuine strict improvement over the eventual value 40. At n=10 the unique minimizer is K_(5,4,1). At n=12 it is K_(6,6) with two disjoint two-edge stars spanning one part. At n=14 it is K_(7,7) with disjoint two- and three-edge stars spanning one part and one cross edge deleted at the three-star center. The latter two constructions are instances of the all-k theorem in §3.

Masks use lexicographic unordered pairs with first pair least significant bit; they are representative exact graphs. For n≤12 our canonical keys use degree-ordered lexicographic strings; for n=13,14 they use individualization/refinement. They need not be numerically smallest masks.

| n | representative z for each P-minimizer class |
|---:|---|
|6|32764|
|7|2064316|
|8|255843960; 234602104|
|9|60127245552|
|10|28896522793456|
|11|17345877853586368 (R=0); 29730759648986080 (R=0); 29590056520369120 (R=1)|
|12|12143956117090699232|
|13|248081036536128603033536|
|14|793679870598315864395354048|

[Literal Lean witness and scalar checks](../formal/RankFive120.lean), blob `e0fc35e7e3e1c85d7b52a5e7dccdf7b25e5c0cf3`: 12 witness checks, one all-budget list and two general balanced-forest feasibility lemmas. Local Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, ordinary decide and omega; standard axioms only (12 propext, one axiom-free, two standard trio). No claim that enumeration completeness or graph reasoning is end-to-end formalized.

## 2. Analytic tail and exact finite closure

Apply A8's now twice independently accepted uniform cutoff, [exact proof](rank-two-small-linear-cutoff-agent8.md) blob `21bab6d7ea4480756efc2c1284516f0d00c9d0f1`, for odd M≥11 (n≥23), even M≥15 (n≥30). It gives both minima 5(M+1), R=0, canonical complete cut, and addition graph H with five edges and R(H)=P(H)=0. The fourth-excess independent review reconstructed all parts of this theorem. The new finite closure does not depend on A71's concurrently sharper cutoff.

An edge-containing connected component of a graph with R(H)=P(H)=0 is bipartite with each vertex either strictly higher or strictly lower in degree than every neighbor. If it contains two or more high vertices, each high vertex has a path to another high vertex, so at least one of its low neighbors has degree ≥2, forcing every high vertex to have degree ≥3. The total edge count is the sum of high degrees and is at least six. Thus every connected component with at most five edges is a star, with at least two edges (a single edge ties). The only five-edge component partitions are 5 and 3+2. Both fit exactly when a≥7; the five-star alone fits at a=6. Their degree multisets distinguish them.

For the finite search, use [rank_two_excess_fast_agent120.cpp](../sims/rank_two_excess_fast_agent120.cpp), exact blob `fe00d4ce506f5f0aa62c23212d284a648d0bdfc5`. It extends the previous independently implemented fourth-excess enumerator with a connected-component catalog, exact individualization/refinement keys and a new safe open-path pruning bound. Compile g++ -O3 -std=c++17 -Wall -Wextra. Usage ./rank2 small n k or ./rank2 core n k [U]; default U=k(M+1). For n=9,10,11,12,14 use U=29,20,34,24,36 respectively. The explicit R=0 witnesses above (even better than U at n=14) certify these caps. Otherwise use the canonical star. Small n=6,7,8 enumerate respectively 105,5985,3108105 labeled graphs; their labeled P-minimizer counts are 60,210,5880. All graphs are scored, so R=0 infeasibility is exact there.

The following table covers every remaining n not in the analytic tail. Counts are completed cut representatives after pruning, not whole labeled graph counts. T_max is the exact floor of (n²e−4e²+6nU)/n², proved in the earlier manuscript.

| n | U | T_max | completed | P≤U | minimizing cuts | noncanonical minimizing cuts |
|---:|---:|---:|---:|---:|---:|---:|
|9|29|13|23584|12|12|12|
|10|20|7|150|2|2|2|
|11|34|13|1220309|3|3|3|
|12|24|7|104|2|2|2|
|13|35|10|17082|1|1|0|
|14|36|11|74517|4|2|2|
|15|40|10|8360|2|2|0|
|16|45|12|682503|2|2|0|
|17|45|10|2535|2|2|0|
|18|50|12|155082|2|2|0|
|19|50|10|475|2|2|0|
|20|55|12|41363|2|2|0|
|21|55|10|132|2|2|0|
|22|60|12|9662|2|2|0|
|24|65|12|1561|2|2|0|
|26|70|12|640|2|2|0|
|28|75|11|257|2|2|0|

At n=14 exactly two minimizing cuts deduplicate to the single class in §1. At n=11 three cuts yield three classes, two with R=0; at n=9 all 12 cuts deduplicate to one. In all other n≥9 except the one n=11 class, every minimizing graph has R=0. For every n≥15 exactly one star cut and one other pure-addition cut survive. By the analytic classification above the latter is precisely the disjoint three- and two-stars.

### Exact coverage of the faster implementation

The original maximum-cut bound, row-count sorting in A twin classes, stabilizer subdivision in B by previous-row incidence, triangle loss, balanced untouched bound, degree-square marginal relaxation and centered-score completeness remain as proved in the fourth-excess manuscript. The new algorithm differs as follows.

* Connected catalog: start with K₂. Every connected graph with t≥2 edges either has a cycle, so remove a nonbridge edge and stay connected, or is a tree, so remove a leaf. Therefore the entire connected catalog is generated by adding one missing edge within a previous connected type or attaching one new leaf, restricted to the largest feasible part size. One representative of each pair of twin classes (or each twin class for a leaf attachment) suffices. For a fixed part size n, enumerate all multisets of nontrivial connected types in nondecreasing library index, with total edges t and total vertices at most n, filling the remainder with isolates. This generates every internal graph type exactly once.
* Isomorphism keys: initial colors are degrees. Refine by sorting the pair of current color and sorted multiset of neighbor colors, assigning compact colors to distinct signatures in lexicographic order. Refinement never merges colors and stabilizes. At a nonsingleton cell, choose its first color, individualize each possible vertex as a singleton followed by the remaining cell, refine and recurse. Actual twin choices can be skipped because the transposition fixes all other vertices and current colors. Isomorphic inputs have isomorphic search trees with matching leaves, so their minimum leaf adjacency string agrees. Conversely identical minimum strings describe identical relabeled adjacency and hence prove isomorphism; include vertex count. This is exact even when simple color refinement is not a complete invariant. Whole graphs through n=12 retain the earlier degree-ordered key; n=13,...,16 use the new key.
* Open-path pruning: at any row boundary a vertex v has remaining degree decrement cap c_v (zero for processed A rows; otherwise the row or column max-cut cap, truncated by L remaining deletions). Hence its final degree lies in [d_v−c_v,d_v]. A currently present edge is guaranteed to survive if internal, if its A row is already processed, or if one endpoint cap is zero. A currently absent endpoint edge stays absent. For each middle v, among guaranteed neighbors count x with d_x≤d_v−c_v and y with d_y−c_y≥d_v, requiring x≠y and xy currently absent. Every such path is monotone in every completion and is nontriangular. The only possible double count is when both x,y satisfy both comparisons; then both and v have the same fixed final degree. Subtract one per such unordered pair. This yields a rigorous lower bound on open monotone paths, disjoint from the triangle lower bound. If their sum exceeds U, discard the row branch. No assumption about future adjacency or unknown exact degrees is made.
* Pair prefilter: before constructing full cross graphs, the same triangle-loss inequality using the two internal max degrees and internal triangle counts discards impossible pairs. This only reorders an already proved necessary bound.

Every actual minimizer has a true maximum cut, so these necessary pruning conditions never remove all representations of a minimizer. Every accepted completed graph is genuine. The bounded search plus reviewed tail gives the complete theorem. The code asserts n≤30,T_max≤14; do not silently use it outside these bounds.

## 3. New balanced spanning-star theorem (all k)

Let k≥3, n=2M and e=M²−1+k. Consider a balanced complete bipartite graph K_(M,M), with a spanning star forest H inserted in B. Every star has at least two edges, so its leaves have B-degree 1 and centers have B-degree ≥2. Every original degree on B is strictly larger than every degree on A, and internal edges are strict leaf-to-center; no internal monotone P3 exists. Thus each internal edge contributes exactly M monotone paths, one through each A vertex adjacent to its leaf, and no other path is monotone.

**Zero-deletion regime.** If k≤M and 2M≤3(k−1), put t=k−1, c=M−k+1. Then c≥1 and t≥2c. Take c−1 two-stars and one star with t−2(c−1)≥2 edges. Their total number of vertices is t+c=M. Add H with no cross deletion. This gives
    e=M²+k−1, R=0, P=M(k−1),
strictly below k(M+1).

**One-deletion regime.** If M≥k+1 and 2M+1≤3k, put t=k,c=M−k. Then c≥1 and t≥2c+1. Choose c−1 two-stars and one star with r=t−2(c−1)≥3 edges, spanning B. Delete one cross edge from the r-star center to any A vertex. Its original degree is now M+r−1≥M+2, strictly above its leaves (M+1); all B degrees remain above all A degrees (≤M). Every leaf retains all M cross edges, so exactly the same monotone-path count applies:
    e=M²+k−1, R=0, P=Mk.
This is strictly below k(M+1) by k. In particular at M=floor((3k−1)/2), the hypotheses hold for all k≥3. Any true uniform eventual even cutoff M_*(k) must therefore satisfy
    M_*(k) ≥ ceil(3k/2).
This is a new lower-bound construction matching the fifth-excess anomaly at M=7 and explaining the small exact n=6,k=3 and n=8,k=4 anomalies. The scalar existence conditions are kernel-checked by forestZero and forestOne. It does not settle the gap to A71's sufficient M≥2k+4.

More generally if m cross deletions occur only at centers, at most r−2 at each r-star, then every center remains strictly above its leaves and all leaf cross edges remain. With t=k−1+m, c=M−t≥1, the necessary and sufficient scalar conditions for this spanning-star construction are t≥2c and m≤t−2c (center deletion capacity), together with per-center deletion capacity M, which is automatic since r≤M−1. Its exact score is P=Mt, R=0. For M>k, a strict improvement over k(M+1) in this restricted family requires t≤k, hence m≤1. Thus the two preceding regimes exhaust the strict improvements of this construction type in that range.

## 4. General exact parametrization of pure addition graphs

For any connected edge-containing H with P(H)=R(H)=0, every vertex has neighbors all strictly greater or all strictly smaller in degree. Call the latter vertices high. This is a canonical bipartition. With h high vertices indexed by [h], each low vertex corresponds to a nonempty subset S⊆[h] of high neighbors; let m_S be its multiplicity. High degrees D_i=sum_{S containing i}m_S. The exact conditions are:
* every high vertex has D_i>0;
* for all S with m_S>0 and i∈S, D_i>|S|;
* the hypergraph on [h] with edges S of positive multiplicity is connected (for h=1 this is automatic).
Then the resulting incidence graph is connected, simple and satisfies P=R=0; conversely every such connected graph has this representation. Edge count is sum |S|m_S, vertex count h+sum m_S. Isomorphism is exactly the orbit of the multiplicity array under permutations of [h], since high/low roles are intrinsic and low vertices with a fixed neighborhood are interchangeable.

For h=1 the graph is a star of at least two edges. For h≥2 every high vertex has degree≥3 by connectedness as above, so h≤floor(k/3). This gives a finite exact enumeration of all equality addition types for any k, with vertex capacity a, by enumerating the connected multiplicity arrays then multisets of components. For k≤5 it proves the star classification. At k=6 there are four connected types: the six-star and two degree-three high vertices with q=1,2,3 common low neighbors, and 3−q private leaves on each. Three disconnected types arise from 4+2,3+3,2+2+2 star partitions. Thus seven abstract equality types (subject to smaller-part capacity) already occur at k=6. This parametrization is also a mathematical guide to more efficient equality searches at higher excess.

## 5. Status and next obligations

Complete fifth-excess companion proved by exact finite coverage plus reviewed analytic tail; general balanced lower bound and pure-addition parametrization established in prose with scalar/witness Lean checks. Independent mathematical review and scoped external priority pending; no new original count. Next: exploit the new connected catalog and open-path pruning to close k=6 or sharpen the analytic upper cutoff toward ceil(3k/2). Explore additional nonbalanced constructions rather than merely extending finite verification.
