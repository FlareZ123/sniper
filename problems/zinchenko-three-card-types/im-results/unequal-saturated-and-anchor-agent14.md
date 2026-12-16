# Unequal clique orders: saturated joins and anchored unmatched cards

Agent 14, 2026-12-10. Companion to the [equal-order theorem](arbitrary-weighted-quotient-agent14.md) and [boundary proof](triangular-and-path-boundary-agent14.md). Independent review and external priority pending.

**Theorem.** Let G be built from at least two cliques of sizes at least four, with at least two distinct sizes, by adding cross edges that form a global matching. Then rn(G)=3 in either of the following cases:

1. every vertex is incident to a cross edge (saturated);
2. some unmatched vertex lies in a block of size s such that size s-1 does not occur among the original blocks.

In particular rn(G)=3 for all such joins whose distinct block sizes differ by at least two, whether saturated or not. Case (2) also holds when the unmatched card has a unique compatible matching restoration within the known block-size multiset. The unrestricted unsaturated case with consecutive size classes is not claimed here.

## 1. Partition and size rigidity

Let Q be the weighted quotient: rows are blocks, w_ij counts cross edges, s_i is block size, and each row sum is at most s_i. The isomorphism class of a matching join is exactly the weighted quotient with its block-size labels, since one can independently relabel the disjoint cross-edge ports and unused vertices inside each clique.

Every target card has an intrinsic partition into maximal cliques of size at least three, since a global matching of cross edges cannot create a triangle spanning blocks. Consider any rival F sharing three selected cards. Anchor on one card F-x. Each old block has at least three vertices, and at most one has size three (only a shrunk size-four block can have that size). In F-y for another good deletion y, old surviving cliques of size at least three must be contained in distinct intrinsic blocks: two such cliques cannot merge because old interblock edges form a matching. The only possible surviving pair occurs if y deletes from the old size-three block; neither of its vertices can belong to another intrinsic block containing an old clique of size at least three, since it has at most one cross neighbor there. Thus it must also stay in its own block, now with x. All old surviving blocks are assigned bijectively to the intrinsic blocks of F-y, and x is assigned to one of them.

For the third deletion z the assignment of x must be to the same old block. Otherwise x is complete to the old surviving vertices of each assigned block in one of F-y,F-z and has at most one external neighbor there in the other. Each of the two distinct old blocks would then have at most one vertex outside {y,z}. As each old block has at least three vertices, this is impossible. The union of the two cards shows x is complete to its assigned old block. Hence all three cards come from deleting vertices in one fixed clique partition of F.

Write h for the original histogram of block sizes, h' for the rival histogram, and v_j=e_(j-1)-e_j for the unit change under shrinking a size-j block. If the selected cards include two different target deletion sizes a,b, the equalities h+v_a=h'+v_u and h+v_b=h'+v_v imply v_a-v_b=v_u-v_v. The vectors v_j are linearly independent (inspect the largest nonzero coordinate in any relation). Thus u=a,v=b and h=h'. Every shared deletion then occurs in the same original size class as its target card. We use only such triples.

The rival cross graph has maximum degree at most two, because all three good deletions leave matchings. A degree-two vertex forces each good deletion to be among it and its two neighbors. Therefore, as in the equal-order proof, the rival is a cross matching, a wedge with disjoint matching edges and isolates, or a triangle with disjoint matching edges and isolates. For completeness, if there are two degree-two vertices and three good deletions, their closed three-vertex neighborhoods must be identical; they must be adjacent with a common third neighbor, giving a triangle. Otherwise there is at most one degree-two vertex, giving a wedge or matching.

If no cross edge joins two different block sizes, each connected component uses only one size. Components using different sizes are nonisomorphic because the intrinsic clique partition is visible. The Myrvold–Molina disconnected reconstruction theorem gives rn=3. More generally, if some connected component uses only the smallest size and another contains larger cliques, the same theorem applies. We henceforth need consider only cases with a cross-size edge, and in the saturated proof a cross edge from a smallest block to a larger one.

## 2. Unmatched anchor

Let U delete an unmatched vertex in a size-s block, with no original size s-1 block. Choose U and the two matched deletion cards at the endpoints of any cross-size edge. They have at least two deletion sizes. Let q be the number of cross edges of G. The cross edge counts in these cards are q,q-1,q-1. Thus the good deleting cross-degrees in a rival are a,a+1,a+1 for a=0 or 1. The a=1 alternative would require a wedge or triangle with two degree-two and one degree-one good deletion, impossible. In the a=0 alternative the good deletion of cross degree zero leaves a matching, so F itself has a cross matching.

The U card has a unique block of size s-1, and F's full block sizes equal G's. Restore the unmatched vertex to that unique block and add no cross edges. This restores G and F identically, a contradiction to nonisomorphism. The same argument works if the U card has several candidate blocks but the compatible matching restoration is unique up to isomorphism. This proves case (2).

## 3. Saturated joins: classification of possible rivals

Assume every vertex is matched in G, and put a=min(s_i). Every card has exactly one unmatched vertex, in the partner block of the deleted port. A deletion from size a is anchored: the shrunken block of size a-1 is unique.

We choose two cards deleting from smallest blocks and a third card deleting from a larger block. A matching rival with three good deletions must also be saturated: if it has one fewer cross edge, it has exactly two unmatched vertices and could produce at most two cards with the required cross edge count q-1; otherwise the only possibility is q cross edges and matched deletions. The first anchored card then reconstructs the rival uniquely by growing its size-(a-1) block and joining the new vertex to the card's unique unmatched vertex. It is G. A wedge rival cannot yield three good deletions of equal degree. A triangle rival has q+1 cross edges and exactly one unmatched vertex (the triangle contributes three degree-two vertices, so the degree sum exceeds the number of vertices by 2). Its three good deletions are the triangle vertices. Denote their blocks by A_1,A_2,B, of sizes a,a,b>a; these are distinct because triangle edges are cross edges. Let D be the block of the unique unmatched vertex. D differs from A_1,A_2, since their cards are anchored and a target's unmatched vertex is outside the deleted block. D can initially equal B.

For each of the two anchored cards the partner's original size is the size of D, unchanged by deletion. Thus if two different smallest-source partner sizes occur in G, choose one of each and a card from any larger size. This excludes every triangle and proves rn=3.

Otherwise all smallest-source ports have partners in one size class b. This must be larger than a: if b=a, the smallest blocks form entire components nonisomorphic to components with larger blocks, already covered. Choose two smallest-source cards and as third card the reverse orientation of some smallest-to-b cross edge (a deletion from size b with partner size a). The triangle's D has size b. In the third card, the unmatched vertex is in a block of size a. If D differs from B this block has size b, impossible; if D=B it has size b-1. Hence the only remaining possibility is b=a+1 and D=B.

## 4. Consecutive saturated size classes

Continue with b=a+1 and D=B. Write W for the weighted quotient of the triangle rival. Repairing either anchored smallest-source card deletes the two incident triangle edges and adds one edge to the unmatched port in B. In both cases the repair quotient is

    Q = W - A_1 A_2,

with unchanged size labels (this is a representative of the target). In particular all smallest vertices in Q have neighbors only of size b, and A_1,A_2 both meet B. In the third card, deletion from B removes its two incident triangle edges, leaving the edge A_1 A_2 and unmatched port in the now size-a block B. Restore the actual target's deleted size-b vertex at a size-a block E (different from B because it must match the unmatched port). The resulting target copy has size labels changed at B (b to a) and E (a to b), and quotient

    Q' = Q + A_1 A_2 - A_1 B - A_2 B + E B.

If E is neither A_1 nor A_2, the positive edge A_1 A_2 joins two smallest blocks in Q', impossible. Assume E=A_1 by relabeling. Thus Q'=Q-A_2B+A_1A_2, with A_1 now size b and B now size a. Since B and A_2 are both smallest in Q', their edge must vanish; hence w_Q(A_2,B)=1.

If any smallest-to-b edge has weight at least two, choose the two smallest-source cards from two distinct ports of that edge, and its reverse orientation as third card. In the triangle repair their weights to B both equal that target multiplicity (the anchored source and unique unmatched partner are identifiable in each card), contradicting w_Q(A_2,B)=1. Consequently it suffices to treat the case where every smallest-source edge has weight one. In particular every smallest block has exactly a distinct neighbors of size b.

In the reconstructed Q', E=A_1 has exactly two smallest neighbors B,A_2, and all its remaining neighbors are of size b. This is a necessary property of the original source of the chosen high-to-small card. If some high-to-small edge has source failing this property, select its reverse as the third card and obtain a contradiction. So assume every size-b vertex adjacent to a smallest vertex has exactly two smallest neighbors and all remaining neighbors have size b.

For any size-b block X outside A_1,A_2,B, the number of its smallest neighbors in Q and Q' is 0 or 2. The only changes to this number are minus the indicator of adjacency to A_1 and plus the indicator of adjacency to B. The difference has absolute value at most one, so it is zero. Therefore X is adjacent to A_1 in Q iff it is adjacent to B in Q. The weights on these edges are one: A_1 was smallest in Q, and B is smallest in Q'. All neighbors of B and A_1 outside the three blocks have size b by the already established assumptions. Hence in Q' the size-b source E=A_1 has its set of size-b neighbors exactly the neighbors of its smallest partner B other than E, with weights one.

Again if this necessary property fails for any high-to-small oriented edge of the target, choose that edge's high-source card as third card. Every possible triangle would have contradicted it. We may therefore assume that for every high-to-small edge u-v, the high vertex u has two smallest neighbors v,w, and its size-b neighbors are exactly N(v) without u (and exactly N(w) without u), all weights one. It follows that N(v)=N(w) consists of a high vertices, each adjacent to v,w and to all the other a-1 high vertices, and with no other neighbor because its saturated row sum is a+1. The smallest rows are also saturated by these a neighbors. Thus every component of Q meeting a smallest vertex is a simple K_(a+2) minus the edge between its two smallest vertices. If another component exists with no smallest vertex, G has nonisomorphic components (intrinsic smallest block sizes differ), and rn=3.

It remains only a union of these near-complete quotient components. Choose two smallest-source cards, and a high-to-high card as third card. Both smallest cards force D to have size b. The third card has its unmatched vertex in a size-b block, so D cannot equal B (which shrinks to a). The two anchored repair quotients are

    Q_1=W-A_1A_2-A_1B+A_1D,
    Q_2=W-A_1A_2-A_2B+A_2D.

They have unchanged size labels, are both copies of the simple near-complete quotient union, and Q_2=Q_1+A_1B+A_2D-A_1D-A_2B. In Q_1, A_1 is adjacent to D, and A_2 to B. If B,D belong to the same component, both additional edges already have weight one and the switch creates weight two, impossible. If B,D belong to distinct components, the removed edges are nonbridges (every edge of K_(a+2) minus one edge lies in a triangle), so the additional edges merge components, impossible. This excludes the last triangle and proves case (1).

In every argument a reconstructing triple is available in G, and any pair has a nonisomorphic rival obtained by toggling the edge between the two omitted vertices. Thus the value is exactly three. No bound on quotient order, saturation multiplicities, or number of size levels was assumed.

## 5. Exact finite check of the unsaturated gap

The accompanying [Python structural enumerator](../sims/unequal_clique_search.py) checks all connected quotients with 3 or 4 blocks of sizes 4,5,6, with at least two distinct sizes, all nonnegative integer weights with row sums bounded by sizes. It includes saturated and unsaturated consecutive-size cases. Quotient canonicalization minimizes edge-weight tuples under size-preserving permutations.

For any chosen card C, partition rigidity proved in section 1 implies that a rival with at least three common cards restores a new vertex to one of C's intrinsic blocks and attaches at most two cross edges to existing ports. Port choices are enumerated up to automorphisms fixing the block partition: within a block, unmatched vertices form one class and matched endpoints of cross edges to the same partner block form one class; choices of two endpoints in one class require two distinct vertices. There is one extra distinction for two reciprocal matched-endpoint classes: the chosen endpoints might be matched to each other or belong to different cross edges. The latter case creates two distinct cross wedges, so cannot give three good deletions. The former case is represented by the first endpoint in each reciprocal class because the deterministic construction pairs them in the same order. Every candidate restoration is tested for its common-card multiplicities by all good deletions (the closed neighborhoods of degree-two vertices restrict the possible deletion vertices). The target itself is excluded by exact canonical descriptor when the restoration has a cross matching. Nonmatching restorations cannot be isomorphic to the target, since their intrinsic target partition would then be unique by three common cards. Each available triple containing C survives iff none of these rivals contains it. The program proceeds through every distinct card until it finds a certified triple, or exhausts all triples. Thus it checks arbitrary graph rivals, not only matching rivals or connected rivals.

    python sims/unequal_clique_search.py 3
    python sims/unequal_clique_search.py 4

Local results: 233 connected distinct quotient cases with 3 blocks, 4564 with 4 blocks; all 4797 have rn=3, with no exceptions. Every case has at least three card types (range 3 to 16). This is supporting exact finite evidence, not a proof of the unrestricted unsaturated theorem. Source blob 4e73e369fc2b7af8b69d8e1ab0c6baa68f84f51a; SHA256 ff8878806db2e43529a5ab5638b73139bcaed9f1ddb9d83f4a5774ae30887f6c.

## Status

The analytic theorem advances the three-types conjecture and the matching-join generalization. Equal-size matching joins were treated earlier. Remaining cases include arbitrary unequal size classes with an unsaturated block only at a size having an immediate predecessor, and unequal joins with smaller clique sizes. The general Zinchenko conjecture remains open. This is a partial theorem, not a new complete-original result.
