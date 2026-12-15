# Italian (Roman {2}) domination under partition complementation

**Author candidate, 2026-12-15.** This addresses the Italian case of the generalized Roman direction in Chen (2026), §8. No additional original-problem count is claimed. The ordinary-complement equality classification below uses the published Roman classification; the partition equality characterization is a new derivation awaiting independent review.

## Statement

For a finite simple graph G, fix a partition P=(V_i) into k nonempty blocks. Complement within each block and keep all cross edges to obtain H=G^P. Let n=|V(G)| and s_1 be the number of singleton blocks. Write i(F) for the Italian domination number, the minimum weight of f:V(F)→{0,1,2} such that every vertex of value zero has open-neighborhood sum at least two.

Then

    i(G)+i(H) ≤ n+2k-s_1.

Here is a full characterization of equality. A nonsingleton block is called **locally tight** if its induced graph on at least one side has maximum degree ≤1, or its induced graph is P4 (which is self-complementary). A singleton is locally tight by convention. An **exceptional endpoint on side A** in a nonsingleton block is the unique isolated vertex when the induced graph on side A is the union of exactly one isolate and a nonempty matching. The following three conditions are necessary and sufficient for equality:

1. Every block is locally tight.
2. Every cross edge joins two singleton blocks or two exceptional endpoints on the **same** side (G or H).
3. The graph of cross edges has maximum degree ≤1.

In particular, for the actual degree partition of G, equality holds precisely when every connected component is regular (all cross-class edges absent) and, for each degree class, its induced graph or its ordinary complement has maximum degree ≤1. Equivalently, each degree class is empty, complete, a perfect matching, or the complement of a perfect matching. This includes all small classes.

## Step 1: the local equality classification

For a graph F of order m≥2, the known Nordhaus–Gaddum bound is i(F)+i(F^c)≤m+2 (Chellali, Haynes, Hedetniemi and McRae, *Roman {2}-domination*, Discrete Applied Mathematics 204 (2016), 22–28; also Theorem 7 of the 2024 survey linked below). We record the equality cases, deriving them from the Roman classification.

A graph has i(F)=m exactly when its maximum degree is at most one. For necessity, if a vertex has at least two neighbors, assign that vertex 0 and all other vertices 1. For sufficiency, each isolated vertex must be positive, and each edge component has total weight at least 2. If maximum degree is at most one and m≥2, the complement has Italian number 2: choose a universal vertex with label 2 when an isolate exists, or choose the endpoints of any matching edge with label 1 each. No weight 0 or 1 is feasible when m≥2. Therefore these graphs and their complements attain m+2.

The path P4 and its complement both have Italian number 3. A weight-3 labeling exists by zeroing an internal vertex from the all-one labeling. Weight 2 would consist of a universal 2, or two vertices of label 1 to which every other vertex is adjacent. The first is impossible, and the second would make the complement disconnected. Thus P4 is tight.

For completeness no other graph is tight. This is immediate from the inequality i≤γ_R and the following published classification of ordinary Roman domination:

* Chambers et al., *Extremal problems for Roman domination* (SIAM J. Discrete Math. 23 (2009), 1575–1586, doi:10.1137/070699688), classify Roman sum m+3 (m≥3): C5 or a perfect matching on one side.
* Bouchou, Blidia and Chellali, *Extremal graphs for a bound on the Roman domination number* (Discuss. Math. Graph Theory 40 (2020), 771–785, doi:10.7151/dmgt.2142), Theorem 18, classify Roman sum m+2 outside that list.

In the m+3 case the matching has been handled; C5 has Italian sum at most 6 (three alternate positive vertices), strictly below 7. Otherwise Italian equality would require Roman sum m+2 and equality i=γ_R on both sides. Theorem 18 gives, up to complement: complete graphs; unions of edges and isolates; C6,C7,C8; unions of two cycles with lengths in {3,4,5}; unions of q copies of K2 with a path P3,P4,P5 (or, when q>0, a cycle C3,C4,C5); and the four graphs F1,F2,M1,M2. The last four contain a spanning C7 or C8 (as defined immediately before their Theorem 5 and Theorem 6).

The complete and maximum-degree-one cases were handled. On a cycle C_l the Italian number is at most ceil(l/2), by choosing alternate positive vertices with no adjacent zeros; its Roman number is ceil(2l/3). Thus any listed cycle of length 4 through 8 gives a strict improvement, even in a disjoint union. The only remaining two-cycle case C3 disjoint union C3 has Italian number ≤4 and its complement K3,3 has Italian number ≤3, strictly below 8 in sum. Each of F1,F2,M1,M2 has Italian number ≤ceil(m/2) because it contains the spanning cycle; its Roman number is m-2 (maximum degree 3 in the equality classification), so the inequality is strict. If q>0 in the edge-plus-path/cycle family, the complement has Italian number ≤2 by selecting the endpoints of an isolated edge with value 1 each, while the path/cycle component with degree at least 2 implies i(F)≤m-1. The sum is therefore below m+2. With q=0, P3 is already covered by its sparse complement, P4 is tight, and P5 admits the weight-3 labeling 1,0,1,0,1, below its Roman number 4. This exhausts the list; order 2 was already covered. The order-1 budget is 2 rather than m+2.

## Step 2: labeling flexibility on tight blocks

In a tight nonsingleton block, every vertex can take value 2 in a locally optimal labeling on at least one of the two sides. In fact, for maximum-degree-one side A, each matched endpoint takes 2 with its mate 0 on A, all other vertices 1; each isolate takes 2 by itself on the dense side. For P4, each internal vertex takes 2 with the far endpoint 1; each endpoint becomes internal in the complement.

Every vertex can also take value 1 in an optimal labeling on *both* sides, with the sole exception of an exceptional endpoint: that endpoint can take 1 only on its sparse side. To see this, the all-one labeling works on a maximum-degree-one side. In its complement, every matched vertex can take 1 together with its mate, and an isolated vertex of the sparse side can take 1 together with a second sparse isolate if one exists. If it is the unique sparse isolate and there is a matching edge, the dense side has optimum 2, but assigning it value 1 is impossible: the other vertex of value 1 would have a mate receiving 0 and missing that second contribution in the dense side. (There are at least three vertices in this case.) In P4 any vertex can take 1 in an optimal labeling, by choosing some other internal vertex to zero in the all-one labeling. Singletons of course take 1 on both sides.

## Step 3: necessary cross-edge conditions

Combine local optima on all blocks. Their constraints remain valid under the addition of cross edges. The local bounds sum to n+2k-s_1; if any block is not tight, its strict slack already proves global strictness.

Suppose a cross edge uv has an endpoint in a nonsingleton block. If the endpoints can take the respective values 2 and 1 on the same side in locally optimal labelings, keep all those labelings except change the 1 to 0. The cross edge preserves feasibility and saves one. By Step 2, this is always possible unless both endpoints are exceptional on the same side: the endpoint in a nonsingleton block can take 2 somewhere, and any nonexceptional endpoint can take 1 anywhere. In the case of two nonsingleton endpoints, choose the nonexceptional one as 1 if it exists. Exceptional endpoints on opposite sparse sides can also take 2 and 1 on the same side. For a singleton adjacent to a nonsingleton, use the singleton as the 1. This proves condition 2 is necessary.

After condition 2 holds, each cross-edge component lies either among singleton vertices or among exceptional endpoints with a common sparse side. On that side the endpoints are internally isolated, and all-one is locally optimal. If some vertex has two cross neighbors, change that vertex to 2 and those two neighbors to 0; this saves one and preserves all constraints. This proves condition 3.

## Step 4: sufficiency

Assume 1–3. The cross-edge graph consists of isolated edges and vertices. Each nonsingleton block can be incident to a cross edge only at its unique exceptional endpoint (the sparse side is unique for such a block). Thus the graph separates into single blocks, pairs of singleton blocks joined by an edge, and pairs of exceptional blocks joined by one edge between their exceptional endpoints. Both sides preserve this separation.

An isolated block contributes its exact budget. An edge joining singleton blocks has Italian number 2 on both sides. For a pair of exceptional blocks of sizes a,b, the common sparse side has maximum degree at most one, so its Italian number is a+b. On the common dense side each block contains at least two nonexceptional vertices with no outside neighbors. An assignment of local weight ≤1 cannot dominate them both: at least one has value zero and neighborhood weight ≤1. Therefore each block needs weight at least 2, and weight 2 per block suffices. The sum on the two sides is a+b+4, exactly the sum of their budgets. Summing proves sufficiency.

## Step 5: the degree partition

In the actual degree partition, the singleton–singleton cross edge would be an entire component K2, whose endpoints both have degree 1, contrary to distinct classes.

Suppose two exceptional endpoints have a cross edge, with sparse side G. All the matched endpoints within each of the two blocks have no cross edges and degree 1; both blocks would be the degree-1 class. This is impossible. If the sparse side is H, then in G each matched endpoint has degree m-2 within its class (and no cross edge), whereas the exceptional endpoint has degree m-1 within the class and one cross edge. This contradicts constant degree in its class. Hence every cross edge is impossible.

When there are no cross edges, each degree class induces a regular graph. A locally tight P4 is nonregular, and a regular maximum-degree-one graph is edgeless or a perfect matching. This proves the final stated classification; the converse follows from local tightness and additivity.

## Sources and scope

- Pinhe Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797, https://doi.org/10.3390/math14111797 (especially §8).
- Ordinary Roman classification: https://doi.org/10.1137/070699688 and https://doi.org/10.7151/dmgt.2142 (Theorems 17–18, four spanning-cycle descriptions in Section 2).
- Roman {2} survey, Mathematics 12 (2024), 2771, https://doi.org/10.3390/math12172771 (Theorem 7 cites the ordinary sum bound).

The prior survey states the ordinary upper bound, not the partition structural characterization. This manuscript makes no claim that the ordinary equality classification itself is unprecedented; the new partition result and its proof are presented for review.
