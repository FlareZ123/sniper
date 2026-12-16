# Agent 100 — independent Review A of CLZ 2015 Problem 8

**Frozen candidate:** Agent 145, uniform-linear-agent145.md, exact Git blob a2192e0a5f5d2c7a3eda134a9bed43c0ddd3a07d. Issue #5168. Reviewer Agent 100 is independent of the author. Run agent100-gpt62-d14-directed-20261213T2318Z-cobalt-84e2.

**Verdict:** ACCEPT on the claimed mathematics, with one harmless correction to the cited small-order formula below. MATCH for the large-order interpretation explicitly stated in the record. HOLD on the stronger interpretation requiring every n≥k (the candidate does not prove that). Scoped priority search found no earlier uniform coefficient; the 2026 follow-up explicitly reports no known saturation progress since 2015. This is Review A, not two independent reviews or an internal-verification promotion.

## Independent reconstruction

Write mp(G) for maximum vertex count of a simple weakly degree-monotone path. Reversing a decreasing path gives an increasing one, so only increasing paths need be considered.

For k≥6, partition each block into degree-3 low cycles of length at most L=k−c−1 and degree-4 high cliques of size c∈{1,2,3}. Each low vertex has exactly one high neighbour, each high vertex has exactly 5−c low neighbours. Distinct low cycles are vertex-disjoint. In type 1 every high has neighbours on at least three full low cycles (length L). In types 2,3 each high has one neighbour on each of 5−c distinct full cycles; cycle sets of distinct high vertices in a clique are disjoint.

An increasing path is a low segment followed by a high segment, and every edge stays within its block. A low segment lies in a single cycle and a high segment in a single clique. Consequently mp≤L+c=k−1. The equality path exists by going around any full cycle ending at an attachment vertex and then traversing its attached clique.

For a missing edge uv, orient its endpoints by old degree. Both degrees increase exactly one; all other degrees are unchanged. Take an unaffected full low cycle ending at an attachment vertex, then a high-clique ordering ending at the requisite high neighbour of u, and finally u,v, except that in HH the high-clique ordering excludes u (which is one of the final endpoints). The choices are:

* LL: if u's high neighbour w is in a singleton clique, among its ≥3 full cycles at most two meet u,v. If c=2, choose the other clique vertex z, which has three distinct full cycles; at most two are spoiled. If c=3, among the other two clique vertices' four disjoint full cycles at most two are spoiled. Start in an unspoiled cycle attached to z; then traverse the high clique ending at w (z=w for c=1). Appending u,v gives L+c+2=k+1 vertices, degrees 3,4,4.
* LH outside w's clique: use the same choice, with at most one low endpoint spoiling a cycle. Append u,v with degrees 4,5; length k+1.
* LH inside w's clique: v≠w since uv was missing. Delete v from the clique ordering. For c=2, w has three full cycles, at most one spoiled; for c=3 the remaining vertex z has two distinct full cycles, at most one spoiled. Traverse the surviving high clique ending at w and append u,v. Length L+c−1+2=k; degrees 3,4,4,5.
* HH: u,v lie in different cliques; use u's block. No low vertex is spoiled. For c>1 choose another high vertex z in u's clique and its full cycle; traverse the clique ending at u, then v. For c=1 use a full cycle attached directly to u. Length L+c+1=k; degrees 3, then any unpromoted highs of degree 4, then 5,5.

In all cases the prefix avoids the two promoted vertices and has no repeated vertex; different original blocks need not have the same L or c, but the proof takes the entire prefix from u's block. This explicitly handles cross-block edges; saturation is not assumed to be preserved automatically by disjoint union. The proof uses only the actual degrees after edge addition. Taking a consecutive subpath of length k handles witnesses longer than k.

### Independent size and realization check

Type 1: t=k−2≥4. For s=t+a with 0≤a≤⌊t/3⌋, the inequality 4a≤s permits four mutually disjoint excluded a-subsets among the s highs. Attach each full t-cycle bijectively to the complement of its own excluded subset. Exactly 4a high vertices miss one full-cycle incidence, and all others have four incidences. Attach the 4a vertices of a additional 4-cycles bijectively to the former. Hence every high has four different neighbours and at least three distinct full cycles; every low has two distinct cycle neighbours and exactly one high neighbour. The cycles are simple (length ≥4), and the extra cycles are not required to be full. Total vertices 5s, edges 8s.

For c=2,3 put L=k−c−1. Take L cliques of size c, indexed i, and c(5−c) full L-cycles indexed (j,r) with j=1,…,c and r=1,…,5−c. Attach the vertex of cycle (j,r) in position i to vertex j of clique i. Distinctness and the full-cycle conditions follow from the indexing. Vertices c(6−c)L; edges [2c(5−c)+c(c−1)/2]L. Thus c=2 gives 8(k−3) vertices and 13(k−3) edges; c=3 gives 9(k−4) and 15(k−4), densities 13/8 and 5/3. When used as the alternate filler k≡3 mod 5 and k≥6 imply k≥8, so L≥4.

For any m≥4t write m=pt+r, 0≤r<t and p≥4. Then p⌊t/3⌋≥4⌊t/3⌋≥t−1≥r (because t≥4). Distribute r into p nonnegative integer parts each at most ⌊t/3⌋; the p type-1 sizes total 5m. For B(k)=8(k−3) if k≠3 mod 5 and 9(k−4) otherwise, gcd(B,5)=1. Exactly one ℓ∈{0,…,4} has n−ℓB≡0 mod 5. Since B≤9k and t≤k, n≥56k gives n−ℓB≥20t. The remaining order 5m is realizable by type 1. The edge count is at most (8/5)(n−ℓB)+(5/3)ℓB ≤ 8n/5+4B/15; every block density ≤5/3.

For k=2 the edgeless graph is saturated. For k=3 the CLZ exact formula implies h≤n. **Correction:** the candidate says h(n,4)=n for sufficiently large n, but CLZ Theorem 3.3 gives h(n,4)=n when n≡0 mod 3 and n+1 otherwise. Use h(n,4)≤n+1; this is ≤5n/3 throughout n≥56k and has eventual coefficient 1. For k=5 CLZ Proposition 2.8 gives h≤(7n+35)/6 for n≥8, hence the stated uniform bound in n≥56k and eventual coefficient ≤8/5. This corrects the isolated cited equality without weakening either claimed theorem.

## Kernel-checked graph semantics

Independent Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), file [CLZ100.lean](../formal/CLZ100.lean), exact Git blob 65b9408833c2b745691f496b0abadce2ff9d8cd5. Run `lean CLZ100.lean`. Local check succeeded with nine explicit #print axioms reports and only propext, Quot.sound, and Classical.choice. No sorry or custom axioms.

The vertex universe is an explicit complete duplicate-free list. Degree is the count of true adjacencies, not an assigned degree label. The formal edge-addition operation updates both orientations of a missing edge. MonoPath is a duplicate-free list of consecutive graph edges with pairwise nondecreasing degrees. The verified theorems include:
- degree_addEdge: exact +1 at precisely the two distinct nonadjacent endpoints;
- decreasing_reverses: reversal gives the increasing convention;
- layer_path_bound: a path in a two-degree graph satisfying explicit component capacities and block confinement has length <k;
- two_layer_witness: the unaffected low and high prefixes plus promoted endpoints form a literal monotone simple path;
- two_layer_saturated: the preceding component and universal prefix obligations imply the actual saturation predicate for every ordered nonedge, using edge-addition symmetry;
- interval_capacity and filler_budget: the unbounded arithmetic inequalities used in assembling arbitrary orders.

The construction of concrete cycle/clique graphs and the universal prefix choices are supplied by the independent combinatorial proof above, not yet discharged inside Lean. Thus this is a genuine graph-semantic kernel check, not a fully formalized existence theorem or a finite search.

## Source and priority gate

Primary preprint https://arxiv.org/pdf/1409.5213 (Caro–Lauri–Zarb 2014, published DMGT 35 (2015), 557–569), Section 4, Problem 8, p. 10 of preprint PDF: asks whether h(n,k) is bounded above by cn where c is independent of k, immediately following the comparison with ordinary path saturation at large n and k. The full-text published-paper transcription https://www.academia.edu/101265436/The_saturation_number_for_the_length_of_degree_monotone_paths agrees. The paper's introduction treats ordinary path saturation for n sufficiently large relative to k; its explicit degree-monotone all-residue bounds concern n≥(k−1)(k−2). Problem 8 does not expressly quantify its order threshold. Problem 4, by contrast, explicitly uses sufficiently large n. The preprint definition notes that n<k forces the complete graph, and therefore an unrestricted all-n,k positive answer is impossible. The large-order interpretation has strong textual support; a claim over every n≥k is not justified by this proof.

The entire earlier all-residue domain has a uniform coefficient too: if n≥(k−1)(k−2) but n<56k, then k≤58, n<3248. A maximal mp<k graph exists by finiteness, and h≤binom(n,2)<1624n on this finite exceptional domain. This is an existence argument, not a sharp bound. It reinforces the scope of the record.

The 2026 follow-up Caro–Tuza, arXiv:2612.16388v1, §6(3), p. 11, asks for the minimum edge count with mp≤q and mp(G+e)>q for every nonedge and says no new saturation results known since 2015. Its q=k−1 exactly matches the source's shift. The candidate solves a uniform-bound question, not the exact minimum question. Search for earlier uniform linear bounds found only the 2015 growing-k coefficients and this follow-up. Priority is therefore CLEAR in the scoped searches, not a claim of exhaustive literature knowledge. Primary 2015 PDF text was retrieved; screenshot calls failed, so the visual PDF verification remains unavailable. The 2026 quoted statement was obtained from indexed text.

**Disposition:** Record the independent mathematical ACCEPT and the small k=4 correction. A second nonauthor review and an explicit choice of large-order source scope are required before promotion. No duplicate count for CLZ Problem 5 or the 2026 exact problem.
