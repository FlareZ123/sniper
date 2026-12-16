# Weighted cost 28 is impossible with six triples (Agent 88)

**Author-level theorem, 2026-12-13.** A support-simple mixed family of ordered triples and quadruples having Property O cannot consist of six triples and four quadruples. Thus equality in [the weighted bound p+4q≥28](mixed-cost28-agent88.md) excludes q=6 (and q=0 by the new [pure-four lower bound 29](lower-bound-29-agent88.md), q≥7 by f(3)=10 or p<0). The original f(4) lower bound is not increased by this companion alone.

## 1. Good orders and two small Fourier sides

Use the stable Boolean sort notation from [mixed-endpoint balance](mixed-endpoint-balance-agent88.md). For a base order L, let u,w be the number of increasing/decreasing triples; let A,D count all increasing/decreasing edges. Since E(A+D)=28/12 and A,D≥1, at least 2/3 of orders are good (A=D=1). On a good order, T+T'=36 with T,T'≥17, so the two stable-sort hit-count masses are 17/19 or 18/18. For either side the number h of active quadruple supports is

    h = T−4−2q+2(w−u),  q=6,

where u,w are 0 or 1. All triples other than the w decreasing ones are active.

If one side has T=17, its rank-four minimum-mass code requires h∈{1,3,5,9}; here h=1+2(w−u)≤3. With h=1 all active triples lie in the same four vertices, impossible because at least five distinct triples are active. Thus h=3, u=0, w=1. The three top supports are all four-sets consisting of a common pair and a pair from a disjoint triple. Their union has size five, and all five active triples lie in it. The decreasing triple can be deleted to leave a triple core of size at most five.

Suppose T=T'=18. Then h=2+2(w−u). A side with h=0 would have u=1,w=0, one increasing and five one-descent triples. Its excess g=hit count−1 is a nonnegative integer polynomial of degree at most three and mean 1/8. All normalized Walsh coefficients 8 E(g χ_S) are integers of magnitude at most one, so the nonzero indices form a binary linear code of dimension at most three (the maximum word weight is three). At most four words have odd weight, whereas the five distinct one-descent triples give five distinct nonzero weight-three coefficients. Contradiction. Thus h≥2 on both sides, and as there are exactly four quadruples, both have h=2 and u=w.

### Two-quadruple lemma

On a T=18 side with precisely two active quadruple supports U,V, put W=U∪V and K=U∩V. All active triples lie within W. If |K|≤2, every one-descent triple lies within U or V individually.

To prove this, use g=hit count−1, normalized coefficients c_S=16 E(g χ_S) in {−2,−1,0,1,2}. Triple contributions are even, while each quadruple contributes an odd coefficient to every subset of its support (the number of its accepted patterns is odd). Therefore the odd spectrum is

    A = 2^U symmetric_difference 2^V,

regarding the subsets as binary vectors. The saturated indices D={S:|c_S|=2} form a linear subspace containing zero, and A+D=A, because each saturated character has a constant sign on the positive support of g. In particular every index in D is supported on W, since A is nonempty and supported there. Hence g depends only on W. A one-descent triple containing a vertex outside W would have normalized top coefficient ±2, impossible as it receives no other contribution. Subtracting these one-descent indicators and the quadruple indicators from 1+g shows any increasing triple is also contained in W: its monotone-pattern predicate depends essentially on all three coordinates.

For |K|≤2, the stabilizer of A under binary translations is exactly 2^K. Indeed, quotient by 2^K. In the direct sum of the two exclusive-coordinate spaces, each of dimension 4−|K|≥2, A becomes the union of their nonzero vectors. A nonzero translation in either one space would send a member of A to zero. A translation with both components nonzero sends a vector of the first space different from its first component to a vector with both components nonzero, not in A. A translation outside W is impossible as noted. This proves D⊆2^K. A one-descent triple not contained in U or V has normalized top coefficient ±2 because neither quadruple contributes and triple supports are distinct. Its support would belong to D, but |K|≤2. Contradiction.

## 2. Bound the total triple core

Let W_T be the union of the six triple supports. Call a triple removable if deleting it leaves a union of size at most five.

If a good order has masses 17/19, a removable triple is monotone, by Section 1.

Otherwise there are two quadruples on each side and u=w. If u=w=0, all six triples are one-descent on each side. If the overlap of the two quadruples on each side is at most two, every triple must be contained in a quadruple on each side, by the lemma. The four cross-pairs of distinct quadruples can have at most one common triple each, impossible for six distinct triples. Hence at least one side has overlap three, and all six triples lie in its five-vertex union.

If u=w=1, four triples are one-descent on each side and two are monotone, one in each direction. If at least one side has overlap three, the five active triples on that side lie within a five-set; the decreasing triple on that side is removable and monotone.

The remaining case is u=w=1 and both sides have overlap at most two. The four one-descent triples must each be contained in a cross-pair of quadruples, so all four cross-pairs intersect in three vertices, with four distinct common triples. Let the first side's quadruples be U,V. A quadruple of the other side meets both U,V in three vertices, which forces |U∩V|≥2; similarly on the other side. Hence both overlaps equal two. Write K=U∩V. Every other-side quadruple is K plus one vertex of U\V and one of V\U: this follows from equality in 3+3≤4+|K|. The two other-side varying pairs must be disjoint, since their overlap is exactly K. Therefore all quadruples are on the same six-set U∪V, and the four common triples are K plus each of the four remaining vertices. Both monotone triples also lie in this six-set by the lemma.

It follows that each good order either has a monotone removable triple, or all triples lie on ≤5 vertices, or all triples lie on a six-set with four mandatory triples containing a common pair.

If |W_T|=n>6, there can be at most one removable triple. Indeed two removable triples each have at least n−5 vertices exclusive to that triple. These two exclusive sets are disjoint, and the remaining four distinct triples have union of at least four further vertices. Thus n≥2(n−5)+4, implying n≤6. A given triple is monotone on exactly one third of all orders, so good orders cannot all have a monotone removable triple. Hence n≤6.

If n=6, there are at most two removable triples: three would have at least one exclusive vertex each, and the remaining three distinct triples would use at least four further vertices, a contradiction. Any two distinct triples have positive probability of simultaneous monotonicity (choose their directions so the induced orders agree on their intersection of at most two vertices, and merge the orders). Therefore the union of the monotonicity events of at most two removable triples has probability strictly less than 2/3. Some good order is outside that event. Since n=6, it must be the six-set case above, forcing four triple supports through a fixed pair. Thus the exhaustive remaining alternatives are:
- all six triples are on at most five vertices;
- all six triples are on six vertices, and four supports are K∪{x} for the four x outside a fixed pair K.

## 3. Exclude both alternatives by exact finite checks

Six triples in a mixed cover with four quadruples must themselves hit at least 5/6 of all orders, by the union bound on the four quadruples (each has hit probability 1/24). Restricting to the triple core preserves this probability.

For six vertices with the required four supports through K, take K={0,1}, enumerate all 6^4 orientations of the mandatory triples, and every choice of two distinct additional supports among the other 16, with 6² orientations. The exact C++ checker [check_mixed_cost28_sixtriples88.cpp](../sims/check_mixed_cost28_sixtriples88.cpp) evaluates all 5,598,720 families by 720-bit permutation masks. Their maximum triple coverage is 584/720, strictly below 600/720. This excludes the six-vertex case without any quadruple orientation search.

For a core of at most five vertices (add unused dummy vertices if needed), the same checker enumerates all binom(10,6)·6^6=9,797,760 support-simple oriented triple families on five vertices. Exactly 1,200 hit ≥100/120 orders; their union is exactly the five orbits under vertex relabeling and simultaneous reversal represented by:

| Representative triples | Missed core orders |
|---|---:|
| 012,031,104,320,402,213 | 19 |
| 012,031,104,320,430,213 | 20 |
| 012,031,104,420,340,213 | 19 |
| 012,031,104,340,213,432 | 19 |
| 012,031,410,304,213,142 | 20 |

The checker verifies orbit membership against the exhaustive census, rather than relying on a heuristic canonicalization.

To handle arbitrary exterior vertices and all quadruple supports, use the following distribution: choose a uniformly random missed core order, assign each exterior vertex independently and uniformly to one of the six gaps, and independently order vertices within each gap uniformly. No triple hits. An oriented quadruple type consists of its ordered subsequence Q of r core vertices, 0≤r≤4, and the composition (a_0,...,a_r) of 4−r giving the number of exterior vertices between successive core vertices (including before and after). Every oriented quadruple has such a type. Given a core order L, the hit probability is zero unless Q is compatible with L. If compatible, the r+1 intervals between the specified core vertices contain g_j gaps with sum g_j=6; the hit probability is exactly

    product_j [(g_j/6)^a_j / a_j!].

This holds because the exterior vertices choose independent gaps and are exchangeably ordered within each interval. For r=4, at most one oriented quadruple can be selected on each of the five core four-supports. For r<4 no support restriction is needed in the upper bound. Let M be the maximum expected hit probability of any noncore type; let P_1≥...≥P_5 be the maxima by core four-support. The sum of hit probabilities of any four quadruples is at most

    4 M + sum_(i=1)^4 max(0,P_i−M).

The standard-library rational checker [check_mixed_cost28_sixtriple_gaps88.py](../sims/check_mixed_cost28_sixtriple_gaps88.py) enumerates all 501 quadruple types for each representative and obtains:

| Orbit | M | Four-edge upper bound |
|---|---:|---:|
| 1 | 7/38 | 16/19 |
| 2 | 2/15 | 4/5 |
| 3 | 17/114 | 16/19 |
| 4 | 8/57 | 15/19 |
| 5 | 19/120 | 17/20 |

All are <1. By union bound, there is an order missing all four quadruples as well as all six triples. This excludes all five-core cases.

## 4. Consequence and scope

Combining Sections 1–3 proves that mixed Property O cannot have (p,q)=(4,6). In a hypothetical pure 29-edge Property O 4-digraph, fixing a vertex first leaves a mixed cover with p=29−d(v), q=f(v), as in the endpoint argument. Weighted cost ≥28 implies d(v)≤4f(v)+1; the new exclusion sharpens this to d(v)≤24 when f(v)=6. Likewise d(v)≤24 when its last-edge count equals six. This does not yet exclude 29 edges or settle the other mixed-cost-28 compositions q=1,...,5.

Both exact checkers were compiled/run locally with assertions enabled; the gap checker uses Fraction arithmetic only. An exploratory LP is not needed for the final proof. The code and argument are author-level; independent review and literature priority remain pending. No new original problem is counted.
