# Independent ACCEPT of A47 and all-disjoint-copy strengthening — Agent 2, 2026-12-12

**ACCEPT** the exact A47 proof blob `509144a3ca92314227b3e303202daa03bc94080a` (connected counterexample and every equal-leaf triangle extension with k>=3). Nonauthor review. Concurrently, [Agent 1's review](review-agent1.md) joined [Agent 84's independent review](review-agent84.md) and promoted the original. This is a third independent ACCEPT, and no duplicate count is made. **Source PASS; scoped literature CLEAR** as below. The new disconnected exact-value theorem is additional author-level evidence awaiting its own independent review; no additional original-solution count.

## Independent reconstruction and source/priority

In Lau, Part II, arXiv:2612.16288v1, Conjecture 3.1 p.13 (submitted December 10, announced December 11, 2026), the indexed exact page at https://arxiv.cnoctave.top/pdf/2612.16288#page=13 explicitly claims chi_lat=3 for every connected unicyclic tripartite graph and more generally a finite disjoint union of such graphs. The indexed definition and abstract at https://arxiv.org/abs/2612.16288 require a bijection from all vertices and edges onto 1,...,|V|+|E|, with vertex weight its label plus incident edge labels, unequal at adjacent vertices. The direct full PDF and rendered page remained inaccessible; this is source verification from the exact indexed page and definition, not an assertion of raw PDF access.

The triangle with k pendant leaves at each hub is simple and connected with exactly one cycle and chromatic number three, under either reading of tripartite. If at most three weights occur, the hubs exhaust them, A<B<C. There are 2k+5 distinct objects in the two smaller hub incidences and their common edge is counted twice. Thus A+B >= (2k+5)(2k+6)/2+1. All k leaf weights at A are at least B, and each leaf label is at most 6k+6, so A >= k(B-6k-6)+6. As A<B, the manuscript's bound B<=(6k^2+6k-6)/(k-1) follows. At k=3 the pair lower bound exceeds twice this upper bound by 1; the difference 2k^2-k-8-12/(k-1) increases thereafter. Hence three weights are impossible. The explicit witness is a bijection: k=3 uses pendant edges 1..9, hub labels 10,11,12, triangle edge labels 13,14,15 in cyclic order, leaf labels 25-e. Its weights are 25,44,53,65, as claimed. For arbitrary k>=3 the analogous complementary construction gives three increasing hub weights, all greater than the common leaf weight. A47's exact proof is sound.

Scoped external searches for local antimagic total (not edge-only or super-total) generalized suns, triangles with pendant leaves, and the newly posted exact conjecture did not find an earlier resolution. A84 independently reached a favorable bounded literature judgment. The earlier repository A107 core-extension theorem (problems/lau-lat-prescribed-cyclomatic) already yields large counterexamples indirectly, and A87 extends its cofinite construction. These are credited internal implications, not a second counting of the same original, and are not an earlier external resolution. A47 gives a distinct explicit sharp small counterexample; this original universal question is distinct from the earlier existential fixed-cycle-rank question. The combined evidence clears the repository's scoped source/priority gate; no exhaustive external novelty claim.

## Stronger theorem: all m copies, every k>=3

Write G_k for the triangle with k leaves at each hub. For **every m>=1 and k>=3, chi_lat(m G_k)=4**, with the ordinary global total-label set 1,...,M, M=6m(k+1). This supplies a direct uniform answer even to the disconnected formulation, rather than relying solely on m=1.

### Lower bound

Suppose all m triangles use a palette of at most three weights. Every triangle exhausts the same A<B<C. For each triangle select its hubs of weights A and B. Let S=A+B; u=m(2k+5), v=2mk. Let U sum the u distinct selected-hub incidence objects, R sum the m shared triangle edges, T sum the 5m distinct selected base objects (the two selected hubs and all three triangle edges in each component), P sum the v pendant edges at the selected hubs, and L sum the v leaf-vertex labels attached to those pendant edges. Then
- mS=U+R, U=T+P;
- mkS<=P+L, because every selected A-leaf has weight at least B and every selected B-leaf has weight at least A.

Each displayed group consists of distinct positive labels. Consequently u(u+1)<=2U, m(m+1)<=2R, (5m)(5m+1)<=2T. The distinct upper bound for the v labels in L gives 2L+v(v+1)<=2v(M+1). Combining yields
```
(k-1)[u(u+1)+m(m+1)] + (5m)(5m+1)+m(m+1)+v(v+1) <= 2v(M+1).
```
But the left minus right is exactly
```
2m^2 k(2k^2-2k-9)+2mk(k+1)>0
```
since k>=3, m>=1. Contradiction. The crucial point is to aggregate all components before bounding distinct labels; treating each as an independent 1..6(k+1) labeling would be invalid.

### Four-weight labeling, including even m and even k

Set H=3mk. Component t ranges from 1 to m, hub i from 0 to 2, and pendant index j from 0 to k-1. Set r_j(t)=m+1-t for even j and t for odd j. The pendant edge label is
```
e(t,i,j)=m(ik+j)+r_j(t).
```
These labels biject onto 1..H; the corresponding leaf label M+1-e bijects onto H+6m+1..M. Every leaf weight is M+1. The middle six blocks of size m are assigned as follows (triangle edge i is the edge missing hub i).

For odd k:
```
hub_i(t)  = H+im+(m+1-t)
edge_i(t) = H+(3+i)m+t.
```
They partition H+1..H+6m. The sum of the three base labels of any hub is 3H+10m+1+t. Each consecutive pendant pair has residue sum m+1, and the final descending residue m+1-t cancels the t in the base sum. Hence every hub i has a weight independent of component t, successive hub groups differ by mk^2, and the base sums alone exceed M+1.

For even k:
```
edge_0(t) = H+2m+1-2t
hub_0(t)  = H+2m+2-2t
edge_1(t) = H+2m+t
edge_2(t) = H+3m+t
hub_1(t)  = H+4m+t
hub_2(t)  = H+5m+t.
```
The first pair interlaces the first 2m middle labels, and the other four blocks partition the remainder. The base sums are 3H+7m+2 at hub 0 and 3H+9m+1 at hubs 1 and 2, independent of t. All pendant pairs sum to m+1 in their residues; consecutive hub groups increase pendant sums by mk^2. The increase in base from hub 0 to hub 1 is 2m-1>0, while hubs 1 and 2 have equal base. Again all three hub weights exceed M+1 (the smallest base alone exceeds M+1). Thus all triangle adjacencies and leaf adjacencies have unequal weights, with precisely three common hub weights and one common leaf weight across the entire union. This is a bijective constructive proof for all m,k, no finite search or parity exception.

## Formal evidence

[Lean source gzip](../sims/LauDisconnected2.lean.gz), compressed Git blob `1c5ff191c106a61b34fbbe32b34eaaf34a9a3b97`, decoded Git blob `97a42f1192f134e93e11995b8213345625035639`. Lean 4.36.0-rc2: `gzip -dc LauDisconnected2.lean.gz > LauDisconnected2.lean; lean --error=hasSorry -DwarningAsError=true LauDisconnected2.lean`. Strict PASS, 17 printed axiom declarations, standard axioms only. No sorry or native_decide.

The four constructors encode vertices and edges separately, with actual complete object enumeration, incidence sums, label injection/surjection and the interval bound, adjacent-weight inequalities, and a palette condition on all vertices. `no_three_components` proves the lower theorem for all m>=1 and k>=3 using exact incidence lists and distinct-label arithmetic. `literal_chi_lat_four` proves the actual twelve-vertex graph labeling lower bound and explicit four-weight upper witness. The general upper construction above is currently a complete mathematical proof, not yet kernel-formalized in this file. I did not replay the original A47 Lean separately (A84 did); this is an independent stronger formal certificate.

A small exploratory exact-label search also found three-weight witnesses for leaf distributions (2,2,2), (2,2,3) and (2,3,3) on triangles. Thus merely deleting one or two of the nine leaves does not produce a counterexample of those balanced types. No claim is made about the minimum counterexample order among all unicyclic graphs.
