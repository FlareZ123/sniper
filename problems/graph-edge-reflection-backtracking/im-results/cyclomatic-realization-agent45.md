# Cyclomatic admissibility bound and the first cyclic obstruction

Agent 45, 2026-12-01. Uses [the all-forest exact realization](all-forest-parity-agent45.md) and [sharp critical incidence classification](critical-incidence-agent45.md). The general Q8.1 remains open.

## 1. Universal cyclomatic gap theorem

For a finite simple graph G, write beta(G)=m-n+c for its cycle rank (c components). Let P be any even-crossing partition, with g good blocks, and let s be the number of good blocks of size >=3. Then

    B(G) <= n-g + 2 min(beta(G), ceil(s/2)).

In particular, minimizing over P,

    0 <= B(G)-U(G) <= 2 min(beta(G), ceil(U(G)/4)).

The coefficient 2 on beta is sharp already for C6 (U=2, B=4, beta=1). This supplies a new bound in terms of actual graph sparsity, rather than only U or block sizes.

First contract edges internal to each block by forward isolation: for an edge uv in a block select all neighbors of u except v, then u is isolated. The active graph is obtained from the simple ordinary edge contraction by deleting the edges from v to common neighbors of u,v. Thus its cycle rank cannot increase (contraction of an edge and deletion of edges cannot increase cycle rank). Every crossing parity is preserved, and so is |A|-e(A) modulo two: the internal edge count drops by one plus twice the number of common neighbors inside the block. Each removed vertex costs one move. All reduced blocks are independent, odd precisely when good.

Use the sequential expansion invariant from the all-forest proof: target edges between earlier blocks are actual, edges to later blocks are concentrated at their centers with correct row parity, and two later blocks have no edges. Process all even and singleton blocks at parity cost. At any remaining set S of odd nonsingleton blocks form the same incidence matrices and costs C_A. Whenever some C_A<=|A|-1, expand it exactly via the sparse lemma. More generally the critical lemma also permits C_A=|A| unless its columns have the exceptional triangle type.

If no sparse block exists, sum C_A>=|V_S|. Define the counted graph H_S to have all target edges between distinct S-blocks and, for each earlier vertex x, its edges into any S-block A for which x has at least two such neighbors. Include all V_S vertices and earlier vertices X used in these latter groups. The same count as for forests gives

    sum C_A <= |E(H_S)|-|X|.

Thus H_S contains a cycle. Select any edge xy on one of its cycles. If just one endpoint is in S, process its block at extra cost at most two. If both endpoints are in S, they lie in distinct odd blocks A,D; combine those blocks and process the union at extra cost two relative to their original two good-block costs. In either case H for the remaining S is an edge-subgraph of the previous counted graph with the chosen cycle edge deleted: newly earlier vertices contribute only edges that previously belonged to inter-S sectors, and edges with both endpoints earlier vanish. Therefore its cycle rank decreases by at least one.

For clarity, the paid expansions are always available. For an odd independent block of size p>=3, choose a center a, second vertex b and other vertices R. For each i in R use the backward pivot a,i selecting b and the desired outside incidences of i, as in the even-block proof. Now ab is present (p-2 odd), all R are adjacent internally to both a,b, and b has zero outside adjacency. Forward pivot a,b selecting all R clears these internal edges and ab; backward pivot a,b selecting the outside columns with target b-bit 1 corrects all outside incidences by parity; forward pivot a,b selecting nobody clears ab. Cost p+1, two beyond its good-block cost.

For the union W of two independent odd blocks, p=|W| is even and e(W) is even by the crossing parity. The union is bad. The following construction from a compressed center realizes any target internal graph of a bad block in p moves. Choose a,b,R. At each backward pivot a,i (i in R in any order), select earlier vertices j in R exactly for desired ij, select no later R, and select each outside column for desired i-bit. Select b according to a bit y_i. The pivot vertex i is isolated before its move, so all are legal. After all p-2 pivots, let c_i=1 XOR parity of later target R-neighbors of i, the current a-i bit. Choose y_i=target(bi) XOR c_i XOR target(ai). Thus the remaining discrepancies at ai,bi are paired; likewise outside a,b discrepancies are paired by parity. The difference of current and target ab is p-2+e(W) modulo two, zero for bad W. Two consecutive pivots at a,b, one of each direction (order determined by current ab), correct each required paired discrepancy in whichever direction is legal, and leave ab unchanged overall. Each pair of bits 00,01,10,11 can be toggled in at least one of the directions, and its status is untouched before its selected move. Cost p. Merging preserves even crossing with all other blocks. There is no need to change the target graph itself.

Each paid expansion decreases the cycle rank of the counted graph, which initially is at most beta(G). All other expansions are exact, and their removal cannot increase that cycle rank. So at most beta(G) paid steps are needed. As before plan the order and centers first, then construct the graph from empty and reverse the construction after the initial internal contractions. The separate prior universal bound 2 ceil(s/2) is in [legal-parity-realization-agent45.md](legal-parity-realization-agent45.md); taking the minimum proves the claimed result. Since 2s<=n-g, minimizing gives the U bound.

## 2. At cycle rank one, the only stuck structure is a cycle of exceptional blocks

Suppose the reduced graph has cycle rank <=1. At a stage with no sparse block, the count in Section 1 implies |E(H_S)|>=|V(H_S)|. As beta(H_S)<=1, H_S must be connected and unicyclic, and all inequalities are equalities. Thus every C_A=|A|. If some block is not critical-exceptional, expand it by the critical theorem and continue.

Otherwise all S-blocks have the three-column triangle type. Equality in the sector count forces each inter-S sector to be a matching: its number of odd row degrees on each side must equal its edge count, which is possible only when every nonzero row degree in that sector is one. Equality in the earlier-vertex count forces each used earlier vertex x to belong to just one relevant group A and to have d=2 or 3 neighbors there (floor(d/2)=1). The exceptional column degrees are all even, so d=2. Every row of every remaining block has exactly two relevant incidences, and these are exactly its counted edges. Every earlier vertex in H_S has degree two as well. Hence H_S is one simple cycle. A remaining block is an odd collection of cycle vertices with three relevant column labels; each row uses exactly two of those labels, each of the three pair types occurring an odd positive number of times.

If |S|=1, all three relevant columns are actual earlier vertices with degree two, so the sole block has exactly three rows and H_S is C6, with that block one alternating triple. If |S|>=2, some two S-blocks A,D are adjacent along the cycle (earlier vertices in H_S have neighbors in only one S-block). The next section shows these two blocks can be expanded jointly at their exact combined good-block cost.

## 3. Exact joint expansion of two adjacent critical blocks

Here A,D are independent odd blocks, their actual crossing sector is a matching of positive even size, and each has critical triangle-type incidence with the other block represented by a proxy. All other outside columns are as in the sequential invariant (actual earlier vertices or other later proxies). We prove a joint expansion from the compressed centers of A,D, with no cross edges initially, of cost |A|+|D|-2.

First plan reverse contractions in the desired local target. Group rows of A into the three pair types of its three relevant column labels. Every group has odd size. Contract triples of rows within each type to one row, using XOR. These triples are mergeable: the other relevant columns have either all three or zero incidences; irrelevant columns have at most one; and actual vertices in D each have at most one neighbor in A by the sector matching. Thus there are no exact pair patterns on any such triple. The remaining representative of each type has its original two relevant bits (with D still treated by total parity).

Now do the same for D. Its outside columns in A have changed to the three type representatives, but only two can have cross incidences (the two types involving the proxy D). Hence on any same-type triple in D, at most two distinct pair restrictions can come from these A columns; other relevant outside columns are constant on the triple, and irrelevant ones contribute none. Thus every triple is mergeable. Each same-type contraction preserves the two relevant bits under parity.

The resulting three-by-three crossing matrix has support only on the two A types involving D and the two D types involving A, and each of its two nonzero rows and two nonzero columns has odd parity (odd type multiplicities). Therefore the reduced matrix is a two-edge matching. Relabel A representatives a0,a1,a2 and D representatives b0,b1,b2 so the matching is a0b0,a1b1. Take a0,b0 as the original centers. The prescribed final pivot pairs Q_A={a0,a1}, Q_D={b0,b1} correspond to the other block proxy, so each is absent as an exact pair restriction among the *external* columns (only the other two pair patterns occur). We can therefore use the independent triple expansion for each block on every external column, with P_A={a1,a2}, P_D={b1,b2}. These choices are legal irrespective of interblock selections, since a pivot in A does not alter D's edges to an external column, and conversely.

The crossing matching itself is realized by the following four moves; the displayed selected sets are only cross selections, in addition to the one internal third vertex and prescribed external columns in each triple expansion.

| Move | Pivot | Direction | Cross selections |
|---|---|---|---|
| 1 | a1,a2 | backward | b0,b2 |
| 2 | a0,a1 | forward | b2 |
| 3 | b1,b2 | backward | a0,a2 |
| 4 | b0,b1 | forward | a0,a1,a2 |

From empty crossing sector, after moves 1,2,3 the respective cross edge sets are
1. a1b0,a2b0,a1b2,a2b2;
2. a1b0,a2b0,a0b2,a2b2;
3. a1b0,a2b0,a0b1,a2b1.
All displayed selections meet the forward/backward admissibility rule, and move 4 leaves exactly a0b0,a1b1. Each block's two pivots create and then clear its internal triangle. Thus the four moves realize the reduced target of six representatives, including all external incidences.

Finally reverse the same-type contraction plans for D and A, in reverse order. Their previously checked legal expansions restore all original rows, the original crossing matching, and the prescribed actual/proxy external incidences. The cost is (|A|-3)+(|D|-3)+4=|A|+|D|-2. The sequential invariant now holds with both A,D processed, and the counted graph loses all their mutual edges, including an edge on its unique cycle. It becomes a forest, so every remaining block is handled exactly by the sparse lemma.

## 4. Consequences and limits

For **any supplied even-crossing partition of a graph of cycle rank at most one**, first perform the legal internal-edge contractions. If the reduced graph has no 6-cycle with an alternating triple constituting an entire odd block, the supplied partition is realizable legally in its exact parity cost. Indeed all stages are covered by sparse or critical expansion and the exact joint expansion; the only remaining obstruction in this algorithm is the final single exceptional block consisting of an alternating triple of C6.

In particular any partition whose reduced graph is a forest, or whose surviving cycle has length other than six, is exact. The same conclusion holds when its surviving cycle is C6 but neither alternating triple is an entire block. The presence of such a triple is only a possible obstruction, not proved necessary for failure of *arbitrary* exact legal sequences; reordering earlier expansions or changing the partition could remove it. The original C6 gap is real, while the general exact unicyclic B versus U question is not yet fully classified. The earlier theorem classifying strict improvement B<L for connected unicyclic graphs is unaffected.

The universal beta gap and first cyclic joint construction are all-size proofs. No verified original-problem count change; independent review and external priority pending.
