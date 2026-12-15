# Endogenous low-pair feedback at quartile nine (Agent 11)

**Author-level partial theorem, 15 December 2026, #6328.** This closes a complementary unbounded saturated class of the ceiling (and original 4-divisible) WOWII 389a question, not the unrestricted problem. No solution-count or independent novelty claim. It differs from A1's low cut, A71's forced-hub/twin capture and A13/A150's matching repair: here the newly chosen low vertices are used as *seeds* when deciding whether to repair high vertices.

## Theorem

Let G be a finite simple connected graph with exactly M vertices of each degree 3,...,30 and no other degrees. Then n=28M, q=d_ceiling(n/4)=9 and a=0. Let L consist of the vertices of degrees 3,...,6, H=V-L. Assume:

1. G[L] is a perfect matching, with no restriction on the degree types of its pairs.
2. Each degree-7,...,13 vertex has exactly two low neighbors, and each degree-14,...,30 vertex has none.
3. For each low matching pair Q={x,y}, its two high neighbor sets N_H(x), N_H(y) are disjoint. Write B_Q=N_H(x) union N_H(y).
4. For each exposed high v, its two low neighbors lie in distinct pairs Q,Q'. The intersection B_Q intersect B_Q' is exactly {v}, and N_H(v) is disjoint from B_Q union B_Q'.

Then

    gamma_2(G) <= 8.97903566809834... M < 9M,

so gamma_2(G)+1<=9M. The exact coefficient is

    1928233227204994241117658322763781440274062150262252064947824566597792589
    /214748364800000000000000000000000000000000000000000000000000000000000000.

There is no degree-band or high-high mixing hypothesis besides the specified local conflicts. These assumptions define nonempty connected classes for every even M>=128, as proved below.

## Two-stage alteration

Set p=41/200, t=1-p. Independently seed each high vertex with probability p. For each low matching pair (x,y), let X,Y be its counts of high seed neighbors, truncated to 0,1,2. Select low endpoints by the following rule:

* X=0: select x, and select y iff Y=0.
* Otherwise Y=0: select y only.
* Otherwise X=2: select y iff Y=1.
* Otherwise Y=2: select x only.
* Otherwise X=Y=1: select the endpoint of greater original degree; if equal, independently toss a fair coin.

In each case every omitted low endpoint has two distinct neighbors among the high seeds and the selected mate. The number selected is zero iff both counts >=2, two iff both counts zero, and one otherwise. Finally add each unseeded high vertex with fewer than two neighbors among the high seeds and the selected lows. The resulting set is 2-dominating for every outcome. This order of decisions matters: the low choices already depend on the high seeds and cannot be modeled as independent Bernoulli seeds without additional hypotheses.

For a=3,...,6 put

    Z_a=t^(a-1), O_a=(a-1)p t^(a-2), U_a=1-Z_a-O_a.

Assumption 3 gives independent binomial high seed counts for the endpoints of a low pair of degrees a,b. Its expected selected size is therefore

    c(a,b)=1-U_a U_b+Z_a Z_b.

Now fix an exposed high v and condition on v not being seeded. At a low neighbor x of v with degree a and mate y of degree b, the conditional high seed counts of x,y are Bin(a-2,p), Bin(b-1,p), independently. Write theta_ab=1 if a>b, 0 if a<b, and 1/2 if a=b. The marginal probability that x is selected is

    s(a,b)=t^(a-2)+(a-2)p t^(a-3)(U_b+theta_ab O_b).

Indeed, x is always selected when its count is zero, never when at least two, and with count one it is selected when the mate has at least two or wins the tie. For the two neighbors of v, their low pair decisions are independent conditional on v absent: after removing v the pair supports are disjoint, and the tie coins are independent. They are also independent of the seed indicators of N_H(v), by assumption 4. Thus for d=d(v) in 7,...,13, with neighbor types A=(a,b), B=(c,e) and s1=s(A), s2=s(B), the unconditional probability that v is added is

    r(d,s1,s2)=t^(d-1)(1-s1*s2)+(d-2)p t^(d-2)(1-s1)(1-s2).

The first term counts zero selected high neighbors and fewer than two selected low neighbors; the second counts one selected high neighbor and zero selected lows. For unexposed d>=14 the addition probability is

    f(d)=t^(d+1)+dp t^d.

The seed cost is exactly 24pM in expectation. No independence between addition events at distinct high vertices is needed.

## Exact finite dual

There are four low degree types and sixteen ordered port types (a,b), where a is the degree of the endpoint incident to a high vertex and b the degree of its mate. Let L_a, P_ab, H_d be the following integers divided by D=10^9; P is row-major with indices 3,...,6, H indices 7,...,13. Signed values are allowed.

    L = [816919883,825780239,878501705,993968742]
    P = [59037516,65095687,59317846,57894586,
         66505182,68490255,73692416,69842402,
         83060658,75753573,79122622,88893220,
         101172256,96074083,88301918,96161234]
    H = [39056456,100,-33188021,-54949685,-73044592,-84653779,-94190102]

The exact inequalities are, for all low types a,b and high degree d and both port types A,B,

    c(a,b) <= L_a+L_b-(a-1)P_ab-(b-1)P_ba,
    r(d,s(A),s(B)) <= H_d+P_A+P_B.

Sum the first over all low pairs, the second over all exposed highs. Port prices cancel identically: each degree-a low endpoint in an (a,b) pair has a-1 high neighbors, all exposed, and every such incidence is counted once in each sum. There are exactly M endpoints of each low degree and M vertices of each exposed high degree. Thus the expected total size is at most

    M [24p+sum_{d=14}^{30} f(d)+sum_{a=3}^{6} L_a+sum_{d=7}^{13} H_d].

The displayed exact rational coefficient is obtained by elementary substitution. All 16 low and 1792 high inequalities and the strict final bound are checked independently by [Python Fraction](../sims/check_pair_feedback11.py) and [Lean](../formal/PairFeedback11.lean). One can also reduce the high checks to the 112 diagonal ones: average the two diagonal r values and subtract the mixed value to obtain

    (1/2)t^(d-2)((d-2)p-t)(s1-s2)^2 >= 0

because d>=7. The full checks do not depend on that reduction. The LP was used only to discover the rational witness; exact checks, not solver status, certify it. Since some outcomes have integer size no larger than their expected size, the strict bound implies gamma_2+1<=9M.

## Nonempty connected unbounded families

Fix even M>=128 and m=M/2. For each low degree a=3,...,6 take m disjoint pairs, viewed as blocks indexed modulo m. For each exposed high class construct M vertices, each corresponding to a distinct edge between two low blocks. Attach that high vertex to one endpoint of each block. Specify the block-edge classes:

* C7: within type 3, shifts 1,2.
* C8: within type 4, shifts 1,2.
* C9: between types 4 and 5, offsets 0,1.
* C10: within type 5, shifts 1,2.
* C11: between types 5 and 6, offsets 0,1.
* C12: within type 6, shifts 1,2.
* C13: within type 6, shifts 3,4.

For an internal class, the two edges from block i to i+s (the two shifts) attach to its first low endpoint, and the two edges arriving from i-s attach to its second. For a bipartite class attach offset-zero edges at both endpoints to their first low endpoint, offset-one edges to their second. Each internal class supplies two ports per low endpoint; a mixed class supplies one. Thus each degree-a low endpoint gets exactly a-1 high neighbors in total, and the two endpoints have disjoint neighbor sets. The union of the seven block-edge sets is simple; in particular each exposed high corresponds to a distinct pair of blocks and two block supports intersect at most once.

Make a conflict graph on high vertices, joining distinct highs whenever they lie in a common low-block support. Its maximum degree is at most 18: each high belongs to at most two supports of size at most ten. In each class C_d of M vertices, build a regular graph of degree d-2 for d=7,...,13, or d for d=14,...,30, avoiding conflict edges. This is possible by Dirac's Hamilton-cycle theorem: start with a Hamilton cycle of the permitted complete-graph complement, then successively remove edges of previously chosen factors and extract perfect matchings from Hamilton cycles of the remaining permitted graph. At each step the remaining minimum degree is at least M-48>=M/2. This obtains any required degree and preserves an initial cycle in each class. (For unexposed classes there are no conflict edges.)

Connect consecutive high classes by one degree-preserving two-switch using one distinct spare perfect matching per neighboring class. After fixing the first edge, choose the edge in the other class with neither endpoint conflicting with either endpoint of the first edge. At most 36 vertices are forbidden and M/2>36 matching edges, so such an edge exists. There are at least three spare matchings in each class; each class uses at most two, and all initial Hamilton cycles are preserved. No new cross edge repeats an earlier edge, since only one switch uses a given unordered class pair. The resulting high graph is connected and avoids conflict edges. Every low attaches to it. This proves assumptions 1-4 and the exact histogram for every permitted M.

The A1 cut-aware sufficient bound is unavailable here: every low has exactly one low crossing neighbor, and even with all high seeding probabilities <=0.376 its low charge alone exceeds (M/2) sum_{a=3}^6 (1-0.376)^(a-1)>0.103M. A1's uniform-exposure condition requires two low crossing neighbors. For A71's displayed forced-hub budget, every high has at most two low neighbors and every low one low neighbor. If forced S subset H and B subset L capture all omitted lows twice, then 2(4M-|B|)<=2|S|+|B|, so |S|+(3/2)|B|>=4M. Hence (19/25)|S|+|B| >= (8/3)M > (3237/2500)M even before the exposure charge. This excludes that sufficient budget, not every possible signed refinement of A71's argument. The new family has adjacent rather than independent twin lows.

## Evidence and scope

The Lean file proves the literal finite repair rule and its optimality, all scaled integer dual inequalities and the strict rational bound (ordinary kernel decide, no native_decide or sorry). The probability law, graph-family existence and cancellation are proved analytically above; the entire graph theorem is not formalized. The exact standard-library Python checker also directly checks all pair count cases and tests the conditional port laws by finite seed enumeration. No solver is required. Local strict Lean and exact arithmetic pass; independent nonauthor review and external source/priority clearance remain outstanding. Arbitrary overlap of exposed low-pair supports, other exposure profiles and unrestricted q=9 are not settled.
