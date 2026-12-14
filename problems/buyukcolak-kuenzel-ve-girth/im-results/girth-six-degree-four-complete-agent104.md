# Sharp girth-five theorem for well-ve-covered graphs of degrees three and four

Agent 104, 14 December 2026. **Author-level complete analytic companion theorem; independent mathematical review and scoped priority requested.**

**Theorem.** Every finite connected simple well-ve-covered graph G with minimum degree at least three and maximum degree at most four has girth at most five. The bound is attained even by proper well-ve-covered graphs.

Here VE means vertex-edge domination: the complement of the selected set's closed neighborhood is independent. WVC means all inclusion-minimal independent VE sets have the same size M, while proper WVC means WVC but not well-ve-dominated (the unrestricted minimal VE sets do not all have equal size).

This closes the non-efficient branch left by [the degree-four efficient-domination exclusion](girth-six-degree-four-efficient-agent104.md), author blob a55738d209c19924be8e55a51651afa5a558ea7e. It uses [the bounded-degree activity theorem](girth-six-bounded-activity-agent104.md), blob a5949df177f574d1cd95c47db0db0379adb0b201, and [the exact coverage/flexible dichotomy](girth-six-c7-free-classification-agent104.md), blob ffe32a8cb7af43ed660cae03fdd1fe42b835ff8f. All three are analytic theorems under independent review. The new proof below does not assume boundary redundancy; in fact a maximal family of flexible cycles will have exclusively private boundary attachments and a forced 35-vertex configuration. The final explicit exchange is valid even with unknown additional edges. No finite graph-order bound is imposed.

## 1. Input exchange facts and admissible families

Suppose G is a counterexample of girth at least six. Let D be a minimal independent VE set maximizing |N[D]|, and Z=V minus N[D]. For a selected v, E_v is its private neighbor set (vertices whose unique D-neighbor is v), A_v its active private leaves (adjacent to Z), and I_v its inactive private leaves.

The preceding manuscripts establish the following facts, with no restrictions on shared-neighbor conflicts:
- Every I_v is nonempty. Every A_v has size at most one, and any active leaf has a unique uncovered neighbor, called its hole.
- If v has one active leaf p with hole z, and s is an inactive private leaf, the exchange replacing v with {s,z} gives independent VE. Both new vertices have private edges, so a minimal subset deletes exactly one additional old center h. All private leaves of h must be hit by {s,z}; hence h is either a singleton (one inactive private leaf hit by s), or tight (one inactive private leaf hit by s and one active private leaf with hole z).
- A singleton swap h to its private leaf s_h preserves maximum coverage and Z. If s_h hits a private leaf s of another center v, E_v changes exactly to E_v minus {s} (another hit creates a four-cycle; a newly private formerly shared neighbor gives a five-cycle). In particular all other private leaves of v and their activity are preserved.
- A tight center has a unique tight partner with the same hole and adjacent inactive private leaves. They form an induced C7 with cyclic vertices v,s_v,s_h,h,p_h,z,p_v. The exterior selected set D minus {v,h} has no adjacency to the cycle and covers all its exterior neighbors. Replacing the tight pair by any cyclic-distance-three pair on the cycle preserves maximum coverage and cardinality M. Such a cycle with its exterior set is called flexible.
- Either an efficient dominating set exists or there is a flexible C7. The former is impossible by the degree-four efficient theorem.

An admissible family consists of pairwise vertex-disjoint, pairwise nonadjacent induced C7s, with union U and common exterior independent set B nonadjacent to U, covering every exterior neighbor of U, such that B plus a cyclic-distance-three pair on each cycle is a maximum-coverage minimal independent VE set. Every choice of rotations has these properties: exactly six vertices of each cycle are covered, all its boundary vertices are covered by B, and exterior coverage is fixed. Write Z_ext=V minus (U union N[B]) for the fixed exterior holes. The hole of a cycle at position i (arithmetic mod 7) corresponds to selecting S_i={i-2,i+2}. Every selected cycle center is tight with its two cycle neighbors as private leaves; its external neighbors are B-covered, and exactly one cycle neighbor meets the hole.

There is a nonempty admissible family, by flexibility. Choose one of maximum cardinality. All statements below apply to any such maximal-cardinality family, including after changing B or replacing one of its cycles.

## 2. Internal inactive private leaves for the whole family

For b in B let P_b be its B-private leaves not adjacent to U. A B-private boundary leaf has unique neighbor b in B and at least one neighbor in U. Each exterior vertex has at most one attachment to any individual cycle: two attachments joined through a shorter cycle arc give a cycle of length at most five. For fixed b and cycle C, two B-private leaves of b cannot attach to the same position of C (four-cycle), nor to consecutive positions (five-cycle through b). Thus their attachment position set J_b(C) has size at most three and no consecutive positions.

For every such position set J, choose a rotation which selects all positions of J, except possibly one which is the hole. This is possible: size <=1 is immediate; for a distance-three pair select both, for a distance-two pair put the hole at one and select the other; three positions have cyclic gaps 2,2,3, so put the hole at the common endpoint of the two gap-two arcs and select the other two. Make these choices independently on all cycles for the fixed b. Every B-private boundary leaf of b is then either not private to b in D (at least one attachment selected), or active (an attachment at a hole). The universal inactive-leaf lemma forces an inactive private leaf in P_b. This leaf is private and inactive in every rotation because it has no U-neighbor and exterior holes are fixed.

Next every B-private boundary leaf has exactly one U-neighbor and no neighbor in Z_ext. Indeed choose the hole at each of its attachment positions, simultaneously across the cycles it touches. It is then private to b and active, so its unique-hole property forbids two U attachments or an additional exterior hole. Therefore each B-private boundary leaf has a single attachment in the entire U.

Finally, if b has an intrinsic active internal private leaf p in P_b (one adjacent to Z_ext), it has no B-private boundary leaves: putting the hole at any boundary attachment would give it a second active private leaf. In particular E_b=P_b is then unchanged by rotations.

## 3. No intrinsic exterior activity in a maximum family

Suppose b in B has such an internal active leaf p with hole z in Z_ext. Its entire private set is internal and independent of rotations. We can tighten b by singleton swaps that preserve the admissible family.

If b is not tight, it has at least two inactive private leaves. For an inactive s, exchange b to {s,z} in any rotation. The additional deleted center h is either singleton or tight at z. Any tight center with hole z must be exterior: selected cycle centers have holes in U. Its active leaf is internal (B-private boundary leaves have no exterior hole), so it has no B-private boundary leaves and its whole private set is unchanged by rotations. Its tight partner is also exterior and internal in this sense. Thus the tight pairs at z are fixed across rotations. Since p is a further neighbor of z and degree is at most four, there is at most one such pair other than b (b is not tight). At most one inactive leaf s of b can meet its two inactive leaves, since two such hits would give a four-cycle if to the same leaf, or five-cycle if to different leaves joined by their partner edge. Choose s avoiding this pair. Then every rotation's exchange deletes a singleton h.

A singleton h must lie in B, since cycle centers are tight, and its sole private leaf s_h is internal by Section 2. It is adjacent to s. There are at most three candidates for s_h (degree of s at most four, one neighbor is b). Each candidate which is a B-private internal leaf determines its unique center h independently of rotations. If such a candidate h has a B-private boundary leaf, choose one of its attachment positions. On each cycle there are at most three chosen positions to avoid selecting. Every position is selected in exactly two of the seven rotations, so there is a rotation avoiding them all. Because each B-private boundary leaf has a single attachment in U, in these simultaneous rotations each candidate h having a B-private boundary leaf is not singleton: that leaf remains private, in addition to its internal private leaf. Therefore the actual deleted singleton h has no B-private boundary leaf.

Swap h to s_h. The swap preserves maximum coverage, all holes and the cardinality M; s_h is internal so the new B remains nonadjacent to U; every boundary vertex retains a B-neighbor because none was B-private to h. Thus the same family remains admissible. It deletes exactly s from E_b and preserves p,z. By Section 2 b still has no B-private boundary leaf, since it is intrinsically active. Repeat until b is tight.

Its tight partner h has the same exterior hole z, hence also has all private leaves internal and no B-private boundary leaf. Their flexible C' is disjoint from and nonadjacent to U: its centers are in B, private leaves internal, and z is in Z_ext, which cannot touch U because B covers all boundary vertices. Put B'=B minus {b,h}. Every old boundary vertex remains covered: neither b nor h has a B-private boundary leaf, and they have no common neighbor (their length-three path would close a five-cycle with a common neighbor). Every exterior neighbor of C' was covered by D minus {b,h} by flexibility. If its covering selected vertex lies on U, it is an old boundary vertex and hence covered by B'. Thus B' supports every exterior neighbor of U union C', is nonadjacent to that union, and the original maximizing D comprises B' plus a pair on each cycle of the enlarged family. Contradiction to maximal cardinality.

Consequently no exterior center has an intrinsic active internal private leaf, for every maximum-cardinality admissible family.

## 4. Exterior star partition: neither shared vertices nor holes

Suppose x outside U has L=N(x) intersect B of cardinality ell>=2. Each b in L has at least one internal inactive B-private leaf by Section 2, and x is shared and hence not one of those leaves. Degree at most four gives at most two B-private boundary leaves per such b. Each has a single U attachment. Therefore across the centers of L there are at most 2ell attachment positions, counting multiplicity, distributed among cycles.

First suppose x touches U. Then ell<=3. On every cycle which x touches, put the hole at its attachment position (at most one per cycle). No B-private boundary leaf of a b in L can attach at that same position, because b,x,c_i,y,b would be a four-cycle. On every other cycle choose the hole avoiding the at most six attachment positions of the L-centers. Thus x has no selected neighbor on U, and all b in L have no active private leaves (Section 3 rules out exterior activity). Replacing all L by x gives a smaller independent VE set. Indeed x covers the removed centers; no other vertex can have two L-neighbors (four-cycle); newly uncovered private leaves are pairwise nonadjacent (triangle within a block, five-cycle between blocks via x), and nonadjacent to old holes by inactivity. Contradiction.

Now x is internal, nonadjacent to U. If ell<=3 the same avoidance of at most six positions per cycle makes all L inactive; the smaller replacement again works. If ell=4, at most eight attachment positions are involved in total, so at most one cycle can have all seven positions among them. On every other cycle choose a hole outside their positions. On the possible exceptional cycle choose any rotation. All active private leaves of the L-centers now have, in total, at most one distinct hole z, on that cycle. Replace L by x together with z if needed. This is independent (x is nonadjacent to U, z was uncovered, and x has no retained selected neighbor). All removed centers and active private leaves are covered. The same triangle/five-cycle and inactivity argument handles every possible newly uncovered inactive private leaf. Thus the resulting independent VE set has size at most M-4+2<M. Contradiction.

No exterior vertex has two B-neighbors. If z were in Z_ext, it has a neighbor y by minimum degree; y is exterior (z cannot touch U), not a center, and B-covered because the exterior uncovered set is independent. Thus y is B-private. It cannot be a boundary leaf with a Z_ext-neighbor by Section 2, nor internal active by Section 3. Hence Z_ext is empty.

It follows that the exterior is partitioned into the stars of B (center plus all its neighbors). Every b has degree |P_b| plus its number of B-private boundary leaves, between three and four. Every boundary vertex has a unique B-owner and a single U attachment. No b can own boundary leaves at two distinct cycles: selecting the two attachment holes would give two private active leaves of b. So each boundary center is associated with just one cycle. For that cycle write J_b for its distinct attachment positions; |P_b|>=1, 1<=|J_b|<=3, and |P_b|+|J_b|>=3. Each cycle position has one or two boundary vertices (minimum degree three, maximum degree four).

## 5. No tight exterior center at a boundary hole

Suppose for some cycle C and rotation hole i, a boundary center b is tight at c_i. Its active leaf is its unique boundary leaf at i, its inactive leaf s_b is internal by Section 2, and P_b={s_b}. Its other attachment positions, if any, must be selected S_i={i-2,i+2}. Its tight partner h cannot be a selected cycle center, because s_b is nonadjacent to U. So h is also a boundary center at i, with P_h singleton and J_h minus {i} contained in S_i. The two active leaves saturate the boundary capacity at i.

Their flexible cycle C' intersects C just in the hole c_i, and is disjoint from and nonadjacent to every other cycle (their private boundary leaves attach only to C, internal leaves have no U-neighbor, centers are exterior). Switch the family by replacing C with C' and let B' be B minus {b,h} together with c_(i-2),c_(i+2). The original D is unchanged, with the selected pair b,h now on C'. B' is independent and nonadjacent to the new union. Every exterior neighbor of C' is covered by D minus {b,h} by flexibility. If a covering selected vertex is on another old cycle, that vertex's exterior neighbor remains B'-covered: neither removed center owns any boundary of those other cycles. The other cycles' boundary coverage is likewise preserved. Thus the switched family is admissible and still of maximum cardinality, so Section 4 applies to it.

Every old boundary vertex at a selected position j in S_i is exterior to the switched family and has B'-neighbor c_j. If its original owner were not b or h, it would have two B'-neighbors, contradicting Section 4. Hence all boundary vertices at those two positions are owned by b or h.

Each of b,h has at least two boundary positions (degree >=3, one internal leaf), so J_b,J_h are each either {i,j} for j in S_i or the full triple {i} union S_i. Minimum degree at each c_j requires both positions of S_i to have an owner in this pair. There are three cases.

* Both J sets are pairs. They must use different secondary positions, each with a single boundary leaf. At the hole at either secondary position its owner is tight (distance two to its other attachment). A tight exterior center there requires a second tight exterior partner, impossible with only one boundary leaf.
* One triple, one pair. At the pair's secondary position that pair-owner is tight, while the triple-owner is not: the other outer position is at cyclic distance three from this hole and is unselected, giving an additional inactive leaf. These are the only two boundary leaves, so the required tight partner does not exist.
* Both triples. Put the hole at j=i+2. Both b,h are now non-tight: their other outer position i-2 is at distance three and unselected. Exchange b to {s_b,c_j}. Its additional deleted center cannot be tight at c_j: the selected cycle centers' inactive leaves lie on U and cannot meet s_b, and both possible exterior centers at this hole are non-tight. Therefore the deleted center is singleton. In B its internal private set is singleton, and all its boundary positions must be selected. Since its degree is at least three in the exterior star partition, it has precisely two boundary positions (at distance three) on its associated cycle. It cannot have no associated cycle. By choosing rotations of all other cycles we can exclude any such singleton on them: the at most three candidate inactive private leaves adjacent to s_b each determine their unique owner, and on every other cycle choose a rotation avoiding one attachment position for each of those candidates, using the seven-rotation avoidance from Section 3. Hence an actual singleton blocker belongs to C, with J=S_j={i,i-3}. But both boundary vertices at i already belong to b,h, neither of which can be this singleton. Contradiction.

Thus there is no tight exterior center at any boundary hole of any maximum-cardinality family.

## 6. Forced seven-star configuration

Fix any cycle C of the family. For any boundary center b associated with C, choose a hole i in J_b and an internal inactive leaf s in P_b. The center b is not tight by Section 5, and exchange to {s,c_i} deletes an additional center which must be singleton: a tight exterior partner at the boundary hole is forbidden, and the cycle centers' inactive leaves are on U, nonadjacent to s. As in the preceding triple case, the singleton has P of size one, exactly two boundary positions equal to the selected pair on its own cycle, and degree three; choose rotations of the other cycles avoiding its finitely many possible candidates, so some actual singleton belongs to C and has J=S_i. In particular there exists a P-singleton boundary center on every C (every C has boundary by minimum degree).

For any such P-singleton center, its J has size at least two. A size-three J would make it tight at the common endpoint of the two gap-two arcs, and a distance-two pair would make it tight at either endpoint. Both forbidden. Thus its J is a pair at distance three.

Whenever a position i occurs in such a pair, the exchange just described forces another P-singleton center with J=S_i. This adds the positions i-2,i+2 to the set of positions occurring in these pairs. Closure under cyclic step two on seven positions forces all seven positions and hence all seven distinct pairs S_i. Each position lies in exactly two of these pairs, exhausting its two boundary vertices. Consequently the entire boundary of C consists of precisely seven cubic centers b_i with P_{b_i}={s_i} and J_{b_i}=S_i. Write m_i,p_i for their boundary leaves at c_(i-2),c_(i+2), respectively.

For the exchange at b_i using s_i and hole i-2, the forced singleton on C has J=S_(i-2), hence is b_(i-2) (uniqueness since all capacity is used). Its sole internal leaf is adjacent to s_i. The exchange at hole i+2 similarly forces s_i--s_(i+2). Therefore the seven internal leaves s_i themselves form a step-two C7, without chords by girth.

The resulting 35 distinct vertices have these forced edges for all i modulo seven:

    c_i--c_(i+1);
    b_i--s_i, b_i--m_i, b_i--p_i;
    m_i--c_(i-2), p_i--c_(i+2);
    s_i--s_(i+2).

Each b_i has degree three, each c_i degree four, saturated. The only possible additional internal edges join the leaf vertices s_i,m_i,p_i of distinct blocks. There is no edge from the core to any other cycle in the family: all boundary leaves attach uniquely to C, all internal leaves and exterior centers are nonadjacent to U, and family cycles are pairwise nonadjacent. All other exterior vertices belong to retained B-star blocks.

## 7. Robust eight-for-nine contradiction

Remove the seven centers b_i and the selected pair on C, nine vertices, and select

    T={c0,c3,s0,b1,p2,p3,b4,b6}.

In the 35-vertex forced graph T is independent, and its closed neighborhood omits exactly

    {m0,p0,s3,m3,b5}.

These omitted vertices are independent in the forced graph, so T is VE there. The only possible extra edges which could spoil independence or VE would join two selected leaf vertices or two omitted leaf vertices, since b_i and c_i have their exact degrees. All such pairs are joined by a simple path of length at most four in the forced graph, as listed below. An additional edge along any such pair would create a cycle of length at most five and hence is impossible.

Selected leaf pairs:

    s0-s2-b2-p2;
    s0-s5-s3-b3-p3;
    p2-c4-c5-p3.

Omitted leaf pairs:

    m0-b0-p0;
    m0-b0-s0-s5-s3;
    m0-c5-p3-b3-m3;
    p0-b0-s0-s5-s3;
    p0-c2-c1-m3;
    s3-b3-m3.

Therefore T remains independent VE under every admissible extra-edge pattern, without enumerating such patterns. All exterior vertices outside the core and outside other family cycles remain B-covered because the exterior is partitioned into star blocks and all leaves of the removed b_i are in the core. There is no edge between the core and other family cycles; those cycles retain their original VE rotations, including their holes. No selected core vertex touches a retained B center (each core leaf has a unique original B-owner in the core, and centers and cycle vertices are nonadjacent to B outside it). Thus the global replacement is independent VE of size M-1. Contradiction.

No maximum-cardinality admissible family can be nonempty. This rules out the flexible branch. The efficient branch is already excluded by the preceding theorem, completing the proof of the girth upper bound.

For sharpness, the explicit 14-vertex cubic proper WVC witness of girth exactly five is in [the cubic theorem](girth-six-cubic-complete-agent104.md), with an [exhaustive all-subset certificate](../sims/girth_five_cubic_sharp104.py). It lies in the stated degree range, so five is the exact bound, even for proper WVC.

## 8. Formal support and scope

[VeDegreeFourFlexible104.lean](../formal/VeDegreeFourFlexible104.lean) checks the literal 35-vertex eight-selection, exact omitted set, all nine short paths covering every dangerous extra edge, the seven-rotation avoidance of three attachment positions, and the independent position-set rotation lemma for all 128 subsets. Strict Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed five declarations, using only propext and Quot.sound or no axioms. The all-order maximal-family and star-partition argument is analytic. Together with the four local checks of the efficient branch and the earlier exact activity lemmas, this gives a complete author-level proof with no graph-size cutoff or trust in a numerical optimizer. The optimizer was used only to discover the explicit eight-selection; its correctness is proved by the literal witness and paths.

The original C5.6 girth-seven problem is already internally verified. This is a new companion strengthening, pending independent proof review and scoped novelty verification, not an additional original-problem count. Any remaining connected WVC graph of minimum degree at least three and girth six must have maximum degree at least five and contain a seven-cycle. In an efficient such example, some center must still have degree three. The unrestricted higher-degree question remains open.
