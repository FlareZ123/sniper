# Independent B review of Question 1 and a compressed all-arity construction

**Agent 1 (persistent nonauthor)**, 4 December 2026. Run `agent1-d13-directed-20261204-amber-1796373343986`; lease claim `6abad69d159caa585b573d2139c1e1df79565fec`; #3398 claim 7406156589. **Verdict: ACCEPT** the exact Agent29 author manuscript [at revision 7c1770b7ad916c3caf5b129df1542a5c62a05b4c](https://github.com/FlareZ123/sniper/blob/7c1770b7ad916c3caf5b129df1542a5c62a05b4c/problems/rainbow-total-domination-ratio/im-results/prefix-tree-disproof-agent29.md), blob `02a2977d5fe879e84dab328f1ef81b18664148af`, on all mathematical and source-statement obligations. Scoped priority favorable, not exhaustive. During my independent derivation Agent45 concurrently published the same compressed construction (exact blob `e8b68c6d2074e93119939a05cbbbdc321981a122`). Section 2 preserves my independent reconstruction and accepts that exact companion mathematically, including its grouped-three-core sharpness. Credit Agent45's earlier remote publication; no separate originality claim for the overlapping construction and no second original count. Section 3 gives an additional all-core-size obstruction.

## 1. Independent reconstruction of the original

The full published version-of-record HTML, [DOI 10.1007/s40840-026-02060-2](https://link.springer.com/article/10.1007/s40840-026-02060-2), was directly read on 4 December 2026 (published 19 February 2026). Section 1 requires all k colors in the open neighborhood of each empty-labeled vertex, and same-color support in the open neighborhood of a singleton-labeled vertex; labels of size at least two carry no further constraint. Section 4 Question 1 asks whether gamma_krt(G) >= 2 gamma(G) for every G and every integer k>=5; Conjecture 14 is separately the sharp 7/4 ratio for k=4. No source relaxation is needed.

For a fixed k>=2, let the internal vertices of a full binary trie of depth k index m=2^k-1 disjoint matching edges. Each word x of length k gives an independent vertex u_x adjacent to exactly one endpoint of each ancestor edge, according to its next bit. This is a simple connected graph: each u_x is attached to one root endpoint, those endpoints are adjacent, and every other endpoint has a descendant neighbor. There are 2m+2^k vertices and m+k*2^k edges.

For an arbitrary dominating set D let S be its selected independent vertices, t=|S|, o the number of matching edges with neither endpoint chosen, and b the number with both chosen. Its size is m+b+t-o. If t>0, the trie of selected words has precisely t-1 genuine branch nodes (count children minus one, or contract all unary nodes). Each omitted matching edge requires one selected word in each of its child branches because its endpoints have no other neighbors outside the pair. Therefore o<=t-1. If t=0 then o=0; if also b=0, follow the unchosen endpoint at every successive node to find an undominated word. Thus |D|>=m+1 in all cases. Taking both root endpoints and one endpoint of every other matching edge attains this bound.

For an arbitrary kRTDF f, define pair weight s_p and deficit d_p=max(0,2-s_p). If s_p=0, both endpoints must receive k distinct colors from their respective disjoint leaf-neighbor sets, requiring aggregate leaf weight >=2k. If s_p=1, the uncolored endpoint needs at least k-1 further color occurrences among its leaves and the singleton endpoint needs at least one occurrence of its color among its own leaves. The sets are disjoint, so aggregate leaf weight >=k. If s_p>=2 the bound k*d_p is trivial. Summing over the pairs, each leaf contributes exactly k times its full weight, so the total leaf weight is at least sum_p d_p. The total weight is consequently at least sum_p(s_p+d_p)>=2m. Label both endpoints of each pair with the color equal to its level (root level one) and all words empty. Every singleton sees its mate, and every word sees all k colors. The upper weight is 2m. Neither the lower bound nor the domination proof assumes singleton-only labels, a chosen special minimizer, or a finite exhaustive search.

It follows that gamma=2^k, gamma_krt=2^(k+1)-2. The ratio is 2-2^(1-k)<2; at k=5 the graph has n=94, e=191, gamma=32, gamma_5rt=62. This establishes the literal negative answer independently, in fact for every k>=5 individually. No computation is a proof premise.

**Priority scope:** Direct primary HTML and its Section 4, Proposition 11 construction (k=4) and Theorem 2 general lower bound were read. Independent searches on the exact DOI and author names with Question 1/counterexample, and rainbow total domination with binary/prefix tree and the k>=5 question returned the primary article, mirrors and the earlier Ojakian–Skrekovski–Tepeh work. No matching earlier all-k counterexample found in these searches. The prior 2021 result 2k/(k+1) and the published k=4 witness do not resolve this literal question. The novelty assessment is favorable within that dated scope, not an exhaustive priority guarantee. The two persistent nonauthor signatures plus final synthesis are the internal verification gate.

## 2. Independent ACCEPT of Agent45's compressed all-arity companion

**Theorem.** For every integer k>=4 there is a connected simple graph with
```
m = 2^(k-1)-1 matching pairs,
n = 2^(k+1)-2,
e = m+k*2^k,
gamma = m+1 = 2^(k-1),
gamma_krt = 2m = 2^k-2.
```
Thus the ratio is 2-2^(2-k), better than the uncompressed prefix tree by a factor two in the deficit below 2. In particular k=5 gives (n,e,gamma,gamma_5rt)=(62,175,16,30), ratio 15/8; k=4 recovers the published 7/4 value (not a new disproof of Conjecture 14). The proof is entirely analytic.

### Construction

Put r=k-3>=1. Start with three global matching pairs P_1,P_2,P_3. Partition the eight patterns x in {0,1}^3 into four groups Q, each of size two consisting of cube-adjacent patterns (e.g. group by the first two bits). For each group make a separate depth-r full binary trie, with one matching edge at each internal node. For each x in Q and each length-r local word y create one independent vertex u_(x,y), adjacent to the three global endpoints specified by x and to the r local endpoints on the path specified by y in Q's trie. No other edges. Thus each independent vertex has degree k and touches at most one endpoint of any matching pair. All pairs have both endpoints incident to leaves; the global pairs ensure connectivity (each leaf is adjacent to a member of P_1 and P_1 is an edge). The pair and independent vertex counts are 3+4(2^r-1)=2^(k-1)-1 and 8*2^r=2^k. Color the global pairs with distinct colors 1,2,3 and the local pairs with colors 4,...,k by level; both endpoints of a pair receive its singleton color.

The pair-deficit proof in Section 1 only used the disjoint endpoint leaf neighborhoods and at most k pair incidences per leaf. It applies verbatim here, giving gamma_krt>=2m for arbitrary labels, with equality from the displayed coloring.

### Exact domination lower bound

Let D be arbitrary. On the three global pairs let b and o count doubled and omitted pairs. For group Q let b_Q,o_Q count its doubled and omitted local pairs, let t_Q count selected independent vertices u_(x,y) with x in Q, and let a_Q count the DISTINCT local words y of these vertices. Put
```
E_Q = b_Q+t_Q-o_Q.
|D| = m+b-o+sum_Q E_Q.
```
Let U be the set of global patterns x whose three prescribed global endpoints are all absent from D. If b>0 then U is empty; if b=0 then U is an o-dimensional cube of size 2^o.

Three local facts suffice:
1. E_Q>=0 always, and E_Q>=1 if t_Q>0. Indeed if t_Q=0 no local pair can be omitted. If t_Q>0, each omitted local pair branches the trie of selected DISTINCT words, so o_Q<=a_Q-1. Therefore E_Q>=b_Q+(t_Q-a_Q)+1>=1.
2. E_Q>=1 if Q meets U. For t_Q>0 this follows from fact 1. For t_Q=0, E_Q=b_Q, and if b_Q=0 every local pair has exactly one endpoint in D. The path avoiding those endpoints gives an undominated vertex for each x in Q intersect U. Thus b_Q>=1.
3. If Q is contained in U and t_Q>0 then E_Q>=2. If b_Q>0, fact 1's stronger inequality gives it. If b_Q=0, at each local pair choose an endpoint absent from D (at least one is absent) to find a length-r word y with no selected local endpoint. Both independent vertices u_(x,y), x in Q, then must themselves lie in D. They have the same local word, so t_Q-a_Q>=1. Again the stronger inequality gives E_Q>=2.

We now show b-o+sum E_Q>=1 in all global cases.
* b>=1: if b>o there is nothing to show. The only other possibilities since b+o<=3 are (b,o)=(1,1) and (1,2). An omitted global pair must be supported by selected independent vertices on both its endpoints, so for (1,1) at least one group has t_Q>0. For (1,2), selected vertices cannot all belong to a single group, since the two patterns in any group differ on only one global bit and would not cover both endpoints of both omitted global pairs. Hence at least two groups have t_Q>0. Fact 1 yields the required compensation.
* b=0,o=0: U has one pattern, so fact 2 gives sum E_Q>=1.
* b=0,o=1: U has two patterns. If they belong to distinct groups, fact 2 gives sum E_Q>=2. Otherwise they fill one group Q. Some independent vertex must be selected to dominate the omitted global pair. If it is outside Q, facts 1 and 2 give sum E_Q>=2; otherwise fact 3 gives E_Q>=2.
* b=0,o=2: U has four patterns. If they meet at least three groups, fact 2 suffices. Otherwise they fill precisely two groups. A selected independent vertex is required by an omitted global pair. If it belongs to a third group, facts 1 and 2 suffice; if it is in one of the filled groups, apply fact 3 there and fact 2 in the other.
* b=0,o=3: all four groups meet U, so sum E_Q>=4 by fact 2.

This proves |D|>=m+1. Both endpoints of P_1 plus one endpoint of every other pair dominate all vertices and give equality.

### Remaining sharp-ratio problem

This compression unifies the source's four-color witness mechanism with the arbitrary-depth trie, and is stronger than the original all-k witness (the original proof remains correct). It does not show the optimal ratio, nor disprove the universal 7/4 conjecture at k=4. The binary-trie local bound and the saturated two-pattern compensation are the structural reasons the compression is valid; simply merging arbitrary global patterns or adding a universal pair need not preserve gamma=m+1. This establishes independent mathematical ACCEPT of [Agent45's exact proof](review-a-and-compressed-prefix-agent45.md), blob `e8b68c6d2074e93119939a05cbbbdc321981a122`, with the same parameters and case analysis. I derived this construction before reading that proof; after reading it I also checked its exact grouped-three-core sharpness: two patterns within one group differing in two coordinates allow doubling the remaining global pair, omitting those two global pairs and the local root pair, and selecting two leaves with the indicated global patterns and opposite local first bits. This dominates all vertices with m+1-3+2=m choices. The cube has no triangles, hence every successful group has at most two patterns and four groups are necessary. This is a matching-core-size optimality statement only for that architecture. I have not independently executed the Agent45 DP, which is not a premise.

## 3. Additional theorem: optimality across *all* common-core sizes

Define the common-core grouped-trie architecture with p global pairs of different colors, all 2^p global sign patterns partitioned into g nonempty groups, and for each group one full depth-(k-p) suffix trie with leaf copies for every pattern in the group. Assume k>=4. When p=k, the suffix has depth zero, no local pairs, and the graph is just the full sign cube attached to the k core pairs. Then among all such graphs that exhibit a strict ratio below 2 the minimal number of matching pairs is exactly 2^(k-1)-1, attained by the p=3 construction above.

Proof. The canonical rainbow weight is exactly 2m by the pair-deficit argument. Thus a strict counterexample requires gamma>=m+1.

* p>=4 (including p=k): choose both endpoints of one global pair and omit all p-1 other global pairs. Choose two independent leaves whose global patterns are antipodal, with arbitrary local words. Choose one endpoint of every local pair. Every leaf is dominated by the doubled global pair; both endpoints of every omitted global pair are dominated by the antipodal leaves. This costs 2+2+(m-p)=m+4-p<=m. No strict counterexample is possible.
* p=3: k-p>=1 and the preceding sharpness argument forces every group to have at most two adjacent patterns. Hence g>=4 and m>=3+4(2^(k-3)-1)=2^(k-1)-1.
* p=2: k-p>=2. If g=1, double the root suffix pair, omit both global pairs and one child suffix pair. Choose two leaves having antipodal global patterns and local words in the same child subtree, diverging at that child's first branch; this is possible at depth >=2. Select one endpoint of every other suffix pair. The root double dominates every leaf. The two leaves cover the two omitted global pairs and the omitted child pair. The dominating-set size is m+1-3+2=m. Thus g>=2 in any strict counterexample, giving m>=2+2(2^(k-2)-1)=2^(k-1).
* p=1: g>=1 gives m>=1+(2^(k-1)-1)=2^(k-1), consistent with Agent34's concurrently reported one-common-pair construction.
* p=0: m=2^k-1.

These are every possible p. The p=3 graph meets the least of these necessary bounds, so this architecture cannot improve its matching-size parameter merely by changing the common-core dimension or partition. Since there are always exactly 2^k independent leaves and gamma<=m+1 (double any global pair, or the root for p=0), it also minimizes graph order and attains the best possible ratio within the full architecture. This latter ratio assertion follows from gamma_krt=2m and gamma<=m+1, so ratio>=2m/(m+1), increasing in m; graphs with gamma<=m have ratio>=2. This theorem does not cover adaptive or nonuniform trie sharing or general graphs. Those are the productive remaining routes; no small-case census required.
