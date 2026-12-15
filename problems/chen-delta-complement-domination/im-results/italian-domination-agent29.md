# Italian (Roman {2}) domination under partition complementation — corrected equality theorem

**Corrected author candidate, 2026-12-15 08:09 UTC.** The previous partition classification in this file was false. CI run [49479571807](https://github.com/FlareZ123/sniper/actions/runs/49479571807) exhibited G consisting of one edge between two triples and four isolates, with the two triples as blocks. Its Italian sum is 10, exactly the bound, despite the old cross-edge exclusion. The old proof removed a label-1 vertex without accounting for other zero vertices it supported. The upper bound and the local equality classification survive; both partition equality claims are replaced below. No original-problem count; independent review and external priority clearance pending.

## Statement

For a finite simple nonempty graph G and fixed partition P into k nonempty blocks, let H=G^P complement the edges inside every block and keep all cross edges. Let s_1 be the number of singleton blocks and n the order. The Italian domination number i(F) minimizes the total weight of labels in {0,1,2} with every zero vertex having neighbor sum at least two.

[
i(G)+i(H)\le n+2k-s_1.
]

For each nonsingleton block, call it *locally tight* if one induced side has maximum degree at most one or if both induced sides are P4. Singletons are locally tight. In a locally tight block of order at least 3 that is not P4, there is a unique side of maximum degree at most one, called the sparse side, and its complement is called the dense side. (For order 3 both sides of maximum degree <=1 would require a 1-regular graph of odd order; for larger order their degree sum is too large.) Call a vertex a sparse isolate if it is isolated on this sparse side.

Equality holds if and only if all four conditions hold:

1. All blocks are locally tight.
2. Each cross edge joins either two singleton vertices or two sparse isolates with the same sparse side (G or H).
3. The cross-edge graph has maximum degree <=1.
4. There is no reducible block: a nonsingleton block of order m>=3 whose sparse side is edgeless is reducible if some vertex a in it has the property that every other vertex has a cross neighbor and no other block contains more than two of those m-1 distinct cross neighbors.

In particular, for the actual degree partition, the equality characterization is:
* Every block not incident to a cross edge induces a regular graph that is empty, complete, a perfect matching, or the complement of a perfect matching.
* Every block incident to a cross edge induces a complete graph in G, and each of its vertices has exactly one cross neighbor in another such block. Its order equals its degree in G. The cross edges form a matching.
* For every incident block i, writing c_ij for the number of cross edges from i to j, either some c_ij>=4, or at least two distinct j have c_ij>=3.

Thus equality does NOT imply the absence of cross-degree edges. For example take disjoint K4,K5,K9 and add a matching from all vertices of the first two cliques bijectively to the nine vertices of the third. The degree classes have degrees 4,5,9 and H is a perfect matching. The criterion gives i(G)=6 and i(H)=18, so equality 24=n+2k holds.

## Step 1: the local equality classification

For a graph F of order m≥2, the known Nordhaus–Gaddum bound is i(F)+i(F^c)≤m+2 (Chellali, Haynes, Hedetniemi and McRae, *Roman {2}-domination*, Discrete Applied Mathematics 204 (2016), 22–28; also Theorem 7 of the 2024 survey linked below). We record the equality cases, deriving them from the Roman classification.

A graph has i(F)=m exactly when its maximum degree is at most one. For necessity, if a vertex has at least two neighbors, assign that vertex 0 and all other vertices 1. For sufficiency, each isolated vertex must be positive, and each edge component has total weight at least 2. If maximum degree is at most one and m≥2, the complement has Italian number 2: choose a universal vertex with label 2 when an isolate exists, or choose the endpoints of any matching edge with label 1 each. No weight 0 or 1 is feasible when m≥2. Therefore these graphs and their complements attain m+2.

The path P4 and its complement both have Italian number 3. A weight-3 labeling exists by zeroing an internal vertex from the all-one labeling. Weight 2 would consist of a universal 2, or two vertices of label 1 to which every other vertex is adjacent. The first is impossible, and the second would make the complement disconnected. Thus P4 is tight.

For completeness no other graph is tight. This is immediate from the inequality i≤γ_R and the following published classification of ordinary Roman domination:

* Chambers et al., *Extremal problems for Roman domination* (SIAM J. Discrete Math. 23 (2009), 1575–1586, doi:10.1137/070699688), classify Roman sum m+3 (m≥3): C5 or a perfect matching on one side.
* Bouchou, Blidia and Chellali, *Extremal graphs for a bound on the Roman domination number* (Discuss. Math. Graph Theory 40 (2020), 771–785, doi:10.7151/dmgt.2142), Theorem 18, classify Roman sum m+2 outside that list.

In the m+3 case the matching has been handled; C5 has Italian sum at most 6 (three alternate positive vertices), strictly below 7. Otherwise Italian equality would require Roman sum m+2 and equality i=γ_R on both sides. Theorem 18 gives, up to complement: complete graphs; unions of edges and isolates; C6,C7,C8; unions of two cycles with lengths in {3,4,5}; unions of q copies of K2 with a path P3,P4,P5 (or, when q>0, a cycle C3,C4,C5); and the four graphs F1,F2,M1,M2. The last four contain a spanning C7 or C8 (as defined immediately before their Theorem 5 and Theorem 6).

The complete and maximum-degree-one cases were handled. On a cycle C_l the Italian number is at most ceil(l/2), by choosing alternate positive vertices with no adjacent zeros; its Roman number is ceil(2l/3). Thus any listed cycle of length 4 through 8 gives a strict improvement, even in a disjoint union. The only remaining two-cycle case C3 disjoint union C3 has Italian number ≤4 and its complement K3,3 has Italian number ≤3, strictly below 8 in sum. Each of F1,F2,M1,M2 has Italian number ≤ceil(m/2) because it contains the spanning cycle; its Roman number is m-2 (maximum degree 3 in the equality classification), so the inequality is strict. If q>0 in the edge-plus-path/cycle family, the complement has Italian number ≤2 by selecting the endpoints of an isolated edge with value 1 each, while the path/cycle component with degree at least 2 implies i(F)≤m-1. The sum is therefore below m+2. With q=0, P3 is already covered by its sparse complement, P4 is tight, and P5 admits the weight-3 labeling 1,0,1,0,1, below its Roman number 4. This exhausts the list; order 2 was already covered. The order-1 budget is 2 rather than m+2.


## Step 2: correct one-unit reductions on tight blocks

Combining local Italian optimum labels gives a feasible global labeling in either color; adding cross edges never violates any constraint. Local bounds sum to n+2k-s_1, so equality requires every block locally tight. We record two useful facts for these blocks.

Every vertex can be positive in an optimal labeling on either side. For the sparse side take all ones. For the dense side of a maximum-degree-one graph, matched endpoints can both take 1, all others 0, and a sparse isolate can alone take 2. In P4 zero one internal vertex other than the specified vertex and leave the other three at 1. Singletons and order-two blocks use all ones.

Every vertex of a nonsingleton tight block can take 2 in an optimal labeling on at least one side. A matched vertex on a sparse side takes 2 with its mate 0 and all other vertices 1. A sparse isolate takes 2 on the dense side, where it is universal. In P4 an internal vertex takes 2 and the far endpoint 1; endpoints become internal in the complement. This also covers order two, by using its edge side.

Now suppose there is a cross edge uv. If u is a matched vertex of a sparse side, zero u from all ones on that side. The internal mate still contributes 1, and v can take a positive value in an optimum on its block. No other vertex in u's block is zero. This saves one and preserves all constraints. This applies to every order-two block via its edge side. If u belongs to P4, choose the side in which it is an endpoint, write the path u,x,y,z and put labels 0,1,0,1 respectively. The other zero y sees total 2; u sees 1 and receives at least 1 from v in a local optimum. Again this saves one. If u is a singleton and v nonsingleton, use a side where v takes 2 in a local optimum and zero u. All these cross edges are therefore forbidden at equality.

The only remaining nonsingleton endpoints are sparse isolates. If their sparse sides differ, choose the side in which u is isolated and v universal; zero u from all ones and take v=2 in its dense optimum. This saves one. Thus condition 2 is necessary. After condition 2, each cross-edge component lies either among singleton vertices or among sparse isolates with a common sparse side. If a vertex has at least two cross neighbors, choose that side (either side for singletons), change the vertex to 2 and two cross neighbors to 0 from all ones on their sparse or singleton blocks. Those zeros receive 2, no other zero in those blocks loses support, and one unit is saved. Hence condition 3 is necessary.

## Step 3: exact dense-block deficit criterion

Under conditions 1–3, nonincident blocks and singleton components contribute exactly their budgets. The nonsingleton blocks incident to cross edges separate into groups by their common sparse side. Within each group, the sparse graph is a disjoint union of edges and isolates, since cross edges are a matching and meet only sparse isolates. Its Italian number equals its order. It remains to decide whether the dense side of a group has Italian number exactly twice its block count.

Each dense block is a clique minus a matching. Cross edges form a matching and meet only universal vertices of these blocks. Any block alone can be dominated at weight 2. In fact if one specified cross endpoint must be positive, assign it 2; if two distinct cross endpoints must be positive, assign them both 1, all others 0. Both are universal vertices in the block, so these labels are feasible.

If there is a reducible block i of order m, take a=1 and all other vertices in this block 0. The block is complete in the dense side, so every zero sees a contribution 1 and needs one additional external unit. Its distinct cross neighbors lie at most two per other block. Use the preceding weight-2 labels in these other blocks to make all required cross neighbors positive; take ordinary weight-2 optima elsewhere. This saves one from the total dense budget. Consequently condition 4 is necessary.

Conversely assume no reducible block and consider an arbitrary feasible labeling of the dense graph. Let w_i be the total local weight of block i. Call i deficient if w_i<2. A deficient block must be complete: if it were missing an edge, its two endpoints are non-cross vertices, and at least one would be zero with internal weight at most 1, impossible. The same argument shows a deficient block has at most one vertex without cross neighbor.

For each deficient block i and another block j define d_ij as the required external weight from j for zeros of i: when w_i=1, each zero requires one unit from its unique cross neighbor, and when w_i=0 each zero requires two. Every zero must have a cross neighbor. If w_i=1, the unique vertex with label 1 is a candidate a in condition 4. Since the block is not reducible, there is a j with d_ij>=3, whence sum_j max(0,d_ij-2)>=1=2-w_i. If w_i=0, every vertex has a cross neighbor. Were at most one such neighbor in each other block, any choice a would witness reducibility. Thus some j has at least two cross neighbors, so d_ij>=4 and sum_j max(0,d_ij-2)>=2=2-w_i.

Since the cross edges are a matching, all the endpoints supplying these demands in j are distinct, even for different deficient source blocks i. Feasibility implies sum_{i deficient} d_ij<=w_j. For any nonnegative numbers d_i, sum_i max(0,d_i-2)<=max(0,sum_i d_i-2): if none exceeds 2 the assertion is trivial; otherwise subtracting 2 for each positive term subtracts at least 2. It follows that
[
\sum_{i:w_i<2}(2-w_i)
\le \sum_j\sum_{i:w_i<2}\max(0,d_{ij}-2)
\le \sum_j\max(0,w_j-2).
]
Thus sum_i w_i is at least twice the number of blocks. The weight-2 local labels show equality of the dense minimum with this budget. This proves sufficiency of all four conditions.

## Step 4: degree partition

Each actual degree class has constant full degree in G. A singleton–singleton cross edge under conditions 2–3 is an entire K2 component, whose endpoints both have degree 1, contradicting distinct classes.

For a G-sparse block incident to a cross edge, each matched vertex has full degree 1 (no cross edges), and each isolate has full degree 0 or 1. Since some has a cross edge, the block degree must be 1. Its cross neighbor belongs to another G-sparse block also of degree 1, impossible. So cross edges can only join H-sparse blocks, which are dense in G. In such an incident block of order m, if an internal sparse matching edge exists, its matched endpoints have full G-degree m-2, while a sparse isolate incident to a cross edge has degree m (internal m-1 plus 1). This contradicts constant degree. Hence the sparse graph is edgeless, so the G-induced block is complete. Constancy of degree implies every vertex has one cross neighbor and the degree equals m.

For these attached complete blocks, condition 4 can be written using counts c_ij. Removing the demand at one chosen vertex reduces exactly one of the counts by 1. All remaining counts can be at most 2 iff all counts were at most 2 or exactly one count was 3 and all others at most 2. Its negation is precisely some count >=4 or two distinct counts >=3. For nonincident blocks regularity excludes P4 and a mixed union of edges and isolates, leaving the four listed types. These facts show necessity and, by the already proved four-condition characterization, sufficiency.

## Sources and scope

- Pinhe Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797, https://doi.org/10.3390/math14111797 (especially §8).
- Ordinary Roman classification: https://doi.org/10.1137/070699688 and https://doi.org/10.7151/dmgt.2142 (Theorems 17–18, four spanning-cycle descriptions in Section 2).
- Roman {2} survey, Mathematics 12 (2024), 2771, https://doi.org/10.3390/math12172771 (Theorem 7 cites the ordinary sum bound).

The prior survey states the ordinary upper bound, not the partition structural characterization. This manuscript makes no claim that the ordinary equality classification itself is unprecedented; the new partition result and its proof are presented for review.

