# Independent-low feedback with variable high exposures at quartile nine (Agent48)

**Author-level partial theorem, 15 December 2026.** This is an all-order structural extension of WOWII 389a for quartile-nine graphs with independent low vertices, allowing non-saturated histograms and arbitrary maximum degree; it is not an unrestricted solution. The proof uses endogenous low repairs as new high seeds and matching-block anticorrelation only in the high graph. Unlike A11's adjacent-low-pair theorem, the low set here is independent. Unlike A71's twin-pair construction, no twins or common blocks are needed.

## Statement and exact budget

Let G be a finite simple connected graph with minimum degree at least three, maximum degree multiplicity M, and quartile q=d_{ceil(n/4)}=9 (thus a=0 and n<=28M). No saturation or upper degree bound is assumed. Let L consist of the vertices of degrees 3,...,6, and assume G[L] is independent. Write H=V-L. Fix any matching Q in G[H], with U unmatched high vertices.

For high v of degree d, let x_1,...,x_k be its low neighbors, let a_i=d(x_i), c=d-k and C=N(v)∩H, and let A_i=N(x_i)∩H minus {v}. Call v **regular** if the sets A_i and C are mutually disjoint and no matching edge joins two different sets in this collection. Matching edges with both endpoints **inside** one set are allowed. Let K count the nonregular high vertices. In particular every high vertex is regular if the graph has girth at least six. Let J count, with multiplicity over x∈L, matching edges whose two endpoints both lie in N(x).

Set p=37/200, t=1−p, z=1−2p. For low degree a define

    f(a)=t^a+a*p*t^(a−1),
    u(a)=1−t^(a−1)−(a−1)*p*t^(a−2).

For a high profile (d;a_1,...,a_k), put

    q0=product_i u(a_i),
    q1=sum_i (1−u(a_i))*product_{j≠i}u(a_j),
    alpha=q0+q1, beta=q0.

Use the empty-product convention. Define the baseline high repair mass

    r(d;a_1,...,a_k)=
      t*alpha                                      if c=0,
      alpha*z*t^(c−1)+beta*p*t^(c−1)                if c=1,
      alpha*z*t^(c−1)+beta*[p*t^(c−1)+z(c−1)p*t^(c−2)] otherwise.

Here c=0 can occur only for an unmatched vertex; such profiles are allowed in the general weighted budget.

The numbers P_a, H_d below are integers divided by 10^9, ordered by increasing degree. Put H_d=H_30 for every d>30:

    P = [-54216552,-50342753,-42395897,-26961882],
    H = [186097069,164420372,146240421,135727361,127001053,119760211,
         116381199,122330375,112264425,137616137,117575619,100240181,
         85294829,72448538,61436159,52018809,43983227,37140466,
         31324201,26388822,22207462,18670049,15681428,13159614].

For an arbitrary actual high profile define its nonnegative departure charge

    e(v)=max(0,r(d;a_1,...,a_k)−H_d−sum_i P_{a_i}).

Then

    gamma_2(G) <= B*M + p^2(J+U) + t*K + sum_{v∈H} e(v),       (1)
    B = 114934686611031 / 12800000000000
      = 8.979272391486796875.

In particular gamma_2(G)+1<=9M whenever

    p^2(J+U)+t*K+sum e(v) < (9−B)M.                           (2)

The clean inclusive budget <=M/50 suffices. No adjacency restrictions between high degree classes occur. The weights and graph-derived local profiles give a finite literal certificate, not an asymptotic heuristic; all quantities are well-defined regardless of how large M is.

## Variable-exposure corollary

The charges e(v) vanish identically if the number k of low neighbors obeys this table:

| Original high degree | Allowed k |
|---|---|
| 7,8 | 2 or 3 |
| 9,...,13 | 2 |
| 14,15 | 1 or 2 |
| 16,...,20 | 0 or 1 |
| 21 and above | 0 |

This permits arbitrary low degree types, omissions of degree bins, arbitrary maximum degree, and (in saturated histograms) the redistribution of up to 2M low incidences among early and late high bins (subject to the automatic total 18M). It also includes profiles outside this table whenever their specific charge happens to vanish.

Consequently, under these exposure restrictions, each of the following suffices:

* G has girth at least six and Q is perfect in H.
* K=0 and 5(J+U)<=3M; here (3/5)p^2=0.020535<9−B.
* J=U=0 and 40K<=M; here t/40=0.020375<9−B.

These are sufficient conditions, not necessary ones. The full inequality (1) is intended for broader graph-specific profiles, including those with arbitrary k, short cycles, and unmatched high vertices.

## Seed and repair process

Independently on each matching edge uv of Q select u with probability p, v with probability p, or neither with probability z. Select each unmatched high independently with probability p. Let R be the resulting high seed set. Next select every low x having fewer than two neighbors in R; call the resulting low set S. Finally add each high v outside R with fewer than two neighbors in R∪S. Every outcome is 2-dominating: omitted lows already have two original high seeds; omitted highs already have two vertices in R∪S. R has expected size p|H|.

For each low x of degree a, seed groups in its neighborhood are singleton Bernoulli(p) flags and complete mutually-exclusive matching pairs. The probability of a low repair under independent flags would be f(a). If one replaces two independent flags by an exclusive pair, holding the remaining independent group count T fixed in law, the change in probability of ≤1 total success is

    p^2 [Pr(T=0)−Pr(T=1)].

Indeed the two flags' zero probability decreases by p^2, and their exactly-one probability increases by 2p^2. The increase is at most p^2. Consequently the expected number of repaired lows is <= sum_{x∈L} f(d(x))+p^2 J.

## Regular high repair: within-group matching never worsens the bound

Fix a regular high v. Condition on v not seeded. If v is matched, its mate lies in C and is selected with conditional probability p/t; all other high seed blocks are unchanged. No seed block links the sets A_i and C, so their seed counts are independent after this conditioning. A low neighbor x_i is selected iff A_i has at most one original high seed.

Within A_i, if two independent flags are replaced by a complete exclusive matching pair, the remaining count T involves at most |A_i|−2<=3 vertices. Its odds of exactly one seed versus zero seeds are a sum of the odds of its singleton and exclusive pair blocks:

    Pr(T=1)/Pr(T=0)
      = (#singletons)*p/t+(#complete pairs)*2p/z
      <=3p/z<1.

Thus an exclusive pair **increases** the probability that A_i has at most one seed, and decreases the probability that its low neighbor is omitted. By repeating this local replacement, the omitted-low probability is at most u(a_i). The independence between the A_i groups allows coupling their omitted indicators below independent Bernoulli variables of probabilities u(a_i). A high deficiency event is increasing in these omitted indicators. It follows that replacing the actual probabilities by u(a_i) can only increase the conditional probability of repairing v.

With these replaced probabilities a high repair occurs when there are no selected vertices in C and at most one selected low neighbor (probability alpha), or exactly one selected vertex in C and no selected low neighbor (probability beta). Therefore its conditional mass is alpha times the C zero probability plus beta times the C one probability. Replacing two independent flags in C by an exclusive pair changes this weighted mass by

    p^2 [(2beta−alpha)*Pr(T=0)−beta*Pr(T=1)],

where T is the independent count of C's other flags, including the conditional mate flag if one exists. If k>=1, then 0<u(a_i)<1/2 for all low types, so q1/q0=sum_i(1−u(a_i))/u(a_i)>1, and alpha>=2beta. Thus the change is nonpositive.

If k=0 then alpha=beta=1, c=d>=7. In the matched case, T includes the mate (odds p/z) and at least d−3 other vertices (each contributes at least p/t to the total odds, including complete pairs). Hence Pr(T=1)/Pr(T=0)>=p/z+4p/t>1. In the unmatched case T has at least d−2>=5 vertices, giving odds >=5p/t>1. Again the change is nonpositive. This proves that complete matching pairs *within C* cannot worsen the independent-other-flags upper bound.

If v is matched, after these comparisons the joint probabilities of v absent with zero or one selected C neighbor are precisely

    N0=z*t^(c−1),
    N1=p*t^(c−1)+z(c−1)p*t^(c−2),

with the second summand zero at c=1. The high repair mass is therefore <=r(d;a_1,...,a_k).

If v is unmatched and c>=1, the analogous independent upper mass is

    r0=alpha*t^(c+1)+beta*c*p*t^c.

A direct subtraction yields

    r0−r = p^2*t^(c−2)*[alpha*t+beta*(c*p−1)] <= p^2.

For c*p<=1, simply discard the nonpositive second term and use alpha<=1. Otherwise use alpha,beta<=1 and note t^(c−2)*(t+c*p−1)=(c−1)*p*t^(c−2)<=1 by a binomial probability. For c=0 the baseline r was defined directly as t*alpha and the same upper bound with a surplus p^2 is harmless.

For a nonregular vertex, use the unconditional trivial bound Pr(v repaired)<=t. Since r>=0, its excess over r is <=t. Combining all high vertices proves that their repair mass is at most

    sum_{v∈H} r(d(v);a_1,...,a_k)+p^2 U+t K.

This argument does not assert independence of repair events at distinct high vertices.

## Dual cancellation and exact arithmetic

Every permitted profile in the table satisfies

    r(d;a_1,...,a_k) <= H_d+sum_i P_{a_i}.

The supplementary checker exhausts the 173 multisets of low degrees in the table up to degree 30 using exact rational arithmetic. For d>30 and k=0, r(d;()) is nonincreasing: in the reference experiment, keep the own matching block and extend the set of independent singleton neighbors; the event of absence and at most one neighbor selected can only decrease. Therefore r(d;())<=r(30;())<=H_30. For any profile outside the allowed table inequality holds after adding e(v) by definition. Every low vertex of degree a supplies a ports of price P_a, all to highs because L is independent. Therefore summing the high inequalities gives

    sum r <= sum_{v∈H} H_{d(v)} + sum_{x∈L} d(x)P_{d(x)} + sum e(v).

Adding the seed and low repair costs yields

    gamma_2 <= sum_{v∈V} w_{d(v)} + p²(J+U)+tK+sum e(v),

where w_a=f(a)+aP_a for a=3,...,6, and w_d=p+H_d for d>=7. For d>=30 we have constant w_30=99079807/500000000, and every w_d for d=3,...,29 is at least w_30 (the checker verifies these inequalities). Since all degree multiplicities are at most M, and n<=4M(q−2), the cap filling argument is

    sum_v w_{d(v)} <= n*w_30+M*sum_{d=3}^{29}(w_d−w_30)
                    <= M[B+4(q−9)w_30],

where

    B=24p+sum_{a=3}^6 f(a)+sum_{a=3}^6 a P_a+sum_{d=7}^{30} H_d.

This gives (1) at q=9 without a saturated histogram or a maximum degree bound. More generally the same theorem with adjusted budget (q−B−4(q−9)w_30)M holds at any q>=9 (and the stronger n-based bound remains valid for any q). Since 4w_30<1, the inclusive budget <=M/50 proves the conjecture for every such q>=9, not just nine.

The checker evaluates B and w_30 exactly as above and tests B+1/50<9; the LP that proposed these constants is not used in verification. Since some integer-sized outcome costs at most its expectation, any strict normalized bound proves the corresponding conjectured integer inequality.

## Nonempty connected unbounded families

A simple elementary finite-cover argument constructs connected examples with girth>=6, exactly the required degrees, and a high perfect matching, including variable exposure profiles.

First make a connected multigraph base with one vertex of each degree type 3,...,30. The lows 3,...,6 have respectively 3,4,5,6 stubs; pair these 18 stubs arbitrarily with 18 designated high stubs. For example take k=2 on degrees 7,...,15 and zero thereafter. A genuinely non-baseline permissible profile is obtained by increasing k at degree 7 to 3 and decreasing it at degree 15 to 1. In both profiles all low-high edges go between the two classes. Reserve the high perfect matching (7,8),(9,10),...,(29,30), and a high cycle in increasing degree order, returning from 30 to 7. These may create parallel edges, each regarded as a distinct edge. Each high's remaining residual degree is nonnegative since d−k−3>=1 for the stated profiles. The total residual stub number is even: the full sum of high degrees is 444, with 18 cross stubs, 24 matching stubs, and 48 cycle stubs used. Pair these remaining 354 stubs arbitrarily, allowing loops and parallel edges. The high cycle and positive low degrees give connectedness.

Here is a self-contained construction of a connected regular lift of this base with arbitrarily large orders and girth at least six. Choose a spanning tree and orient each non-tree edge, assigning distinct formal generators g_1,...,g_h; reverse orientations have inverse labels, and tree labels are identities. Let W be the finite set of reduced words in the generators of length at most five, including the empty word. For each generator g, right multiplication and free reduction defines a partial bijection on W wherever the resulting word remains in W. Extend that partial bijection to a permutation of W by arbitrarily matching its finite complementary domain and range. Let F be the finite group generated by these permutations (use right actions). Every nonempty reduced word of length <=5 induces a nonidentity permutation, since the partial maps and their inverses send the empty word along the successive reduced prefixes to that nonempty word.

Lift each base vertex to a fiber indexed by F. A directed non-tree edge labeled g connects fiber index h at its tail to hg at its head; tree edges connect equal indices. Reverse edges use inverse labels. This graph is connected, because tree paths allow traversal at fixed index while the non-tree labels generate F. A nonbacktracking closed base walk of length <=5 cannot lie entirely in a tree; its sequence of non-tree labels is nonempty and reduced: adjacent inverse labels would traverse an edge, a reduced tree walk from its head back to itself, and the same edge backward, impossible without an immediate reversal. Thus the label product is nonidentity. With the regular action of F it cannot fix a fiber index. The lift consequently has no loops, no parallel pairs, and no cycles of lengths 3..5. Its degrees (counting loops as two in the base) equal those of the corresponding base vertices. The lifted reserved high perfect matching remains a perfect matching of H.

For arbitrarily large fibers, replace F by F×C_m with m relatively prime to |F|; decorate one non-tree generator with a cyclic generator of C_m and the other generators with identity. Their projections still generate F, and raising the decorated generator to its finite F-order generates the entire C_m factor by coprimality. Thus the decorated labels generate F×C_m. Short nonempty words still have nonidentity F projection, so connectivity and the girth property persist. The construction provides infinitely many connected simple graphs, with M=|F|m, and preserves every low and high exposure count. The local regularity follows directly from girth>=6: overlap of two A_i gives a four-cycle, overlap of A_i with C gives a triangle, and a matching edge linking two different groups would give a 4- or 5-cycle. J=0 as well because a complete matching pair inside a low neighborhood would form a triangle.

These examples do not satisfy the two-low-crossing-neighbor hypothesis of the previous A1 uniform-exposure theorem; lows have no low neighbors. They do not have the A11 low matching or A71 identical-low-neighborhood hypothesis. With each high having at most three low neighbors, A71's displayed forced-hub sufficient budget also fails: if S⊂H and B'⊂L capture each omitted low twice, then 2(4M−|B'|)<=3|S|, so (19/25)|S|+|B'|>=(152/75)M, exceeding 3237M/2500 even before charged residual exposure. This comparison concerns the displayed sufficient criteria, not every possible application of those earlier methods.

## Scope of verification

Exact checker verifies all 173 high profile inequalities and the scalar inequalities used in analytic grouping, and evaluates the rational base and strict sufficient margins. Graph arguments, probabilistic coupling and finite-group cover are proved analytically here; not claimed fully formalized. Source/novelty clearance and independent nonauthor review remain pending. The theorem does not settle graphs with non-independent lows or all independent-low high exposure patterns and overlap rates, and does not resolve the original problem by itself.

Exact companion checker: [check_independent_low_feedback48.py](../sims/check_independent_low_feedback48.py).
