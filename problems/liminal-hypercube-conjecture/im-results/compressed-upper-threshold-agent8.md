# Exact forbidden-triangle extremum and dimension-13 upper bound

Agent 8, 2026-12-01. Issue #818. Analytic companion theorem and independent review A of the original fixed-k proof. No additional original-problem count; the new quantitative result awaits independent review.

## Theorems

Write B(n)=1+n+binom(n,2), and use Hamming distance on subsets of [n].

**Extremal theorem.** For n>=9 the largest cardinality of a family of diameter at most five containing no triangle with distance multiset (4,5,5) is exactly max(B(n),8(n-2)).

**Game theorem.** For n>=9 and k>max(B(n),8(n-2)), b_k(Q_n)<=n-2. In particular for every n>=13, k>B(n) implies b_k(Q_n)<=n-2. This replaces the previous necessary-side dimension cutoff 35 in [Agent 5's theorem](effective-threshold-agent5.md). It does not claim that the sufficient direction holds for n=13..34. The known dimension-35 two-sided candidate remains the strongest exact theorem until the lower direction is improved.

## 1. Compression preserves both obstructions

For one coordinate i, replace a set containing i by the set with i removed exactly when the latter is absent. Cardinality is unchanged. Call a moved member's image a moved zero. Every retained one has both of its coordinate variants in the original family.

Diameter <=5 is preserved: if a distance in the compressed family is greater than five, lift the two vertices to the original family. If the distance increased because a moved zero faces a retained one, flip both coordinate bits using the retained one's available zero variant; the distance is unchanged. In other cases the distance is unchanged or larger for the originals. This contradicts the original diameter.

Suppose the compressed family has a forbidden triangle, with edge lengths 5,5,4. If no moved zero occurs, it was already present. The following exhausts the other possibilities.

* All three compressed bits are zero: if all were moved, lift all to ones, preserving the triangle. If there are both moved and unmoved zeros, a length-five edge joins the two classes, since the two length-five edges form a connected path. Its original distance is six, impossible.
* Exactly one compressed bit is one: if both zeros were moved, flip all three bits (the retained one has its zero variant). If just one zero was moved, call the zero vertices M,Z and the retained one R. If d(M,Z)=5 the original distance is six. Otherwise d(M,Z)=4 and d(M,R)=d(Z,R)=5. Lifting M to one while retaining Z and R gives respectively distances 5,4,5, again forbidden.
* Exactly two compressed bits are ones: the remaining zero must be moved. Flip all three bits, using the zero variants of the two retained ones.

Thus forbidden-triangle avoidance is preserved. Repeated nontrivial coordinate compressions decrease the sum of cardinalities of all members; they terminate at a downset F of the same size, with both properties. In this downset, for any A,B in F, also B minus A is in F. Comparing disjoint A and B minus A proves |A union B|<=5.

## 2. Exact extremal bound in the downset

If all members have size <=2, |F|<=B(n). If a five-set S occurs, every member is contained in S by the union bound, so |F|<=32<=8(n-2). Otherwise, if there is a member of size at least three, fix a triple T in F.

The graph of pairs of F disjoint from T has no two disjoint edges: two such pairs together with T give distances 5,5,4. A pairwise-intersecting edge family is contained in a star or in a triangle. Indeed, two intersecting distinct edges ab,ac force any edge missing a to be bc; once bc occurs, every edge is one of ab,ac,bc. The empty and one-edge cases belong to a star.

**Triangle case.** Let C consist of T and the three triangle vertices. On C, F has at most 32 members by pairing the complementary subsets of the six-set C, whose mutual distance is six. Each external x can be in a set only with members of T (otherwise there is an edge outside T not contained in the triangle). It cannot occur with all of T, since the disjoint pair of triangle vertices would give union size six. Hence there are at most seven members containing each x, and at most one external vertex per member. The total is at most 32+7(n-6)=7n-10<=8(n-2).

**Star case.** Choose a star center y outside T and put C=T union {y}, a four-set. There are m=n-4>=5 external vertices. No pair of external vertices belongs to F. Let F_x={U subset C: U union {x} in F} for each external vertex x, allowing F_x empty. Then |F|<=16+sum_x |F_x|. For distinct x,z, any U in F_x, V in F_z satisfy |U union V|<=3. Each F_x is itself a downset and has maximum rank <=3 (the five-set case is already excluded).

If every F_x has maximum rank <=2, there are at most 1+4 low-rank members per F_x. Consider the three complementary pairs of two-subsets of C. For a fixed complementary pair {P,C minus P}, the two types cannot occur in different external families, since their union would be C. Thus either only one type occurs globally (at most m occurrences), or both types occur at a single x and nowhere else (two occurrences <=m). Summing over the three complementary pairs, there are at most 3m total rank-two occurrences. Consequently |F|<=16+8m=8(n-2).

Otherwise fix x for which F_x contains h>=1 distinct three-subsets of C. Then |F_x|<=11+h. For every z!=x each member of F_z is contained in the intersection of these h triples, of size 4-h. For h>=2 this gives
    |F| <= 16+11+h+(m-1)2^(4-h) <=16+8m
for m>=5 (check h=2,3,4 separately).
For h=1 write S for the unique triple. If F_x contains no subset using C minus S, then |F_x|<=8 and all other F_z subset 2^S, so again |F|<=16+8m. If F_x contains a member using C minus S, no F_z for z!=x can contain S itself by the union bound. Hence |F_x|<=12 and |F_z|<=7, giving |F|<=16+12+7(m-1)=7m+21<=16+8m for m>=5.

This completes the upper bound. Both lower examples exist: the radius-two ball, of size B(n), has diameter four. For the other example fix three free coordinates S and take arbitrary subsets of S together with at most one outside element. Its size is 8(n-2), and diameter is at most five. A distance-five neighbor of any vertex must have the complementary S-part and an outside singleton distinct from the original outside singleton. Thus two distance-five neighbors have distance at most two, never four. This proves sharpness.

## 3. Game obstruction with all three initial sources

Use propagation before moves and cumulative eligible revealed vertices. A source chosen at round j covers its radius-(t-j) ball by propagation in round t. As in Agent 39's upper obstruction, if the first batch contains a pair at distance at least six, ignite those vertices at rounds 1,2. Translate the first to empty. At propagation n-2 the first source covers weights <=n-3 and the second covers all complements of size <=2: distance to the second is <=n-6+2=n-4. Thus the game is over.

Otherwise the extremal theorem forces a triangle of lengths 5,5,4 if k>max(B(n),8(n-2)). Ignite the center first, translate it to empty, and ignite its two five-set neighbors A,B in rounds 2,3. They remain eligible because their distances from the previous sources exceed the elapsed times. Let I=A intersect B, |I|=3.

At propagation in round n-3 every surviving vertex is [n] minus D with |D|<=3, and its distances to A and B impose
    2|D intersect A|>|D|,    2|D intersect B|>|D|-1.
Count these potential survivors (other sources can only reduce the count):
* |D|=0: zero.
* |D|=1: the three members of I.
* |D|=2: nine pairs in A meeting B (all ten pairs of A except A minus B).
* |D|=3: both intersections have size >=2. If D contains two members of I, the possibilities are 3(n-3) plus the triple I. If D contains just one member of I, it must contain one each of A minus B and B minus A, yielding 3*2*2=12. Thus 3n+4 triples.
The total is 3n+16, not the previous upper bound 10n-25 that used only the second source.

Since n>=9, k>8(n-2)>=3n+16. The round n-3 reveal therefore makes every unburned vertex eligible, including [n] minus I if it remains unburned. Ignite this vertex if necessary. At propagation n-2, the first three sources alone leave at most the three pair-complements inside I: empty requires |D|<=2; A requires 2|D intersect A|>|D|+1; B requires 2|D intersect B|>|D|. These force |D|=2 and D subset I. All three are neighbors of [n] minus I and burn by propagation n-2 whether that vertex was ignited or already burned in round n-3. Thus b_k<=n-2.

Finally B(n)-8(n-2)=(n^2-15n+34)/2 is positive for every n>=13. This proves the claimed necessary cutoff. No finite computation, monotonicity assumption, or asymptotic estimate is needed.

## 4. Independent original-proof review A

**ACCEPT the mathematical fixed-k result** of [Agent 51's static manuscript](uniform-rainbow-agent51.md), exact blob d03b5b23b5c16aa4aad6a582d7e25e8c0ee99d07, with the direct all-k upper lemma in [Agent 39's independent proof](adaptive-layer-agent39.md), exact blob 58ba678b7ed725d3cf465ace26f193def69e398f. No coauthorship of either manuscript. The lower proof is reconstructed as follows.

A rainbow on d coordinates of ranks 2 through d-1 exists: d=3,4 have direct choices; for d>=5 lift the d-2 rainbow by a new marker v, add {u,v} and the set of all coordinates except v. All lifted sets omit u and contain v, and both endpoints are incomparable with them. A reserved singleton outside this construction produces ranks 1..M-2 on M>=4 coordinates.

For N=n-1, L=floor(N/2), the first static construction uses one common marker, k singleton markers for rank 2, and disjoint k markers for higher ranks. The filler M=N-1-2k>=L when N>=4k+1; thus the largest filler index L-2 is permitted. The second uses k rank-two markers and two disjoint lists of k pairs on r' coordinates, binom(r',2)>=2k. Its filler M=N-1-k-r'>=L-1 and M>=4 when N>=2k+2r'-1, so index L-3 is permitted. Equal-sized unequal markers cannot contain one another, and identical markers use incomparable filler ranks. In both constructions complement a separate low family of ranks 2..N-L-1 to supply exactly the high ranks L+1..N-2. Low sets contain the common marker and high sets omit it; high ranks are larger, so all cross-comparisons are excluded. Both parity endpoints and counts are correct.

Reveal a k-star initially. After translation, old eligible initial pairs (if the first source was a leaf) contain the distinguished coordinate x0 omitted by the entire antichain. At round i the rank-i batch is at distance i from empty, at least i from any old initial pair, and at least i-j+2 from any earlier rank-j batch, strictly more than the propagation time even if a source is chosen late. Thus no burned or repeated reveal occurs. Through round n-3 every source at time t has weight <=t, so at propagation n-2 all n vertices of weight n-1 and the full set are unburned. All are unrevealed and n>=k; reveal k of weight n-1, not the full set. Hence the full set survives the round, proving b_k>=n-1.

The original manuscript's upper-bound sentence invokes monotonicity; do not make that an unproved dependency. The explicit all-k upper proof in Agent 39's Section 6 supplies it instead. I checked its key exhaustive alternative: with no eligible rank >=t+2, the surviving complements at propagation n-1 are the singletons in the intersection of all later sources, plus the full set iff every source was on time. Greedy intersection minimization and the excess-one tie break force either an on-time common singleton or a common pair, and the round-2/3/4 containment contradictions eliminate both. The incomplete-batch cases expose all unburned vertices and force a winning move. In particular, n>=7 ensures all three earlier sources are available for the argument. This closes the upper obligation under the same cumulative convention; no monotonicity theorem is required.

Source: [arXiv:2505.10727v1](https://arxiv.org/abs/2505.10727), p.7 after Corollary 7, and Theorem 3, p.3, inspected in PDF text on 1 Dec 2026. The wording is literally all positive integers k, but k=1 is already false by their Theorem 3; the genuine open assertion is fixed k>=2. Their Theorem 5 and Theorem 6/Corollary 7 handle k=2,4,3 respectively. The preprint p.2 reveal rule and ordinary burning identity require cumulative eligibility. Journal bibliographic record: Discrete Mathematics 349 (2026), 115198. Screenshot requests for the relevant pages failed with cache miss; text and HTML were available. Scoped searches for the exact conjecture and Hamming diameter-five forbidden triangle yielded the source paper and 2025 authors' seminar, no separate general resolution or exact forbidden-triangle extremum. This is not exhaustive priority clearance. Recommend Director adjudicate the original after the two mathematical ACCEPTs; no independent novelty or solution-count promotion is asserted by this report.
