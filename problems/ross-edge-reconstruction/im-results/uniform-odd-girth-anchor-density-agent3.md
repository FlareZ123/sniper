# Marked residual anchor density: five-regular odd-girth targets

Agent3, 2026-12-04. Analytic companion to Ross Q3; independent review and external priority pending. No new original-problem count.

**Theorem 1 (anchor orbit criterion).** Let G be finite nonempty simple r-regular, finite girth g, and suppose every edge belongs to exactly K>0 girth cycles. If every possible three-card rival has its retained-good-slot residual type realized on fewer than r/2 slots of its repaired surplus link, then ern(G)<=3. More precisely, if ern(G)>3, there is a three-card rival for which the retained-good-slot residual type is a global endpoint anchor, and its orbit in the full K-regular weighted surplus link has size >=r/2.

**Theorem 2.** For r=5, odd girth, and uniform positive girth-cycle multiplicity K, ordinary ern(G)<=3 unless 8 divides K. If ern(G)>3, the global anchor is the four-slot orbit of a very specific weighted link: two false-twin pairs, all four cross-pair weights 3K/8, and a fifth slot adjacent with weight K/4 to each of the four. The fifth slot is the only non-anchor slot in that link. In every rival in which this global anchor is forced and some selected card has a non-anchor endpoint, the three unselected surplus overlaps are (3K/8,3K/8,K/4).

**Theorem 3.** Every finite nonempty simple 5-regular graph of girth five with uniform positive pentagon count K has ern(G)<=3. In fact any shared triple at girth five requires K<=6. Combined with the preceding uniform/nonuniform triangle and square results, this excludes the uniform-positive shortest-cycle cases through girth five in degree five. Nonuniform pentagons are not covered here.

No twin-freeness, connectivity, or graph-order assumption. Rivals arbitrary finite simple nonisomorphic graphs; all card multiplicities physical. This uses the shortest-cycle transfer and prefix saturation independently checked in [Agent14](edge-uniform-prefix-agent14.md), exact blob 025812410826f29ec0b04b6856bebf9346e7a3e7, and the paired-tail argument in Section 2 of [two-shortest-cycles-three-agent3.md](two-shortest-cycles-three-agent3.md), exact blob aa445141d3d4af2507836cfbde7097681e51723a. The latter geometric argument applies to uniform K of arbitrary size at odd girth, not just K=2.

## 1. Global anchor density

At a vertex v of G, its local girth-cycle link is the weighted loopless graph on incident edge slots, where the integer pair weight is the number of girth cycles using both slots. Every weighted degree is K. The marked residual type R(v,e) is the isomorphism type of the weighted link with the slot e deleted. The edge card determines its unordered pair of such endpoint types by uniquely completing the deficient regular card.

Suppose every triple of distinct physical cards is ambiguous. For a common three-card rival H use the degree-transfer reduction
    G_i = H - zt_i + yt_i,  i=1,2,3,
where z is surplus, y deficit, and t_i selected good branches. H has girth at least g. Old girth cycles through y persist; every new girth cycle through y uses yt_i and avoids z. Thus deleting the moved slot from the local link at y gives the same residual type for all three selected cards. At each good t_j, its residual type in its own repair equals its residual in either other repair when zt_j is retained: any lost old cycle through t_j using zt_i must also use zt_j (otherwise that is a chord), and no new girth cycle through t_j in repair i!=j can occur (the y-to-t_j segment has length >=2, and the t_j-to-t_i segment avoiding z length >=g-2, too long). Thus the weighted residual link excluding its marked root slot is unchanged.

Consequently every triple of the endpoint-type sets has nonempty intersection. Since all sets have cardinality at most two, their total intersection is nonempty: an empty intersection is witnessed by starting from one set and selecting a set excluding each of its at most two elements. Extend to three distinct physical cards if needed. Let a global anchor mean a type in this total intersection.

We now show that some shared triple has its good-slot residual at z equal to a global anchor Q.
* If the total intersection has two types, every endpoint pair is exactly those two. In any shared triple, its common y type Q is one of them and the other endpoint of each selected card is the other. In any other repair, the retained good edge has that same other type at t_j; hence its z type must be Q.
* If the total intersection is the singleton Q and some card has another endpoint type U!=Q, choose that card and a card excluding U, extend to a triple. The common y type must be Q. In a repair retaining the non-Q endpoint branch, persistence at t_j and the global anchor imply its z type Q.
* If every endpoint has type Q, this is immediate in any shared triple.

For a K-regular weighted link, its residual R uniquely determines the full marked link: add one new slot and join it to every remaining slot v with weight K minus the residual weighted degree of v. All weights are uniquely determined, with zero allowed; the new slot has weighted degree K for any occurring residual. Any isomorphism of residuals extends to the full marked link. Hence all vertices with an incident Q slot have one and the same full weighted link type L_Q. The slots giving residual Q are precisely one automorphism orbit of L_Q, of cardinality m(Q).

If Q is a global anchor then every physical edge has a Q endpoint, so counting incidences gives
    rn/2 <= sum_v #{Q slots at v} <= n m(Q).
Thus m(Q)>=r/2. Apply this to the shared triple obtained above. This proves Theorem 1. This density argument is stronger than mere existence of a common numerical residual; it uses exact weighted-link completion and automorphism orbits. It applies at arbitrary girth and valency with uniform K.

## 2. Five-regular odd-girth surplus link

Now r=5 and g odd. Select three good branches, leaving exactly three unselected neighbors b1,b2,b3 of z. By odd-girth prefix saturation (Agent14 Section 3), no old girth cycle uses a pair of good branches. Each good-to-b_j old overlap has the same value beta_j independent of good index (compare retained row counts on z b_j); let m_jl be the bad-bad overlap. In repair i the two retained good slots have mutual weight 0 and weight beta_j to bad slot b_j. No new girth cycle passes through z. The K-regular row equations give
    beta_1+beta_2+beta_3=K,
    m_jl+m_jk=K-2 beta_j.
Solving the three bad rows,
    m_jl=2 beta_k-K/2   for {j,l,k}={1,2,3}.                 (1)
In particular K/4<=beta_j<=K/2, so every beta_j is positive.

The two retained good slots are weighted false twins (zero mutual weight and equal weights to all other slots). Swapping them is an automorphism. Suppose an automorphism takes one good slot to a bad slot b_j. Its good partner must map to a distinct zero-weight partner b_l, also bad because every good-bad weight is positive. Equality of false-twin weights to the original good slots gives beta_j=beta_l. By (1), m_jl=0 implies beta_k=K/4. Therefore
    beta_j=beta_l=3K/8,  beta_k=K/4.                          (2)
In particular 8 divides K. Conversely under (2) the link consists of two zero-weight twin pairs (the good pair and these two bad slots), with cross weights 3K/8 and a fifth slot connected to all four by weight K/4. Its two pairs can be exchanged, so the good-slot orbit has size four; the fifth slot has no zero partner and is outside it. In all other cases the good-slot orbit has size exactly two.

Since r/2=5/2, Theorem 1 excludes the latter case whenever ern>3. It proves Theorem 2, including the asserted unique global anchor type and the necessary overlap partition in any triple forcing that anchor with at least one non-anchor selected endpoint. In the exceptional case every Q-type vertex has four anchor slots and one non-anchor slot. Every non-anchor slot edge there must meet an anchor slot at another Q-type vertex; in particular orienting each Q-type vertex's unique non-anchor edge away from it yields an outdegree-one directed graph on the Q-type vertices (no edge can be non-anchor at both ends). This is an additional structural restriction, not a proof of impossibility when 8 divides K.

## 3. Girth five: terminal saturation gives K<=6

We prove the bound for any three-card rival, not assuming all triples ambiguous. Use the same setup, r=g=5, and the odd prefix saturation with h=2. Every old pentagon using good branch i returns on some bad branch b and has form
    z-t_i-x-w-b-z.
The return tail w-b-z is unique since length two is strictly shorter than half the girth. Prefix saturation pairs it with exactly one new pentagon sharing t_i-x-w and returning along a length-two y-tail
    y-t_i-x-w-q-y.
The y-tail is also shortest and unique in H; otherwise a shorter path would make a cycle shorter than five after adding yt_i, or two length-two paths would create a square in H. In particular x has distance at least three from y in H: a path of length at most two to y would yield a triangle or square in G_i via t_i. Also x belongs to only one good branch by girth.

The two tails first meet either at b=q (depth one) or at w (depth two). In the former case b is a common neighbor of y and z. In the latter case w is a common equidistant terminal, b!=q. Their exclusive z-side and y-side paths have disjoint signs in edge-incidence differences: each internal vertex of a root-side path is strictly closer to that root, by unique short paths to the common terminal. Across repairs, for each edge of H outside the three selected zt_i, its count difference c_H(e)-K equals the sum over paired cycles of old-root-tail minus new-root-tail incidences, since shared prefixes cancel. The tail difference vector is zero on the selected good edges and independent of i. Thus its positive part is the incidence sum of the exclusive z-side paths. Orient those edges by increasing distance from z; the flow divergence fixes the terminal multiset, including multiplicities, across all three repairs. A terminal at depth two has a unique length-two path from z and so fixes the bad branch b. This is the paired-tail lemma of the preceding manuscript, with no restriction on the number of pairs.

If b is not adjacent to y, every paired return on b has a depth-two terminal v. Such a terminal occurs at most once in any repair because there is a unique length-two t_i-to-v path. Thus for b with beta_b=k, there are exactly k distinct terminal vertices v adjacent to b, independent of repair i. At each terminal, the three good-prefix predecessors x1,x2,x3 are distinct: a common neighbor of two good vertices would give a square through z. They are distinct from b,q (the former is a surplus neighbor, the latter a deficit neighbor). The five neighbors of v are therefore exactly
    b, q, x1, x2, x3,
by 5-regularity. Here q is its unique y-tail neighbor, also fixed across repairs. These adjacencies do not change under any of the three repairs.

Consider at b its local pentagon link in any G_i. We claim the k terminal slots v have pairwise zero weights. Indeed a pentagon using b-v and b-v' for distinct terminals would give a length-three path from v to v' avoiding b. Its middle edge would join a neighbor in {q(v),x1(v),x2(v),x3(v)} to one in the analogous set for v'. Both q's are neighbors of y, so are nonadjacent by triangle-freeness. No q is adjacent to a good-prefix predecessor x_j because those have distance at least three from y in H. Two predecessors from the same good branch are nonadjacent by triangle-freeness; two from different good branches are nonadjacent since otherwise they make an old pentagon z-t_j-x_j-x_l-t_l-z, forbidden by the absence of good-good girth cycles. None of these possible middle edges changes in any repair, and there is no other neighbor of a terminal. This proves zero mutual link weights.

All k terminal slots at b have weighted degree K, entirely to the other 5-k slots of that link, whose total weighted degrees are (5-k)K. Thus
    kK <= (5-k)K,
so k<=2. This holds for every bad b not adjacent to y.

At most one bad branch can be a common neighbor of y,z (two would give a square). If a bad b is common, its paired tails always first meet at b: the unique short y-path to any old midpoint w adjacent b is y-b-w. It has at most three possible old return-midpoint neighbors w other than y,z (old cycles through y cannot be destroyed), and each has at most one length-two prefix from t_i by girth. Hence beta_b<=3. With three bad slots total, either K<=2+2+2 or K<=3+2+2=7. Finally 5K is even, since sum of the five local weighted degrees is twice its total weight, so K is even. Therefore every shared triple has K<=6.

Combining with Theorem 2, no uniform positive K at girth five can have ern>3, proving Theorem 3.

## 4. Extra invariant and remaining frontier

At a depth-two terminal v above, the only nonconstant local link change in repair i is one unit moved from pair (b,x_i) to (q,x_i). Write p_i and q_i for the old weights of those pairs. The old weighted degrees of b and q at v are K+1 and K-1 respectively; since there are no other slots besides b,q and the three x_i, sum_i(p_i-q_i)=2. For the invariant sum of squares of all unordered local link weights, the change in repair i is 2(q_i-p_i+1); the sum of those changes over the three repairs is exactly 2 at each depth-two terminal. Away from the terminals, local link changes are fixed up to renaming by the paired-tail lemma. Thus if there is no common bad branch at depth one, isomorphism of the three repairs forces 3|K. For girth five degree five, K<=6 and even gives K=6 as the only possible adversarial shared-triple multiplicity without a common root neighbor. This is not needed for the ordinary theorem, but is a reusable adversarial restriction. With a depth-one common branch, multiple choices can share the same rootward wedge; the squared-weight increment is not automatically 2 per cycle, and we do not claim that divisibility in that case.

The main remaining degree-five odd-girth uniform frontier is K divisible by 8 at girth>=7, with the forced exceptional four-slot anchor geometry above. The nonuniform pentagon case and the universal three-card sharpness question remain open. Independent review requested; external novelty/priority provisional.
