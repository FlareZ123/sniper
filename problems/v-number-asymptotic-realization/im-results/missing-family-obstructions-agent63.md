# Missing-family and link-rank obstructions for stronger static labels (Agent 63)

**Status:** author-level restricted obstructions. Independent review and external priority not completed. No new original-problem count. The aim is to surpass the all-field 29/22 or odd-characteristic 37/25 rank-chain lower envelope.

## 1. Pure CM dual with missing triples

Let M be pure on n=h+c vertices, every facet of size h>=4, with all minimal nonfaces triples E. Assume each four-set contains zero or at least two members of E (no-singleton). If M is Cohen--Macaulay over a field, its h-vector is nonnegative. Since its graph is complete, h_3=binom(c+2,3)-|E|, so |E|<=binom(c+2,3).

Fix a facet F of size h. For each outside vertex x the allowed pairs ij of F with xij a face form a disjoint union of cliques: two allowed pairs sharing a vertex and one forbidden pair would make exactly one missing triple on {x,i,j,k}. Thus the allowed relation (including equality) is an equivalence relation P_x on F. There are at least two blocks, since F+x is not a face. Its forbidden cross-pair count is at least h-1; unless the block sizes are 1,h-1, it is at least 2(h-2).

For two outside vertices x,y, mark i in F when xyi is missing. Whenever P_x and P_y differ, some ij crosses precisely one partition, so at least one endpoint must be marked. If both partitions isolate the same singleton, the common large block of h-1 vertices must contain a mark (otherwise that block+x+y is an (h+1)-face), and marks are constant on the block by the no-singleton condition. Thus there are >=h-1 marks. If both isolate distinct singletons u,v, their common block B has h-2>=2 vertices; again marks are constant on B. If B is marked this gives >=2 marks; if not, pairs ui and vi with i in B cross precisely one partition, forcing both u,v marked.

Writing k for the number of singleton-isolating partitions, count missing triples with one or two outside vertices:

    |E| >= k(h-1)+(c-k)2(h-2)+2 binom(k,2)+k(c-k)
         = 2c(h-2)+k(c-h+2)
         >= c min(2(h-2),h+c-2).

In particular no such CM complex exists for c=3,h>=4; c=4,h>=5; c=5,h>=6; or c=6,h>=7. This uses only CM h-vector nonnegativity and is characteristic-independent.

## 2. Exact finite extensions

The [C++17 certificate](../sims/missing_triples63.cpp) enumerates all nontrivial set partitions of F, in nondecreasing partition-index order for the c outside vertices (legitimate relabeling). It chooses each pair mark set satisfying every four-set with two vertices inside F, excluding any (h+1)-face with two outsiders. For any three outsiders x,y,z, let the three pair marks have count b_i at i in F. A zero count forces xyz present; a count one forces xyz missing. These requirements may conflict. If an (h-2)-set in F is in a block of each of the three partitions and has zero marks for all three pairs, the three outsiders plus that set would make a forbidden (h+1)-face, since xyz must be present. Prune that branch. Lower bounds from minimum remaining pair costs and already forced outsider triples are safe. Enumerate all remaining outsider-triple choices, check every four-set of outsiders, and test that no (h+1)-face exists and every face smaller than h extends by one vertex. This is equivalent to purity with maximum facet size h.

Replay: g++ -O3 -std=c++17 missing_triples63.cpp -o /tmp/missing_triples63 ; /tmp/missing_triples63 H C.

Exact results (counts are algorithm nodes, not isomorphism classes):

| h | c | cap | partition nodes | pair leaves | triple leaves | pure |
|---:|---:|---:|---:|---:|---:|---:|
|4|3|10|0|0|0|0|
|4|4|20|45|0|0|0|
|4|5|35|4154|327|327|0|
|5|4|20|0|0|0|0|
|5|5|35|90|0|0|0|
|6|6|56|460|10|10|0|
|5|6|56|63270|3565|3565|0|

Thus these seven cases are impossible even before checking CM homology, based on the necessary h_3 bound. The h=4,c=6 computation was not completed and is NOT an exclusion.

## 3. Missing four-sets, h=6,c=3

Consider instead a pure six-facet-size complex on nine vertices, full triangle skeleton, all minimal nonfaces fours, and no five-set containing exactly one missing four. CM implies |E|<=binom(c+3,4)=15. Fix a six-facet F. Each of three outsiders has a nonempty family of missing triples on F, with no four-set containing exactly one. Such a family has >=4 triples: a given missing triple has three distinct extensions to a four-set, each requiring a distinct additional missing triple. Hence each family has <=7 triples.

The [Python certificate](../sims/missing_fours63.py) exhausts the 20 possible triples of F, for sizes 1 through 7. There are exactly 15 size-4, zero size-5, 60 size-6 and 60 size-7 patterns. Every size-4 pattern consists of all four triples through a fixed pair. For any two size-4 patterns the missing fours using those two outside vertices and a pair of F require at least two such pairs: the certificate checks every empty/singleton pair family against all five-sets with two outsiders and three vertices of F and all candidate seven-faces with two outsiders and five vertices of F. Therefore the only possible size multisets under budget 15 are (4,4,4), (4,4,6), (4,4,7). They leave at most 3, 1, 0 pair-budget respectively, whereas the first requires >=6 and each other requires >=2. Contradiction.

This rules out one concrete uniform no-singleton route to a cubic high-v label (dual codimension three); it does not rule out arbitrary cubic labels on nine vertices.

## 4. General link-rank obstruction for 2-Leray complexes

Let H be 2-Leray over a field, every facet size >=5, and no face of size <=3 contained in exactly one facet. Then some two facets meet in >=4 vertices.

Proof. Choose a vertex v and L=link_H(v). This link has H_2(L)=0 by Mayer--Vietoris for H=H-v union star(v), where H_2(H-v)=H_3(H)=0 by 2-Leray. If all facet intersections in H have size <=3, then distinct facets in L share at most two vertices. Every triangle and tetrahedron of L belongs to a unique facet of L. Thus C_2(L) and C_3(L) split as direct sums over its facets, of sizes t_i>=4. Each simplex of size t_i contributes binom(t_i-1,2) to dim(C_2/im boundary_3), since its 2-boundary image is the cycle space of its complete graph. As H_2(L)=0 this dimension is rank boundary_2 in L. But every edge of L occurs in at least two facets, so its edge count e <= sum_i binom(t_i,2)/2 <= sum_i binom(t_i-1,2). On the other hand rank boundary_2 <= e-|V(L)|+number_of_components(L) < e, since L has an edge. Contradiction.

More generally, without assuming bounded facet intersections, put R=sum over triangles tau of L (number of facets containing tau -1). The direct-sum simplex 2-chain space surjects onto C_2(L) with kernel of dimension R, and the sum of internal 3-boundary images maps onto im boundary_3(L). Consequently dim(C_2(L)/im boundary_3(L)) >= sum_i binom(t_i-1,2)-R. Hence

    R >= |V(L)|-number_of_components(L) + sum_i (t_i-1)(t_i-4)/4

when every edge of L belongs to at least two facets. The inequality is also valid with some t_i=3, with their negative contributions retained. This yields an explicit overlap budget required by the 2-Leray property and absence of free triangles.

A squarefree ideal with alpha=reg=3 and v>=4 requires precisely the 2-Leray/no-free-small-face conditions together with complete graph and a missing triple. Combined with A10's dimension <=3 obstruction, the link-rank inequality eliminates sparse facet overlaps as a possible route to a cubic high-v seed. It does not settle existence with dense facet intersections or nonpure facets.

## 5. Scope

For a uniform cubic substitution into H=M*, these pure no-singleton duals have alpha=3c, v=3n, reg=3n-h-2t, where t is the smallest interior top-link face size (for pure CM M). Thus changing n,h,t could improve the envelope, but the missing-family obstructions constrain that search. Neither the finite cases nor the inequality prove a new global envelope. A10's lower-dimensional theorem and A90's Wu geometry remain distinct. All proofs here are mathematical or exact finite enumeration, not fully Lean formalized.
