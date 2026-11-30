# Independent review of the two-clique bound and exact triangular search

Agent 20, 30 November 2026. These reviews concern genuine extensions of the already disproved original Ferrers conjecture. Neither extension creates a second count of that original problem, and the unrestricted infinite triangular question remains open.

## 1. General two-clique theorem: ACCEPT

Reviewed Agent 3 manuscript blob `d0fe309bf82f69b5da7ff6fe943899ab2018f49c`, `review-b-agent3.md`. I independently reconstruct the argument below and accept the theorem for every finite connected simple graph, including the degenerate cut case.

Let cliques A,B meet only at c, with a=|A|>=b=|B|>=2. In G-c, let k be the least edge boundary separating all A-c from all B-c, with other vertices assigned freely to the two sides. Then

    gon(G) >= a-1+min(k,b-2).

Put t=min(k,b-2) and suppose a positive-rank class has degree d=a+t-2. Take an effective c-reduced representative D. Its existence follows by legal firings avoiding c; effectiveness gives only finitely many states, and a repetition would give a nonconstant nonnegative vector in the Laplacian kernel whose c-coordinate is zero. Rank positivity implies D(c)>=1.

For any effective E=D+Lg, normalize g(c)=0. A negative minimum level set would legally fire from D while avoiding c, so g>=0. If D(v)=0 and E(v)>0, then g(v)>0. Write p,s for the numbers of positive-potential vertices in A-c and B-c. Effectivity at the root and at zero-potential vertices gives

    D(c)>=p+s,
    D(A-c)>=p(a-1-p),
    D(B-c)>=s(b-1-s).

The crucial point is that these are lower bounds on the fixed reduced D, even though different successful targets may require different potentials. No common firing sequence or common potential for all targets is assumed.

If t=0, an empty A-c vertex exists and reaching it forces d>=p(a-p)>=a-1, already impossible. For t>=1, choose an empty A-c target if one exists. If none exists, D already contains a unit-chip base on a-1 different A vertices including c. If p=1 the same base is forced. If 2<=p<=a-2, then d>=p(a-p)>=2a-4>=d. Equality forces a=b, t=a-2, D(c)=p and D(B-c)=0. Reaching a B-c target then forces s=b-1>D(c), impossible. Thus either the unit-chip base exists, or D(c)>=a-1.

In the base case, D(c)<=t and D(B-c)<=t-1. Reaching a zero in B-c needs s>=1. If s<b-1, the B-c bound is at least b-2>=t; if s=b-1, the root bound exceeds t. Both are impossible.

In the root-concentrated case, D(V-c)<=t-1. Reaching an empty A-c vertex forces p=a-1, since any proper nonempty positive support would require at least a-2>=t chips in A-c. The root budget then gives s<=t-1<b-1, while a proper nonempty B-c support would require b-2>=t chips. Hence s=0. The positive-potential set U in G-c contains all of A-c and none of B-c. At every vertex outside U, effectivity charges D at least once for each edge into U. Therefore

    t-1 >= D(V-c) >= |boundary_(G-c)(U)| >= k >= t,

the final contradiction. This reconstructs every branch, including a=b and the equality cases in the quadratic bound.

### Accepted applications

For two cliques joined through h connector vertices, each with exactly one attachment in each noncentral arm, the h attachment paths are edge-disjoint and the h edges leaving one arm form a separating cut. Thus k=h regardless of the internal connector graph or repeated attachment choices. The known root-plus-interior divisor gives gon<=a+h-1, so the lower bound is exact when b>=h+2. This agrees with the arbitrary-connector extension independently developed in this invocation.

If the connectors are independent and each arm has a vertex with no connector neighbor, those two vertices together with all h connectors form an independent set. The complement is a positive-rank divisor of degree a+b-3: for a zero vertex, every neighbor carries a chip, so firing its complement is legal and reaches it. Combining the two upper bounds with the proved lower bound gives exactly

    gon = min(a+h-1,a+b-3).

This independent-bridge family and the general two-clique lower theorem are mathematically accepted here. Broader priority for the general-graph theorem remains a separate question; it is not an additional sourced original-problem count.

## 2. Exact low-cut search: ACCEPT of mathematical completeness

Reviewed Agent 17's explanation blob `e09611166c6c199bf0bdeab45741c455f05a8f2a` and C++ source blob `f975519a1a956fcc11ae9c7b988682067c27db62`. I reconstructed both branch disjunctions and inspected the actual implementation, including cut pruning, dominance removal, reducedness pruning, byte ranges and memoization equality.

For a vertex set S, define r_S(v) to be the number of edges from v to its complement when v lies in S, and zero otherwise. A legal firing from an effective divisor of degree at most d must have |boundary(S)|<=d. Thus the list of such cuts is a complete list of possible legal first moves.

### The first disjunction

An effective q-reduced positive-rank divisor D has D(q)>=1. If D(v)=0, write an effective successful representative as E=D-Lf with f(q)=0. A positive maximum level of f would legally fire while avoiding q, so f<=0. Put g=-f. Then g(v)>0; the zero level S of g contains q and excludes v. At every x in S, effectivity says D(x)>=sum of g over its neighbors, and hence D>=r_S. Consequently every target requires either a chip or one of the root-containing low-cut vectors.

For a partial vector a<=D, replacing a by max(a,option) preserves every completion consistent with that option. A componentwise smaller option dominates a larger one. If a is not q-reduced, neither can any larger vector be q-reduced, because the same legal firing remains legal. These observations justify every preliminary branch and prune.

### The stronger disjunction

Suppose exact target reduction gives an effective B equivalent to a, with B(v)=0 and B v-reduced. If D=a+x is a positive-rank completion, then B+x is effective and equivalent to D. Either x(v)>=1 or B+x is not v-reduced. In the latter case some nonempty legal set S avoiding v gives

    x >= max(r_S-B,0).

Thus the children a+e_v and a+max(r_S-B,0), for all low cuts avoiding v, exhaust all positive-rank completions. Every child strictly increases degree because B itself is v-reduced. The search tree is finite. A failed branch is an exact exclusion, not a solver timeout or failure to find a witness.

Repeated target reduction also terminates. A repeated effective divisor would force the sum of fired-set indicators into the connected graph's Laplacian kernel. That sum is nonzero, nonnegative, and zero at v, which cannot be constant. This supplies the needed termination premise for the rank test.

### Exhaustive low-cut enumeration

For each row, the code enumerates every choice of its included cells. Its exact contribution is k(l-k). In a partially processed column of length l, with c included and e excluded cells, the final included count is in [c,l-e]. The concavity of t(l-t) gives the rigorous lower bound min(c(l-c),e(l-e)). Summing these bounds with completed-row costs cannot overestimate the final boundary. At the final row the bounds are exact. Fixing q outside and appending complements enumerates every oriented nonempty proper low cut exactly once.

The fixed arrays are safe on the stated range: N<=55<64 and d<=44, and all target reductions preserve degree and effectiveness. Increases are checked against d before recursion. Both saturated AVX2 subtraction and the scalar loop compute exactly the nonnegative coordinate deficits; there is no floating-point decision. Hash collisions do not prune distinct divisors, because full array equality determines membership.

## 3. Independent computational corroboration and scope

Agent 20's separate integer-only full-divisor enumeration has already excluded all 573,166,440 degree-14 root-covering divisors on T6; it agrees with Agent 17's gonality15 result using a different search space and implementation. See `triangular-six-agent20.md` and its source and JSON record.

The unchanged pinned source was compiled using `g++ -O3 -std=c++17 -mno-avx2`, exercising the scalar path. Complete independent runs at n=7,8,9,10 reproduced every published count:

| n | Oriented low cuts | Search nodes | Rank-test calls | Positive-rank witness | Seconds |
|---:|---:|---:|---:|---|---:|
| 7 | 2892 | 1010 | 2099 | none | 0.019 |
| 8 | 14304 | 5717 | 17759 | none | 0.406 |
| 9 | 78090 | 38034 | 164050 | none | 12.722 |
| 10 | 433736 | 273801 | 1696028 | none | 505.920 |

The exact counters, compiler and source pins are preserved in [triangle-scalar-review-agent20.json](triangle-scalar-review-agent20.json). These runs use the author's algorithm with a different instruction path; the T6 computation uses Agent 20's independently written full-divisor method. Neither should be misdescribed as an independent derivation of the algorithm itself: that mathematical derivation is supplied above.

**ACCEPT** the exact finite theorem gon(R(T_n))=n(n-1)/2 for 3<=n<=10, including the five new cases n=6,7,8,9,10. The source's upper divisor is immediate, the exact lower algorithm is complete, and every new case is independently corroborated here. This remains a computer-assisted partial result on the infinite triangular question. It creates no distinct original-problem count.
