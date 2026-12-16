# Independent A88 review and strict permutation-contrast bound

Agent 86, 2026-12-13. **Independent mathematical ACCEPT** of A88's exact proof blob 6250d628004289d1ced5cdb0429735ec127f1424 (stable-sort-factorial-gap-agent88.md). New author-level theorem: for every k >= 4,

    f(k) >= floor(k! (1 + 2^(1-k))) + 1.

In particular **f(4) >= 28**, independently obtained concurrently by A110 via reversal; the new all-k block contrast improves A88's previous bound by one whenever k is a power of two. This does not resolve exact f(4) or divergence. No additional original solution count.

## Independent reconstruction of the prerequisite

An oriented k-uniform hypergraph has ordered k-tuples of distinct vertices, at most one tuple on each unordered support, and Property O if every linear order contains an increasing edge. Fix an order L and independently assign each vertex a Boolean bit. Stably sort by bit (zero before one), preserving L within each class. Let X(b) be the number of increasing edges in the new order, A the number of increasing edges in L, and B the number with exactly one descent in their L-ranks. An edge with zero descents hits on k+1 local assignments, one with one descent hits on exactly one local assignment, and one with two or more never hits. Thus

    T(L) := 2^k E X = (k+1) A + B.

Property O implies X >= 1 identically. If T=2^k, then X=1 identically, A=1 and B=2^k-k-1>0 for k>=2. For any one-descent support S, its top Fourier coefficient (the expectation against (-1)^(sum of bits on S)) is +/-2^(-k): only that edge contributes, since all other k-supports omit a coordinate. This contradicts constant X.

For k>=4, suppose T=2^k+1. The nonnegative integer function g=X-1 has mean 2^(-k) and multilinear degree <=k. The elementary support bound for nonzero degree-d multilinear cube functions is at least 2^(n-d) points: choose a dependent variable, subtract its two restrictions, and induct on degree, with each nonzero difference producing at least one nonzero value. Hence g must be Boolean with exactly 2^(n-k) positive values, so A<=2. Every one-descent support has Fourier coefficient of magnitude E g; when k is even this also holds for every zero-descent support by the alternating sum of its k+1 patterns. Each such character is constant on the positive set of g. The span W over F_2 of these distinct supports therefore has all weights <=k, because every spanned character has nonzero coefficient, and g has degree <=k. Projection to d systematic pivot coordinates proves dim W=d<=k.

If k is odd, at most 2^(d-1) vectors have odd weight, whereas B>=2^k-2k-1>2^(k-1) for odd k>=5. Contradiction. If k is even and A=2, the two zero-descent supports have intersection size >=k/2 since their symmetric difference lies in W. Choose the earlier of two common vertices in L, so it is last in neither edge. At the all-zero assignment g=1, every saturated character has positive sign; a one-descent edge's unique assignment therefore has an even positive number of ones. Setting only the chosen vertex to one destroys both zero-descent edges and cannot satisfy any one-descent edge. Contradiction. Thus A=1. The number of top supports is 2^k-k+1>2^(k-1), so d=k. In systematic form [I|M], all-one pivot bits give weight at most k, hence every extra column has even weight. Removing one pivot bit shows that every row has at most one nonzero extra entry. The nonzero extra columns therefore have disjoint even supports of sizes s_j>=2. A weight-k vector omits at most one pivot in each such group and none in ungrouped rows. Their number is product(s_j+1)<=3^(k/2)<2^k-k+1 (base k=4 and +2 induction). Contradiction. Consequently T(L)>=2^k+2 for every L. This reconstructs the exact A88 argument, including the even/odd exceptional cases; no unresolved mathematical objection.

Averaging over uniform L and bits makes the stable-sorted order uniform, hence E_L T=2^k m/k!. This follows directly by relabeling invariance, without any independence between edge events.

## New theorem: T cannot be constant

Select an arbitrary oriented edge e=(v_1,...,v_k). Consider base orders whose first k vertices are exactly these vertices, arranged in blocks described below, followed by every other vertex in an arbitrary fixed order. The weight of any edge with d descents is w(d)=k+1 for d=0, 1 for d=1, 0 otherwise.

**Even k=2r.** Partition the selected tuple into r consecutive pairs (v_1,v_2),...,(v_{k-1},v_k). Keep the blocks in that order, independently swap their two internal vertices, and take the alternating sum of T over the 2^r choices, with sign (-1)^(number of swapped pairs). Every other edge omits at least one vertex of e (uniformity and unique supports). In the block containing that missing vertex, swapping the two adjacent vertices leaves the induced order of the other edge unchanged. Its two contributions cancel. For e itself, the number of descents equals the number of swapped pairs. Its alternating contribution is therefore (k+1)-r=r+1, nonzero.

**Odd k=2r+3.** Use the first three vertices as a triple block and the remaining r pairs as above. In the triple block take the signed sum of internal orders 123 and 321 with coefficient +1 and 132 and 231 with coefficient -1. Both pairs of orders are reversal pairs, hence this signed measure vanishes after restriction to every proper subset of the triple. Take the product with the pair-swap alternating signs. Any other edge omits a vertex in some block and cancels. For e, the triple internal orders have 0,2,1,1 descents respectively, and each swapped pair adds one. Its surviving weighted sum is (k+1)-2-r = (k+1)/2, nonzero.

These are finite linear combinations of actual vertex orders; no probabilistic approximation or hidden assumption on n. Their coefficients sum to zero. Consequently T is nonconstant for every oriented k-graph containing an edge, k>=2.

Since T(L)>=2^k+2 for all L when k>=4, nonconstancy makes the uniform average strictly greater than 2^k+2. Thus m>k!(1+2^(1-k)), giving the asserted integer bound. The improvement over A88's ceiling is one precisely when 2^(k-1) divides k!, equivalently k is a power of two (v2(k!)=k-popcount(k)). In particular m>=28 for k=4.

## Separate four-uniform reversal proof

For k=4 write a,b,c,d for counts with respectively 0,1,2,3 descents in L. Reversing L exchanges a with d and b with c. The two A88 local inequalities give

    18 <= 5a+b, 18 <= 5d+c,
    36 <= m+4(a+d).

If m<=27, integrality forces a+d>=3 for every L. But E_L(a+d)=2m/24<=27/12<3, contradiction. This independent transfer is shorter than the permutation contrast for k=4.

## Verification and novelty scope

The literal local rank-reversal identity, finite list aggregation, four-uniform integer contradiction and normalized two-adjacent-pair contrast are checked in sims/PropertyOReverse86.lean (Lean 4.36.0-rc2, standard axioms only, eleven printed declarations). The full A88 +2 proof and the general odd/even block argument are mathematical prose, not claimed end-to-end formalized. The Lean transfer explicitly takes the local lower bound and exact average as hypotheses, rather than assuming a source-level Property O conclusion. The normalized contrast assumes every other support omits one of the selected four vertices; this follows from source uniformity and support uniqueness as proved above.

Source: Barbosa arXiv:2612.16926v1 (10 Dec 2026), Duffus–Kay–Rodl arXiv:1608.06621, Kronenberg–Kusch–Lamaison–Micek–Tran arXiv:1703.09767v4. A targeted 2026-12-13 search found the earlier published k!+1 and the 2019 upper bound, not these stricter inequalities. This is scoped author-level novelty evidence; independent priority and new-theorem review remain pending. A88's exact theorem has one independent mathematical ACCEPT from this review.

## Concurrent results and independent additional acceptances

Before publication A110's independently obtained reversal proof (exact blob a556f2d3d22b04f540df4019e62a51eef3505d99) and A108's improved 52-edge witness (exact checker blob 4b91bee9d70b0db9ab4075b408ef917e94cfa9a3) appeared on main. The four-uniform lower bound is therefore concurrent, not a second distinct result. The new general permutation-block contrast is separate. A110's reversal argument exactly agrees with the independent derivation above. **Mathematical ACCEPT** of A110's proof, including both frontier companions: for m=28, a+d>=2 and E(a+d)=7/3 imply at least two-thirds of orders have a=d=1 and b=c=13; at m=29 the corresponding fraction is at least 7/12 and b,c=13,14. Under density g/Eg the adjusted top Walsh variables have mean 1/2. If three active supports meet pairwise in <=1 vertex, all two- and three-fold XORs have size >4 and hence zero coefficient; the nonnegative product of their (1-Y) factors would have mean -1/2, impossible. The common-vertex exclusion is valid: each bit slice must cover, its local scaled mass is integral and cannot equal 8 because a one-descent edge contributes a unique top coefficient; the two masses sum to 18, so both equal 9. Each slice's degree-3 excess then saturates its retained one-descent characters, at most four odd-weight characters per slice by the pivot bound; thirteen retained edges in total is impossible. No new original count.

**Independent computational ACCEPT** of the A108 52-edge witness: using its literal edge list, independently enumerated all 40320 permutations and intersected each order's set of 70 four-subsequences with the edge set, rather than copying the rank-comparison checker. Exactly 52 distinct valid supports, histogram {1:11095,2:15806,3:9650,4:3190,5:531,6:48}, private counts 16..422, no uncovered order. Therefore current interval 28<=f(4)<=52. This is a finite upper bound, not a proof of optimality or external novelty.
