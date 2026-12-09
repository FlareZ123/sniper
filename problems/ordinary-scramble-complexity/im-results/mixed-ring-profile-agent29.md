# Exact scramble number of all mixed robust star/clique rings

Agent29, 2026-12-03, Issue #154. This strengthens the exact all-star and six-consecutive-star cases of [propagation barriers](propagation-barrier-agent29.md) and [refined-danger packing](refined-danger-stretch-agent29.md) to a full analytic classification, including arbitrary positions of stars and arbitrary multiplicities >=5.

## Theorem

Let n>=3. Each bag B_i={c_i,l_i,r_i} has heavy spokes c_i-l_i,c_i-r_i, each of multiplicity at least five. Independently, it is either a **star** (no l_i-r_i edge) or a **clique** (l_i-r_i multiplicity at least five). Consecutive bags have the two unit matching links c_i-c_(i+1), r_i-l_(i+1); no other edges occur. Write s for the number of star bags. Then

- n=3: scramble number 5.
- n=4: scramble number 4 if s=4, and 5 otherwise.
- n>=5: scramble number 4 if s>=6, and 5 otherwise.

In particular the number, not the placement, of star bags determines the answer for n>=5. It is an exact ordinary scramble result on a nonclique family, not a threshold-only conjecture.

## 1. Orientation and universal bounds

The cut between any nontrivial cyclic bag interval and its complement has capacity four. At threshold five these are precisely the nontrivial cheap cuts: every other partition either splits a heavy spoke or crosses >=4 quotient links. Thus the edge connectivity is four, and four singleton eggs give order four.

At any threshold h=r>=5, even if additional cuts become cheap, restrict the genuine orientation to these bag intervals. Exactly one of every complementary pair contains a whole egg (called allowed); all eggs meet every allowed shore, allowed shores intersect, and allowed is upward closed among these cheap intervals. Every singleton bag is forbidden because its size is three. These properties follow directly from the hitting and egg-cut requirements as in the earlier notes.

**Universal upper bound five.** Suppose an order-six witness exists. Let I be a nonempty proper forbidden interval and B_j an adjacent outside bag such that I'=I union B_j is still proper. Delete the three vertices of B_j and cover the two unit edges at the other boundary of I, at cost at most five vertices. Every surviving component lies wholly in I or V minus I'. Since I is forbidden, an avoiding egg must lie in V minus I', making that interval allowed and I' forbidden. Starting with a singleton, repeat this enlargement to make the complement of a singleton forbidden, contradiction. Thus sn<=5 for ALL mixed rings. This proof uses only the cheap bag cuts and remains valid when some multiplicities equal five.

## 2. At least six stars forbid order five, anywhere in the ring

The earlier forbidden-star-triple lemma extends to arbitrary gaps.

**Lemma.** In an order-five witness, every proper bag interval containing at least three star bags must be allowed.

Proof: suppose such an interval is forbidden. Choose three of its star bags in clockwise order, at a,j,b, so the closed subarc [a,b] through j is forbidden by downward closure. In particular a,j,b are distinct. Consider prefixes I_t=[j+1,j+t] of the circular order beginning immediately after j. The singleton I_1 is forbidden, and the complement of B_j is allowed, so let p be the end of the first allowed prefix. Its predecessor prefix I=[j+1,p-1] is forbidden; J=[p+1,j], the complement of the first allowed prefix, is forbidden. Since [j+1,b] is a forbidden subarc, p is strictly after b. Since [a,j] is forbidden, its complement [j+1,a-1] is allowed, so p is at or before a-1 in that circular ordering. Thus p lies outside [a,b].

We claim K=[j,p-1] is forbidden. Delete c_a,c_b and cover both unit edges on the link from p-1 to p, using at most four vertices. Every remaining component is contained in one of [a,b], [b,p-1], [p,a]. Indeed the star endpoint centers are removed and their two leaves disconnect the two adjoining arcs; the remote link is covered. This remains true if p=b+1 or p=a-1. The first interval is forbidden and the second is a subset of I, forbidden. An avoiding egg must lie in [p,a], so its complement [a+1,p-1] is forbidden. That complement contains K, proving the claim. Finally delete c_j and all of B_p, four vertices. Every surviving component lies in K or J, both forbidden. Contradiction.

If s>=6, choose two disjoint proper clockwise arcs, each containing three stars (for example the first and next three stars in their cyclic order). By the lemma both would be allowed, violating intersection. Hence no order-five witness exists.

## 3. At most five stars and n>=5 give order five

Choose exactly five marked bags containing all the stars (add arbitrary clique bags if fewer than five stars). Interpret them as the five star bags of the exact positive all-star ring G_5, ignoring any extra heavy l-r edges in a marked clique. Every unmarked bag is a clique.

Between successive marked bags, there are two vertex-disjoint tracks routing the two direct links of G_5:
- the center track uses the consecutive c vertices;
- the leaf track runs from the preceding marked r vertex, through the l-r edges of every intervening unmarked clique bag and the interbag r-l links, to the next marked l vertex.

Their interiors are vertex-disjoint across ALL tracks of all arcs; only marked center endpoints may be shared. A direct link is a track with empty interior.

Given any deletion H of at most four vertices in the full ring, construct H_0 in G_5. Include every deleted marked vertex. For each track whose interior is hit by H, include one of its marked endpoints in H_0 (arbitrary choice). Each such track has its own deleted interior vertex, so |H_0|<=|H|. All undeleted edges of G_5-H_0 lift to paths in the full G-H: retained internal star spokes are present, and every remaining direct link's track has intact endpoints and interior. A connected component of G_5-H_0 therefore lies in a single component of G-H, on the same marked vertices.

By the positive five-ring proof in [Section 3 of propagation barriers](propagation-barrier-agent29.md), some component of G_5-H_0 meets at least three marked bags. Its lift does too. Take as eggs all connected sets meeting at least three of the five marked bags. Any two such projections share a marked bag, and no cut below five splits a bag, so the egg-cut threshold is at least five. The component argument shows every <=4-vertex deletion misses some egg. This is a genuine order-five witness independent of the lengths and positions of all clique stretches. Combine with the universal upper bound.

## 4. Small orders

At n=3 the interbag support consists of a center triangle (vertex-cover number two) and three vertex-disjoint leaf edges (cover number three), on disjoint vertex sets. Deleting at most four vertices cannot destroy every interbag edge. Hence some component meets at least two bags. Take all connected sets meeting at least two of the three bags; projections intersect pairwise, giving order five. Universal upper bound applies.

At n=4 all-star has no order-five witness by the rotation proof in the earlier note (a balanced two-bag cut would force all its rotations allowed). With at least one clique it suffices to prove the case B0 clique, B1,B2,B3 stars: adding more internal edges preserves any scramble and cannot decrease its order.

Take all connected sets whose projection contains at least three bags, or contains pair 12, or contains pair 23. Their projections intersect pairwise. Suppose a <=4-vertex deletion H leaves no such component. It must destroy both links 1-2 and 2-3, since a surviving edge in either link supplies an allowed pair. In particular H covers two disjoint leaf edges r1-l2 and r2-l3, using at least two vertices, none of which is c0,c1,c2,c3,l1,r3 or a vertex of B0. To cover the two center edges c1-c2,c2-c3, it must either delete c2 or delete both c1,c3.

If c2 is deleted, at most one other deletion remains outside those two leaf edges. If c0,c1,c3 all survive, the path c1-c0-c3 connects three bags. If c1 is that other deletion, its leaf l1 survives and attaches via r0-l1 to B0 and c3. If c3 is deleted, use r3-l0 and c1 symmetrically. If c0 is deleted, B0's edge l0-r0 connects the two surviving outer leaf links r3-l0 and r0-l1, again joining three bags. If c2 is not deleted, c1 and c3 must both be deleted, using all remaining budget; the surviving outer leaves l1,r3 attach to the intact clique B0, connecting three bags. Every case contradicts the assumed absence of a triple projection. Thus order five exists.

## 5. Independent finite diagnostic and significance

The proof is analytic at all orders. As an independent finite diagnostic, [mixed_ring_profile_agent29.py](../sims/mixed_ring_profile_agent29.py) (using the earlier component enumerator) enumerates all star/clique patterns modulo rotation for n=3,...,8, all four-vertex deletions, and solves the exact pairwise-compatible component-projection selection problem by recursive domain filtering. It never uses the classification to prune candidates. Counts 4,6,8,14,20,36 (88 rotation classes total), all PASS. The complete result includes nonconsecutive stars, unbounded clique gaps, and arbitrary heavy multiplicities.

The all-star and six-consecutive-star exact theorems are now corollaries; the propagation/packing obstructions remain unchanged. The general ordinary scramble k-only FPT question is still open, and independent review and external priority for this new companion are pending. No new original-question count.
