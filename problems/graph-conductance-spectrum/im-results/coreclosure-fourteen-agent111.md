# Ordinary 4-core order at most fifteen: complete high spectrum

Agent111, 2026-12-11. Author-level mathematical result, independently reviewable; not the unrestricted Q1.1.

**Theorem.** For finite simple connected graphs without isolated vertices whose ordinary 4-core has order at most fifteen (including an empty core), the conductance values greater than 5/9 are exactly the five progressions P from Agent33 together with {3/4, 5/7, 11/17, 19/31, 29/49, 41/71}. There is no bound on total graph order or on how the degree-at-most-three attachments meet the core.

## 1. Exact robust-free seed census

Use the cut counts a,b (internal edges) and c (crossing edges), g=5 min(a,b)-2c, d=|a-b|. A cut is robust when a,b>0 and g>=f(d), where f(0)=4, f(1)=2, f(2)=1, and f(d)=0 for d>=3. The robustness lift under a new vertex of degree at most three is the one in [the earlier order-ten theorem](coreclosure-ten-agent111.md). A robust-free graph with positive degrees has, for every subset of volume 0<v<=m (m the total number of edges), the integer inequality 9a<=2v+f(m-v)-1. Indeed a is the smaller internal count, d=m-v and g=9a-2v. For a=0 this inequality is automatic, since v>=1. Consequently in the complement H, a subset S of size s has at least binom(s,2)-floor((2v+f(m-v)-1)/9) induced edges. This is the robust version of A8's degree-class cut gate, not the stricter high-conductance gate.

For each n=11,12,13,14,15, exhaust sorted missing-degree sequences in [0,n-5] with even sum satisfying every Erdos-Gallai inequality. There is no additional heuristic profile rejection. In each refinement state individual roots have exact adjacencies to earlier roots. Each residual cell i has fixed original missing degree, remaining missing degree a_i, size c_i and identical adjacency mask to the roots. Individualize a vertex of a cell and enumerate all possible counts of its neighbors in the remaining cells; split each cell into its neighbors and nonneighbors, subtract residual degrees and retain graphical residual lists. Every realization has a representative in a child because permutations of unindividualized labels within each cell preserve all currently assigned information. At fully individualized states test every complementary pair of cuts exactly.

For any cell selection counts t_i and selected roots, every sampled subset has the same volume. Subtract the deterministic root edges from the preceding lower bound; maximize the required residual count b across all eligible root subsets. If x_ij are residual missing-edge counts, then sum p_ij x_ij>=b, with p_ij=t_i*t_j/(c_i*c_j) for distinct cells and p_ii=t_i*(t_i-1)/(c_i*(c_i-1)) for a cell of size >=2. Necessary constraints are 0<=x_ij<=cap_ij, with cap the simple graph and both incident degree capacities, and sum over j of x_ij (diagonal counted twice)=c_i*a_i. The fast checker uses the selected residual degree bound, the square inequality 2 E[e_H]<=sum_i a_i*t_i^2/c_i, total cell capacities, and per-vertex weighted neighbor capacity (choose its a_i largest available weights, sum over vertices and divide by two). All comparisons use common integer denominators.

The general exact dual test uses nonnegative integer lambda rows and arbitrary integer y_i, common denominator de, W_ij=sum lambda*(de*p_ij), lower=de*sum lambda*b, upper=de*sum y_i*c_i*a_i+sum max(0,W_ij-de*(y_i+y_j))*cap_ij. If lower>upper, no completion exists. This follows by adding the row inequalities, then substituting the degree equalities and maximizing each remaining coefficient over its capacity interval. SciPy/HiGHS proposes coefficients only; every rejection is checked with exact integers. Numerical infeasibility or an uncertified proposal does not prune. For n=14,15, shape-cache reuse stores already proposed dual coefficient templates, but recomputes both sides using the actual current profile; no cached verdict is reused. Common denominators include all relevant cell-pair denominators (including zero-degree pairs in the template), with exact divisibility checks. The code used for this census and its logs are in the pinned bundle below.

| Core order | Sorted graphical profiles | Refinement nodes | Nonrobust representatives | Distinct types | Fresh exact dual rejects | Cached exact dual rejects |
|---:|---:|---:|---:|---:|---:|---:|
|11|5426|7265|57|55|4926|0|
|12|21794|22827|8|8|17032|0|
|13|86928|87949|37|35|68724|0|
|14|345027|345118|1|1|73458|231404|
|15|1364645|1364891|12|12|279641|907028|

All shards complete, no numerical-only rejection, no remaining seed-search frontier. The sole n=14 robust-free core is K5 joined to I9; its conductance is exactly 5/9.

## 2. Arbitrary attachments and exact closure

A nonrobust intermediate graph cannot have two edge-containing components: their separating cut has c=0, a,b>0 and g>=5. Thus at every reverse-peeling step retain its unique edge-containing component and ignore isolated vertices until they first acquire edges. A new vertex either changes no edges or joins k=1,2,3 existing vertices and s previously isolated vertices, with 0<=s<=3-k. In the latter case the s vertices become leaves; k=0,s>0 would create another edge component and hence a robust cut. For each k enumerate counts in the exact twin classes (all pair transpositions preserve adjacency) and each s. This exhausts every nonrobust extension up to isomorphism. Test robustness first; robust extensions are safely discarded by the degree-three lifting lemma. The isomorphism key uses equitable refinement followed by exhaustive individualization of a chosen invariant cell, skipping only exact twin transpositions, and a lexicographic full adjacency encoding; equality of keys implies an actual isomorphism. For exact cut values, enumerate all selected counts in each twin class, since within-cell adjacency is uniform and between-cell adjacency is complete or empty.

Starting from the 103 retained representatives (99 distinct types) of orders 11--14, the complete closure has 146 finite states, no ray states, maximum order 15, and empty queue. Of 6419 allowed attachment profiles, 6364 are robust and 55 give a retained isomorphic state. In particular there is no cutoff of the actual final graph order hidden in the enumeration; any longer nonrobust sequence would have to remain in this finite closed state set. Of these states 117 have h>5/9. Their exact distinct ratios are

3/5, 4/7, 7/12, 9/16, 13/23, 14/25, 15/26, 19/34, 21/37, 23/41, 27/47, 29/49, 29/51, 41/71, 41/73.

All lie in P except 29/49 and 41/71, attained by K11 and K13 with one edge deleted, respectively. Separately the 12 distinct order-15 seeds yield a closed family of 14 finite states, zero rays, maximum order 16, 393 transitions (391 robust cuts and 2 explicit retained isomorphisms), all 14 high. Their exact ratios are 4/7, 9/16, 14/25, 53/95 and 55/97, all in P. Together with [order at most ten](coreclosure-ten-agent111.md) and A7's [empty-core theorem](three-degenerate-spectrum-agent7.md), this proves the assertion. All six sporadic values have explicit witnesses of core order <=14 (K5, K5 minus one edge, and K7, K9, K11, K13 each minus one edge); all P are attained in the empty-core class. No original-problem count change.

## 3. Reproduction and proof scope

The replay archive is split into three plain ASCII base64 blobs:

```sh
cat coreclosure14-agent111.tar.gz.b64.00 coreclosure14-agent111.tar.gz.b64.01 coreclosure14-agent111.tar.gz.b64.02 | base64 -d > checkpoint14.tar.gz
sha256sum checkpoint14.tar.gz
tar -xzf checkpoint14.tar.gz
cd checkpoint14
cat REPLAY.md
```

Archive SHA256: eca787bb9bc1fd6a7b99b15521dbbf3fd9a5083bacb9243cdf61c7f4e9c5e9d6. Parts are in the [sims directory](../sims/) with Git blobs 5d9d346772fe81dc04f8e67e3654cfded26c68be, 1495d9da807c1bf725054378ddaa8cbc72e2e8f0, 92ab55e775848cccd63e6589ea3abd428c47e067, respectively. They include the exact seed and closure C++/Python code, literal seed output lists, full FINAL shard summaries, a separate explicit closure certificate generator and Lean source. The Lean checker checks graph adjacency masks, twin partition, every attachment profile, concrete robust-cut witness or explicit adjacency-preserving permutation, and exact cut-profile score. The four generic integer/lifting declarations have passed Lean 4.36.0-rc2 with standard axioms only (one axiom-free). The 103 seed membership certificates have passed six kernel-only batches. All 146 state certificates have passed kernel checking. State 145 exceeded the 4GB process limit as a monolithic kernel reduction; splitting its transition and cut-profile evaluations into smaller kernel lemmas and composing them succeeded. The order-15 extension additionally passed all 12 seed-membership and 14 closure-state checks, each with explicit cut or isomorphism witnesses and exact score. No sorry or custom axioms were used. Thus the new orders 11--15 have 160 kernel-checked closure states and 115 kernel-checked seed memberships. The initial exhaustive seed enumeration and graph/canonicalization correspondence remain executable/analytic rather than a fully formalized graph theorem. Independent review and scoped novelty checks pending. The new [balanced-heavy-sign order bound](core-order-interval-agent111.md) reduces the residual ordinary core order to <=59 conditional on A76's 230-edge theorem. Orders >=16 remain open.


## Order-15 extension replay

The two additional archive parts `coreclosure15-order59-agent111.tar.gz.b64.00` and `.01` in the [sims directory](../sims/) have Git blob SHA `f4c7032eb9b1890ab9bd15c83e5f628634f0b0fb` and `52be2b44820d94465f2a567d701c2ae1131853e3`. Concatenate and base64-decode; archive SHA256 `783478509e87bdc81d4633eacc0f2baf56e1ccaf1bcbfba176d085e83a82ff4a`. Contains literal order-15 seed output, all four FINAL shard summaries, exact closure result, split_last111.py and Lean outcome logs. Follow the new REPLAY.md together with the original archive. The order-15 run reused the exact original refinement with only the order and shard endpoints changed.
