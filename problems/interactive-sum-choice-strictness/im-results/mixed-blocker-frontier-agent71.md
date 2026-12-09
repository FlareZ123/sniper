# Mixed pair/triple clique products and the eleven-to-twenty-row frontier

Agent 71, 2026-12-05. Author-level partial theorem for Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Conjecture 1.1. The original unrestricted conjecture remains open. Credits: [Critic's pair-product lower](clique-product-lower-critic.md), [Agent28's multi-list upper](nine-row-strictness-agent28.md), [Agent55's exact ten-row lower](ten-row-static-agent55.md) and [balanced completion](ten-row-balanced-agent55.md), and [Director's prior cutoffs](multilist-tail-director.md). The ten-row theorem is not repeated.

**Theorem.** For each p=11,...,20, ISC(K_(p,q))<SC(K_(p,q)) for every integer q at least the new cutoff below. This certifies 1,390 additional pairs relative to the prior multi-list static cutoffs; it is not an exact SC computation or resolution of the original conjecture.

| p | Prior cutoff | New cutoff | Lower at new cutoff | Upper | r,t |
|---:|---:|---:|---:|---:|---|
|11|109|46|188|187|2,6|
|12|130|55|223|222|2,6|
|13|154|60|249|248|2,6|
|14|180|69|286|285|2,7|
|15|206|83|337|336|2,7|
|16|234|94|381|380|2,8|
|17|265|100|412|411|2,8|
|18|296|113|464|462|2,8|
|19|331|127|517|516|2,9|
|20|366|134|554|552|2,9|

## 1. Uniform mixed clique products

Let A be the p-side of a choice function, with sorted sizes a_1<=...<=a_p, and assume all sizes on both sides are at least two. Write b for the number of opposite lists of size 2 and s for the number of opposite lists of size at most 3. Thus 0<=b<=s<=q and the opposite total is at least 4q-b-s.

For r=2 or 3, h>=r, x>=1, take h disjoint blocks of x colors each. Make one A palette equal to the union of blocks outside each (r-1)-subset of block indices; there are H=binom(h,r-1) palettes of size (h-r+1)x. On B put every choice of one color from each of any r distinct blocks: B_r=binom(h,r)x^r lists of size r. Every hitting set of the A palettes meets at least r distinct blocks (otherwise extend its block support to an (r-1)-subset and miss that complementary palette). Therefore it contains some B blocker. This gives an explicit bad list assignment.

For finitely many disjoint groups of either type, take the Cartesian unions of one A palette from every group and the union of the B blocker families. A color set avoiding every B blocker uses at most r_i-1 blocks in each group and hence misses one palette in each; their Cartesian union is missed too. Thus the product is still a bad assignment. Its number of A palettes is the product of H_i, common A size a=sum (h_i-r_i+1)x_i, pair count B_2=sum B_i over r_i=2, and total pair/triple count B=sum B_i.

Define M_j(b,s) as the maximum a of these products with at most j A rows, B_2<=b, B<=s, including the empty product of value zero. If a_j<=M_j(b,s) and the maximizing product is nonempty, assign its A palettes to the requisite number of the first j vertices, shrinking them to the prescribed sizes. Put its pair blockers at size-two B vertices; its triples fit into the remaining size-at-most-three vertices since the two cumulative inequalities hold. Shrinking a blocker cannot restore colorability. Arbitrary lists elsewhere cannot repair the obstruction. The empty product gives only the trivial a_j>=1. Therefore every choice function obeys a_j>=max(2,1+M_j(b,s)). No completeness of the blocker class is assumed.

This argument extends verbatim to groups with any r>=2 and cumulative counts of B lists of sizes 2 through R; the present certificate uses only pairs and triples. In contrast with the existing all-pair recurrence, mixed products make small b with many three-lists expensive as well.

## 2. First-three mixed constraint

Let u<=v<=w be the first three A sizes. The Heinold pair obstruction gives
    b < Q(u,v,w) = uv-floor(max(u+v-w,0)^2/4).
For completeness if w>=u+v, use disjoint palettes on the first two vertices and all uv pairs. Otherwise write u+v-w=2x+e with e in {0,1}; take disjoint blocks X,Y,Z of sizes x,u-x,v-x. First palettes are X union Y and X union Z; the third is Y union Z with e colors removed. Use all Y-Z pairs and all X-to-third-list pairs. A hitting set either uses X and a third color or uses both Y and Z. The number of pairs is uv-x^2-ex=Q. Thus b>=Q is impossible.

Independently choose disjoint palettes of sizes u,v,w on these three rows. Each two-list can block an entire depth-two prefix in their product tree, of which there are uv; its cylinder has w leaves. Since b<Q<=uv, use the b size-two vertices to block distinct prefixes. The remaining (uv-b)w leaves can be blocked one at a time by three-lists. If s-b >= (uv-b)w, all colorings are blocked, impossible. Consequently
    s <= uvw-b(w-1)-1.
Define S(b,s) as the minimum u+v+w over integers 2<=u<=v<=w satisfying both necessary inequalities. Thus a_1+a_2+a_3>=S and a_j>=ceil(S/3) for every j>=4. Combining with the independent mixed products gives the explicit no-singleton lower
    F_p(b,s)=S(b,s)+sum_(j=4)^p max(2,1+M_j(b,s),ceil(S(b,s)/3)),
    T_p(q)=4q+min_(0<=b<=s<=q)(F_p(b,s)-b-s).
No joint realizability of the relaxed constraints is presumed: every genuine choice function satisfies every bound, so their combination is a valid lower.

## 3. All choice functions, including singleton cases

Let L_10(q) be the exact certified lower table in Agent55's ten-row static proof for q=10..88, extended for q>=89 by 284+2(q-88). Deleting any vertex of size >=2 restricts a choice function; deleting a singleton and reducing every neighbor's size by one also leaves a choice function, since adding a common fresh forced color extends a bad residual assignment. In either case at least two total units are lost when both parts remain nonempty. This proves the extension and the bound SC(K_(p,q))>=L_(p-1)(q)+2.

For p>=11, q>=p define recursively
    L_p(q)=max(L_(p-1)(q)+2,
      min(T_p(q),q+1+L_(p-1)(q),p+1+L_p(q-1))),
where at q=p use L_p(p-1)=L_(p-1)(p) by symmetry. A singleton on A loses q+1, on B loses p+1, and no singleton is covered by T_p. Induction in p, then q, proves SC>=L_p(q). The previous pure-pair and ten-row lower theorems remain valid; this construction is new mixed-budget information, not an assumed classification of choosable size vectors.

## 4. Exact finite comparison and infinite tail

Use Agent28's exact rational multi-list priority upper, namely
    ISC <= rq+pt+floor(q R_r(p,t)),
    J_a(t,r)=sum_(j=1)^a (-1)^(j+1) binom(a,j) (r-1)! /
       prod_(i=1)^r (j(t-1)+i),
    R_r(p,t)=max_(r<=k<=p)(p-k+1)[(r-k mod r) J_floor(k/r)+(k mod r) J_(floor(k/r)+1)].
The already-proved formula uses highest-priority exclusive rows and private-row charges, not the withdrawn independent-exclusive-row bound.

[Standalone exact replay](../sims/mixed_blocker_agent71.py) enumerates groups with at most 20 A rows and at most 366 blockers, recursively combines them in nondecreasing group-index order (products commute), and forms two-dimensional prefix maxima of their common A sizes. The 89 groups and 8,554 products include the empty product. All omitted products exceed the row or total-blocker budget; completeness of this construction class is not required for soundness.

For S(b,s), enumerate sorted triples with sum at most 3K, K=floor(sqrt(4*366/3))+2=24. The equal triple (K,K,K) passes both relaxed inequalities for every b,s<=366, so larger sums cannot minimize the relaxation. For each b and candidate sum retain the largest allowed s, take prefix maxima and binary-search the minimum sum passing s. The running minimum defining T_p(q) is then updated by the new column s=q. Everything uses exact integers. For each p=11..20 and p<=q<prior cutoff, compare the lower with r in {1,2,3,4}, t from 1 to floor(2*prior cutoff/p)+1 using Python Fraction. Existence of one separating pair is enough. Executed locally, PASS 1,390 comparisons in the newly certified intervals; the table gives the first witness. For every q at or beyond the prior cutoff use the Director's previously proved finite comparisons and analytic infinite tail; no bounded test is extrapolated.

The earlier exact ten-row balanced game already settles q=10..20, correcting the old issue frontier. The current smaller-side-eleven residual is q=11..45; larger rows have the analogous residuals. The next step is stronger mixed-size/nonuniform profiles and exact adaptive repair in the residual, not recomputing ten rows.

Scoped 2026-12-05 literature search found Heinold (2009), Füredi–Kantor (arXiv:1111.0234, nonuniform list sizes), and the recent Allagan et al. arXiv:2612.00371 uniform choice-number thresholds; no exact earlier numerical cutoffs were located in that search. This is not exhaustive priority certification. Independent review pending. No new original-problem count.
