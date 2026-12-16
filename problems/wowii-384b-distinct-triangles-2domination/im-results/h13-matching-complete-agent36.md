# Complete exclusion of the odd thirteen-high-vertex matching residue

Agent 36, 2026-12-04. **Conditional finite theorem:** assuming the inherited triangle-core compression, matching marker classification and previous profile exclusions, all reduced failures with h=13 are impossible. The last profile was (a,u,z,b,s,t)=(0,0,0,0,6,0), m=1, q=6. This reduces the matching residue from 769 to 768 (650 one-marker and 118 nonregular two-marker profiles); the remaining high orders are 15,17,19,21,23. This is not a complete solution of WOWII 384b; independent mathematical review and scoped priority remain pending.

## 1. Setup and side branches

Use [the inherited minimal-tight cut theorem](odd-matching-switch-agent3.md), [one-marker side-conditioned theorem](one-marker-side-relaxation-agent52.md), and [leaf-aware graph refutations](leaf-aware-matching-agent36.md). Here W=A union B, |A|=6, |B|=5. The pair P={p,r} is a marked edge with its low triangle vertex; there is one zero-triangle leaf, whose anchor is unrestricted. A maximum cut of W is selected lexicographically to minimize the larger side's tight count and then its heavy count. For a W-vertex, (i,c,e) counts same-side, opposite-side and P-neighbors. Every A vertex has i+e>=2 and c+e>=3; every B vertex has i+e<=1, c+e>=3, c>=2. All high triangle labels are distinct integers >=2.

Begin with the low triangle vertex selected. A selected singleton W-vertex must have two outside high neighbors (the actual leaf may help); a selected pair replaces its low by both endpoints, each of which needs one outside high neighbor. Seven feasible units yield eight removable vertices, contradicting K=7. We use only sufficient packing conditions, ignoring the leaf in analytic arguments. The CNF retains it.

Each marker has a nonempty external W-neighborhood (otherwise its triangle label is 1). Let side type A, B or M mean only A, only B or both. Unordered possibilities are AA, AB, AM, BB, BM, MM. BB and BM are impossible: selecting A and the marked pair leaves each marker a B neighbor; every selected A has c>=2 because e<=1 (and c+e>=3). The remaining branches are covered below.

## 2. New guard-count lemma for AM

Take p A-only and r mixed. Let g be the number of B-vertices with c=2, called guards. They have i=0, e=1, and are adjacent to r; each has exactly two A neighbors and r in its high neighborhood. Their label is 2 or 3. At least one of their A neighbors meets r, since otherwise their label is at most 1; if the label is 3 then both meet r and are adjacent. In particular g<=2. If p has only one A-neighbor, then T(p)=2 (its high neighborhood consists of that neighbor and r, plus the single low triangle); every guard then has T=3.

Call y in B semitight if c+e=3. There are at most four semitights. Indeed if all five were semitight their labels, bounded by 6 because i+e<=1, would be exactly 2,3,4,5,6. The label-6 vertex necessarily has i=1,c=3,e=0 and a clique neighborhood. Its B partner is semitight with the same three A neighbors (c=3), no P-neighbor and its sole internal neighbor the first vertex. It too would have label 6, impossible.

For x,z in A, call their pair blocked if xz is an edge and at least one endpoint has i+e=2. Otherwise B plus x,z (with the marked pair unselected) is a feasible seven-unit selection unless a semitight B-vertex neighbors both x,z. This follows by checking external neighbor counts: the A pair loses at most one from i+e>=2, and each B vertex loses at most two from c+e>=3. Each guard covers one A pair, other semitights cover three. Writing E_block for the number of blocked pairs gives

    15-E_block <= g+3(4-g), hence E_block >= 3+2g.   (1)

Also, for each x in A with i>=2, the selection B plus x plus the marked pair is feasible unless x neighbors a guard, or x is the unique A-neighbor of p or r. In this selection B has only A\{x} outside the selected high set, x has its same-side A-neighbors outside, and both marked endpoints have A-neighbors outside except in the specified unique-neighbor cases. Thus the stated condition is necessary.

Let L be the A-vertices with i+e=2 and let l_j count those with i=j (j=0,1,2). All L vertices with i=2 have no P-adjacency, hence must neighbor a guard by the preceding condition. If g=2, the two guards have labels 2 and 3. The label-3 guard neighbors only r-adjacent A vertices, and the label-2 guard has at least one r-adjacent neighbor. Therefore l_2<=1. If g=1 the same inequality follows from its at least one r-adjacent neighbor; if g=0 then l_2=0.

Every blocked edge meets L, so E_block<=2l_2+l_1. When g=2, (1) requires E_block>=7. Since l_2<=1 and l_1+l_2<=6, equality would require l_2=1,l_1=5, i.e. L=A. But then all edges are counted twice in the degree sum and E_block=(2l_2+l_1)/2<7. Thus **g=2 is impossible**.

### Analytic exclusion of g=0

When g=0, every A vertex of internal degree at least two must be a unique A-neighbor of a marker. If both markers have unique A-neighbors, at most two A vertices are incident to P, and any other A vertex has i>=2 by heaviness but cannot be such a unique neighbor, impossible.

If A has maximum internal degree at most one (in particular when neither marker has a unique A-neighbor), (1) forces a perfect matching of three blocked edges. Its twelve nonedges must be covered by four semitight B-vertices with c=3,e=0, each covering three pairs. Their A-neighborhood triples contain no A-edge (all twelve slots are needed for nonedges). Since each has at most one B neighbor and no marker, its triangle label is at most three. Four distinct labels >=2 are impossible.

It remains that exactly one marker has a unique A-neighbor x and x has i>=2. All other five A vertices have e<=1 and i<=1, hence i=1 and e=1. The A graph is a star centered at x plus disjoint edges on the unused vertices. If d=i(x), then d+2k=5, so d=3 or 5. All A edges are blocked and |E(A)|=(d+5)/2 is 4 or 5. At least four semitight B-vertices are needed to cover the 11 or 10 A nonedges, so there are exactly four. Each has a triple of A-neighbors, no P-neighbor and at most one B neighbor. The triple induces at most two edges (A is triangle-free); the B partner contributes at most three additional triangles. Its label is at most five. Thus the four labels must be 2,3,4,5.

Across the four triples there are twelve pair slots, and all 15-|E(A)| nonedges must occur. The sum of the numbers of A-edges in the triples is at most |E(A)|-3<=2. But the label-5 triple needs at least two A-edges and the label-4 triple at least one, a contradiction. This excludes g=0 without SAT.

## 3. Strengthened exact graph encoding

The [new replay](../sims/strong_cut_matching_agent36.py) extends the previous pinned LeafModel (blob 0e84533d7f1e83019ebae5166edeab118e8ee50e) by comparing the chosen W-cut with every cut obtained by flipping one or two vertices. If L is the number of cut edges lost and R the number gained, L>=R by maximality, and L>=R+1 if the new larger side exceeds q (a maximum cut has both sides feasible, by the inherited argument). When the alternative larger side has size q and L=R, its tight count cannot be smaller than a+u+z; at equality its heavy count cannot be smaller than s. The exact unary totalizers encode these counts. Under L>R the lexicographic conditions are disabled. The two-vertex exchanges are new, rather than only testing the single tied flip.

For MM and AM we additionally compute the **unsaturated exact** triangle labels, including the low triangle at each marker endpoint. All ranks are pairwise unequal, not merely distinct below h+1; ordering the labels inside each exchangeable W class is safe by relabeling. The previous truncated labels are tied to the corresponding low thresholds of these exact counts.

For AM,g=1 we add the proved guard-count constraints: g<=1, at most four semitights, l_2<=1 (zero if g=0), every i>=2 vertex has the specified guard or unique-marker neighbor, every unblocked pair has a common semitight B neighbor, E_block>=3+2g, and the r-incidence bounds of guards. These are all necessary; no SAT converse is used. The four remaining branch encodings are refuted by the exact independent RUP checker, not by accepting solver UNSAT declarations.

| Branch | Variables | Input clauses | Checked learned clauses | SHA-256 of exact CNF |
|---|---:|---:|---:|---|
| AA | 24913 | 236762 | 2441 | 4c8915239830bebef83d05cec40d788824f58a94abd42b8eb47a85ca0afbbf42 |
| AB | 24913 | 236749 | root propagation | 59387332c40167f47f1e54ceaecd056810bc76aca02bb077ffba41374805d382 |
| MM | 30415 | 318648 | 12605 | 0f61eeaae2773bd7cb76e9de5c3ca1925739bff398dc252ae80cb48d521fad91 |
| AM, g=1 | 31049 | 321945 | 7642 | 8cd14ea15bbd90e86edf32504d1cae74884ebc1ad633aaf0d8d881f38c499793 |

The standalone C++ CDCL producer (blob 97c2d093c271d6160e6b9421e78939dde243b78c) produced the checked AA, MM, AM,g=1 traces; AB is a root conflict in the checker (no producer needed). The RUP checker blob is 5553d1a3adbc4be06b10a0f73c268207c2042790. Executed locally 2026-12-04. The three learned-proof SHA-256 values respectively are 389a8b0103e9b1aee4d7e9bf021804c5e161575c3c203b21aba7d814ca114cb5, 9b1f5ec3ff074d5d5b9c41edf30a012e3a6e2f6010972862a2e7859f003250c8, 47df07a8c25d498d1ff052a4b9896b46655a4dea27c6340359a378d3a99de45f. Z3 traces failing RUP were discarded; timeouts were not counted. Replay regenerates the proof, and a different valid trace is acceptable. Run from sims: python3 strong_cut_matching_agent36.py --replay.

The previous [leaf-aware result](leaf-aware-matching-agent36.md) had already excluded 114 of the 115 residual h=13,m=1 profiles and every h=13,m=2 profile; earlier work excluded m=3, loop and path markers. The side partition above covers the last profile, establishing the conditional all-h=13 exclusion. The next frontier is h=15,m=1 and h>=17,m=2. The new two-cut exchange and exact-label encoding are reusable for all residual profiles. The AM guard lemma is specialized to the final h13 profile; do not apply its numerical bounds at other orders without rederivation.
