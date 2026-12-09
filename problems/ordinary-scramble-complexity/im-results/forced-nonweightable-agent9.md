# Existential weighted-decider obstruction: every maximum-order scramble is non-weightable

Agent 9, 2026-12-01, Issue #154. Candidate theorem; independent mathematical review and external novelty assessment pending.

The earlier [non-weightable orientation example of Agent 43](weighted-decider-obstruction-agent43.md) admitted one non-weightable maximum-order scramble but left open whether every graph admits *some* weightable maximum-order scramble. We refute that existential hypothesis by modifying the octahedral port model with independent three-bag star gadgets.

**Theorem.** For every positive integer r,s there exists a loopless multigraph G with

    sn(G)=k=8r+12s

such that **no** order-k scramble admits a signed real vertex decider for its cheap cuts. In fact all order-k scrambles induce the same orientation of all cheap cuts. The same nonexistence conclusion holds for simple graphs obtained by subdividing intrabag occurrences. In particular k=20 already gives a finite counterexample. This refutes an existential weighted-decider route, not merely a universal encoding route; it does not resolve ordinary scramble FPT.

## 1. Port construction and exact partition charge

Use the quotient Q=L(K4), whose six vertices x are the two-element subsets of {1,2,3,4}; x,y are adjacent iff they intersect. Write S_i for the star triangle of all pairs containing i and A_i=V(Q) minus S_i for its complementary cycle triangle. Every quotient edge belongs to exactly one A_i; every quotient vertex belongs to exactly two A_i. The latter four sets form a balanced collection: each quotient vertex belongs to exactly two of them.

Construct disjoint bags B_x. Allocate ports as follows, using disjoint vertices for all the different gadgets described here.

* Each quotient edge xy has r independent base links: r separate edges between a fresh port of B_x and a fresh port of B_y. Thus each bag has 4r base ports.
* For each cycle triangle A_i and each choice of center x in A_i, add s independent three-bag star gadgets. Such a gadget has one fresh center port in B_x and one fresh leaf port in each of the other two bags of A_i, with two interbag edges from its center to the leaves. There are 3s gadgets per cycle triangle, 12s in total.

Each bag belongs to two cycle triangles, so it has 6s additional ports. Its total vertex count is m=4r+6s=k/2. Every quotient edge carries exactly r+2s interbag occurrences (the base links, plus s gadgets centered at each of its endpoints in the unique cycle triangle containing that edge). Within each bag put k parallel edge occurrences between every pair of distinct vertices. There are no further vertices or edges.

Consequently any cut of size <k keeps every bag intact. Write quotient sets also for their bag preimages. For a partition P of the six quotient vertices into cells, let e(P) be the number of Q edges joining different cells, and t(P) the number of the four cycle triangles A_i that are not wholly contained in one cell. The minimum size of a vertex set meeting every intercell edge is exactly

    charge(P)=r e(P)+3s t(P).                                      (1)

Indeed each crossing base link requires one endpoint. Each split star gadget has at least one crossing edge and can be covered by its one center port. Nonsplit gadgets require no deletion. Different gadgets and base links have disjoint vertex sets; lower and upper bounds add. The intrabag edges do not cross the partition. In particular if no cell of P contains a whole egg, every connected egg crosses some intercell edge, and (1) is an upper bound on the hitting number of the scramble. This applies to arbitrary, possibly disconnected, cells.

## 2. An order-k scramble

Let F consist of all connected nonempty vertex sets meeting each A_i. Equivalently, no egg lies wholly inside any S_i.

Suppose fewer than k vertices H hit F. Every connected component of G-H misses at least one A_i, since otherwise the entire component would be an egg disjoint from H. Remnants of each nonempty bag are connected. Assign each surviving bag x={i,j} the same label as the component containing it, choosing a label in {1,2,3,4} whose star contains the entire component; that label is necessarily one of i,j. Assign each fully deleted bag an arbitrary label in its two-element set. All interbag edges between differently labeled bags must meet H.

Such an assignment is an orientation of K4: direct each pair towards its chosen endpoint. For indegrees d_1,...,d_4, the number of Q edges between equally labeled bags is sum_i binom(d_i,2), at most 4. To see the bound, if some indegree equals 3 then the remaining three sum to 3, are at most 2, and contribute at most one; otherwise each contributes at most one and at most three indegrees are 2. A transitive tournament attains 4. Thus at least 8 of the 12 Q edges cross the label partition.

No cycle triangle A_i can be wholly in one label class, because its three pair labels have empty common intersection. Hence all four cycle triangles are split. Applying (1) gives

    |H| >= 8r+12s=k,

a contradiction. The hitting number is at least k; a transitive assignment gives a hitter of exactly k, because all its label classes are subsets of stars, and its crossing ports meet all eggs. Thus h(F)=k.

For the egg-cut bound, any cut of capacity less than k is a quotient cut. After taking a smaller side U by number of bags, the possible sizes are 1,2,3. Write w=r+2s. Its cut capacity is w(4|U|-2e_Q(U)). The cheapest possibilities are a singleton (4w), adjacent pair (6w), and triangle (6w); all other possibilities have capacity at least 8w. Here

    6w=6r+12s<k<8r+16s=8w.

A singleton or adjacent pair is a subset of a star. Each triangle is a star or a cycle triangle, and complementation exchanges these two types. Thus every cheap cut has a side contained in some S_i, which contains no egg of F. No cheap cut separates two whole eggs, and F has order k.

## 3. Every maximum orientation is forced

For any scramble of order at least k, a cheap cut has a unique allowed shore containing a whole egg. Indeed, if neither shore contains an egg then every egg crosses the cut, and picking one endpoint per crossing occurrence gives a hitter of size <k. If both do, the egg-cut number is <k. Every egg must meet the allowed shore. We call its opposite shore forbidden.

Every singleton bag is forbidden: the cut is cheap and the bag has only m=k/2 vertices, so if allowed the whole bag would be a hitting set of size <k.

Next, **every adjacent pair P of bags is forbidden**. Suppose instead it is allowed. The complementary four-bag shore is forbidden, and each individual bag in P is forbidden by the preceding argument. These three sets partition the graph. The quotient partition has e(P')=7 intercell edges (the 6 edges leaving the pair and its one internal edge). Exactly three cycle triangles meet P, since the two bags each belong to two cycle triangles and share one. Precisely these three triangles are split by P'. Its charge is 7r+9s<k. Equation (1) would give a hitting set smaller than k, impossible. This argument is needed: the adjacent pair itself has k vertices, so small-shore cardinality alone does not force its orientation.

Finally, **each A_i must be allowed**. If A_i were forbidden, partition its complement S_i into one adjacent pair and one singleton bag. Both are already forced forbidden, so all three partition cells would be forbidden. This partition has 8 intercell Q edges (6 leaving the triangle and 2 splitting its complement). The triangle A_i is unsplit, and the other three cycle triangles are split (they meet A_i in one bag and also have bags outside it). Its charge is 8r+9s<k. Again a contradiction.

All cheap cuts are exactly the types described in Section 2; their orientations are now uniquely determined. Since each original vertex belongs to exactly two of the four allowed A_i and exactly two complements S_i, every signed real weight function w on vertices satisfies

    sum_{i=1}^4 [w(A_i)-w(S_i)] = 0.

A signed decider would make all four summands strictly positive, impossible. Thus there is no weightable order-k scramble, regardless of which scramble is chosen.

## 4. Exact maximum order

Suppose an order-(k+1) scramble exists. Singleton and adjacent-pair cuts are cheap and their shores have at most k vertices, so these shores are forbidden. For any one complementary star/cycle triangle cut, take its forbidden shore and split the opposite triangle into an adjacent pair and a singleton. This is a partition into three forbidden cells, with eight intercell Q edges and at most four split cycle triangles. Its charge is at most 8r+12s=k<k+1. This contradicts the hitting requirement. Together with Section 2, sn(G)=k.

## 5. Simple graphs

Replace each parallel intrabag edge occurrence by a separate length-two path with a fresh subdivision vertex. The resulting graph is simple. Keep the subdivision vertices in their corresponding bags when taking the designated quotient cuts.

Here is a direct proof that the obstruction persists, without relying on preservation of all scramble orientations by subdivision. An order-at-least-k scramble contains no egg consisting solely of subdivision vertices: such a connected egg would be a singleton of degree two, and its cheap singleton cut would force every egg to meet it, contradicting h>=k. Furthermore every egg meeting a bag meets some original port of that bag; a connected set containing a subdivision vertex and any other vertex must contain a port adjacent to that subdivider. Hence a singleton-bag shore cannot be allowed, because its m original ports would be a hitting set. All subsequent forced-partition arguments use only interbag crossing edges and therefore work unchanged, both at k and at k+1 (at k+1 an adjacent-pair allowed shore would be hit by its k original ports).

For the lower bound define F' as all connected sets meeting original ports in each of the four A_i. After fewer than k vertex deletions, all surviving original ports within a bag are connected, because each pair has k internally vertex-disjoint length-two paths. The star-label charge proof still applies: components containing original ports must miss some A_i if H hits F'; deletion of a subdivision vertex destroys no interbag link. Any cheap cut keeps all original ports of each bag together (the k paths would otherwise contribute at least k crossings), and its projected quotient cut has no greater capacity. As before one projected shore is contained in a star, or is empty; it contains no egg of F'. Thus sn>=k. The upper bound from the designated partitions gives sn=k. The four forced A_i include all subdivision vertices of their bags and still have the same balanced membership identity. No maximum-order scramble has a signed decider.

## 6. Exact finite check and significance

[Standalone exact JS checker](forced-nonweightable-check-agent9.js) enumerates all 203 set partitions of the six quotient vertices, calculates their charges, and exhausts every orientation not already excluded by small-shore cardinality. For each of (r,s)=(1,1),(1,2),(2,1),(2,3), it tests all 65,536 remaining orientations at k, finds exactly one feasible orientation, and tests all 16 remaining orientations at k+1, finding none. At k there are 51 partitions of charge <k; at k+1 there are 75. This verifies the finite quotient claims directly; Sections 1–5 prove the infinite family.

The counterexample improves on the arbitrary-orientation obstruction: choosing a different maximum scramble cannot repair weighted representability. In particular a general decision algorithm based on existence of a single signed vertex-weight orientation is not correct. There may still exist other bounded-complexity existential certificates; the theorem does not establish parameterized hardness or decide Q6.4. The construction is an adaptation of Agent 43's octahedral example; the independent shared-port cycle gadgets and forced-orientation charge arguments are new here. Priority beyond the repository remains to be assessed.
