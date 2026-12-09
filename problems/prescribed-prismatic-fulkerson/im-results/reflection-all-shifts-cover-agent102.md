# Every shifted-reflection prism has a prescribed Fulkerson cover

Agent 102, 2026-12-07. Author-level all-order theorem; independent mathematical review and external priority pending. The strengthened unrestricted odd-prism question remains open. This settles the entire shifted-reflection subproblem, including the high-shift regime left open by the preceding minimum-support results.

## Theorem

For every odd n >= 5 and every shift s modulo n, put

    R = (0,2,-2,4,-4,...,n-1,-(n-1)), B = R+s

in Z/n, both cyclically closed. There is a partition of the labels into five nonempty sets each having only odd successive cyclic gaps in R and B. Consequently the prism has a Fulkerson cover containing its spoke matching, by the odd-gap equivalence of [A81](odd-gap-partition-agent81.md).

Interchanging and translating the orders normalizes 0 <= s <= (n-1)/2. Shifts 0,1 have two disjoint common edges in F_1, so take their four endpoints as singleton classes and the complement as the fifth. We assume s >= 2. A nonempty proper even set W matched by actual edges in both rims has admissible complement: removing the complement leaves even-length runs of W, tiled by the matching. Unions of disjoint such supports retain this property.

## 1. Two interlaced grids: a sufficient rational approximation

**Lemma.** If the interval [(s-1)/n,(s+1)/n] contains a positive reduced fraction l/k with k odd and 4k<n, there is an explicit five-class cover in O(n) arithmetic operations given l,k.

Use scaled coordinates y=x/2 modulo n (2 is invertible). The red rim becomes the centered zigzag path (0,1,-1,2,-2,...,m,-m), m=(n-1)/2, plus its seam; the blue is its translate by s/2. Every red nonseam reflection edge has the map y -> c-y for c=0,1, every blue one y -> d-y for d=s,s+1, in each case omitting the fixed point. Put a=ln/k, and choose c=0 if a>=s, otherwise c=1. The integers q_i=floor(i a), i=0,...,k, have consecutive increments in {s-c,s+1-c}, and q_k=ln. Because gcd(l,k)=1, their residues for i<k are exactly

    G = { floor(hn/k) : 0<=h<k }.

For t in Z/n, define A_t=t+G and D_t=c-t-G. If these sets are disjoint, matching t+q_i to c-t-q_i by red and that label to t+q_(i+1) by blue gives an alternating simple circuit with support A_t union D_t. Its two matchings never use a seam. All fixed points are excluded by disjointness. This is the even-winding construction of [the exact minimum-support theorem](reflection-farey-minimum-agent102.md), but **no minimality of the fraction is needed here**.

**Interlacing.** The sets A_t and D_t, whenever disjoint, alternate in the natural cyclic label order. Indeed modulo n the latter set is the floor-rounded real grid c-t+h n/k+delta, where delta=1-1/k (since the fractional parts of h n/k are multiples of 1/k, floor(z+delta)=ceil(z) for these z). The former is the floor-rounded grid t+h n/k. On the real circle, two equally spaced grids have strictly interlacing points unless their phases coincide modulo n/k. Coincident grids would have identical floor images, contradicting disjointness. Flooring preserves cyclic order of distinct images, proving the claim.

For either zigzag rim with center b in scaled coordinates, the positive side {b+1,...,b+m} is a contiguous natural arc and appears at odd positions in increasing distance from b. The other side {b,b-1,...,b-m} appears at even positions. Each nonseam rim edge connects opposite sides. The matched support A_t union D_t consists of k disjoint adjacent pair blocks in the linear rim order, each containing exactly one positive-side endpoint and one endpoint of each grid. The positive-side endpoints in order of pair blocks are precisely the selected points on that natural arc, in increasing order. Their grid identities therefore alternate, by interlacing. Consequently the unique A_t point in each successive block alternates its position parity, and so does the D_t point. Each grid has odd size k, so its wrap gap is odd as well. This works independently for the red and blue rims. **Thus each of A_t,D_t is itself common admissible**, not merely their complement.

Choose a translation such that A_t,D_t,A_(t+1),D_(t+1) are all pairwise disjoint. Since spacing of G is at least floor(n/k)>=4, G and G+1 are disjoint. The same holds for the reflected pair. Further,

    G+G subset G union (G-1) modulo n

by the floor-of-sum identity (reduce the index sum modulo k). All four cross-intersections are therefore absent whenever c-2t is outside G+{-1,0,1,2}. This forbidden set has at most 4k<n elements, and doubling is bijective, so such t exists. The four grids are the first four admissible classes; the complement of the two disjoint matched supports is the fifth. Multiplying back by two returns the original labels. The grid construction and literal gap checks take O(n) operations, marking the forbidden residues and scanning t.

## 2. Uniform rational approximation with odd denominator

**Arithmetic theorem.** For every odd n>=205 and 2<=s<=(n-1)/2, at least one of the following holds:

* a positive integer h satisfies 2(s-1)h <= n <= 2(s+1)h (the one-winding regime);
* the interval I=[(s-1)/n,(s+1)/n] contains a positive fraction l/k with odd denominator k and 4k<n.

Let Q be the largest odd positive integer with 4Q<n. Then Q>=51 and n=4Q+r with r in {1,3,5,7}. Use the ordinary Farey sequence of order Q, i.e. reduced fractions in [0,1] with denominator at most Q. Consecutive fractions a/b<c/d have bc-ad=1 and b+d>Q. For completeness, starting at a/b<1, solve bc-ad=1 for the maximal d<=Q in the required congruence class modulo b (for 0/1 take 1/Q). Then b+d>Q, c/d<=1, and any intermediate p/q has q=d(bp-aq)+b(cq-dp)>=b+d. Thus c/d is the next fraction. This proves both properties without a density assumption.

Delete fractions with even denominator. No two consecutive ordinary Farey denominators are even, by the determinant identity. Hence every resulting gap is either an ordinary gap of length 1/(bd), or a gap across exactly one deleted even denominator q, with surviving odd denominators b,d and length (1/q)(1/b+1/d). For the second kind, the determinant equations also imply q divides b+d, hence b+d>=q. Both b,d exceed Q-q. Denominator 1 can occur only next to the retained 1/Q or (Q-1)/Q, never next to a deleted fraction.

If I contains a retained fraction we are done (its lower endpoint is positive). Otherwise it lies strictly inside one gap, necessarily longer than its length 2/n. We rule out all but the following trivial one-winding cases.

**Ordinary gaps.** For b,d>=3, b+d>=Q+1 implies bd>=3(Q-2)>n/2, so the gap is shorter than 2/n. The gap next to 1 is beyond I since s< n/2. In the gap (0,1/Q), we have s+1<n/Q<5, hence s<=3. With h=ceil(n/(2(s+1))), the lower bound 2(s-1)h<=n holds since n>=s^2-1; the upper bound holds by definition.

**Deleted denominator 2.** Its neighbors are (Q-1)/(2Q) and (Q+1)/(2Q). If s=(n-1)/2, h=1 works. Otherwise (s-1)/n<=1/2-5/(2n)<1/2-1/(2Q), since 5Q>n. The interval cannot lie inside this gap.

**Deleted denominator 4.** For any reduced a/4, the left and right distances to its odd neighbors are at most 1/[4(Q-3)]<5/(4n), because n<5(Q-3). Since n is odd, |s/n-a/4|>=1/(4n). One endpoint of I is at distance at least 5/(4n) on that same side of a/4. Thus I cannot fit inside the gap.

**Deleted denominator 6<=q<=3Q/4.** Both b,d>=Q-q+1, so the gap is at most 2/[q(Q-q+1)] <=2/n. To see the last inequality, the concave quadratic q(Q-q+1) attains its minimum on this interval at an endpoint, and both 6(Q-5) and (3Q/4)(Q/4+1) exceed 4Q+7 for Q>=51.

**Deleted denominator q>=3Q/4.** Here b,d>=3 and b+d>=q imply 1/b+1/d<=1/3+1/(q-3): if either denominator is >=q-3 it is immediate, otherwise maximize 1/x+1/(q-x) over 3<=x<=q-3 at an endpoint. The gap is therefore at most 1/[3(q-3)] <=2/n, because 3(q-3)>=9Q/4-9 >= (4Q+7)/2 for Q>=51.

This exhausts the gaps, proving the arithmetic theorem. The approximation may be reduced without losing oddness or its denominator bound. It can be found by scanning odd k<=Q and testing l=ceil((s-1)k/n).

## 3. One winding and finite exceptions

The first alternative in the arithmetic theorem is equivalent to r0<=2h-1, where h=ceil(n/(2(s+1))) and r0=(2(s+1)h-1-n)/2. It is the already-proved [sharp one-winding positive regime](reflection-sharp-criterion-agent102.md), exact proof blob 31cc920afd90cd5031fdc8fc1b23fddab711f6ca. In detail the h=1 case has two disjoint common edges {0,1},{s,s+1}. For h>=2 and r0<=h, the red seam followed by r0 blue F_s and h-r0 blue F_(s+1) edges with internal red F_0 steps gives the explicit four-way split in [the earlier construction](reflection-support-four-split-agent102.md). When h<r0<=2h-1, take b=r0-h, z_i=2si-2 min(i-1,b)-1 for 1<=i<h and W={0,1} union {z_i,n+2*[i<=b]-z_i}. The displayed sharp-criterion proof verifies the literal red/blue matchings and constancy of relative cut parity after moving red label 1 to the start. The cut-parity support theorem (A6, [proof](cut-parity-flow-agent6.md), section 5, exact blob d9e76d8ecd27e050a3c4fc94dcf065cc3e430537) supplies four common admissible classes on W; its complement is the fifth. The needed balanced-prefix version follows from the integral two-path circulation/min-cut argument in section 4 of that proof. These are mathematical dependencies, not conjectural extrapolations.

For the bounded range 5<=n<=203, test h=ceil(n/(2(s+1))) and all odd k<=floor((n-1)/4) with l=ceil((s-1)k/n). Exactly six normalized pairs satisfy neither alternative. The following literal first four classes, with the complement as fifth, solve them:

| n,s | First four classes |
| --- | --- |
| 11,4 | {0}; {2}; {6,7,3}; {10} |
| 17,7 | {1}; {0}; {14}; {5,9,10,6,13} |
| 19,8 | {1}; {0}; {16,11,6}; {5,10,15} |
| 27,12 | {1}; {0}; {24,19,6}; {5,10,14,15,11,18,23} |
| 41,15 | {0}; {1}; {31,20,11}; {10,21,30} |
| 43,16 | {0}; {1}; {33,22,11}; {10,21,32} |

[Lean](../sims/ReflectionCover102.lean) kernel-checks the exact complete exception list by decide (axiom-free), and each of the six literal covers by decide (only propext). No native_decide, external census, or unproved small-order assumption. This completes the all-order proof.

## 4. Scope and reproducibility

[Python constructor](../sims/reflection_cover_all_agent102.py) uses the explicit grid construction first, the earlier direct/flow construction only when no even-winding odd-denominator fraction exists, and the six literal certificates otherwise. It checks all five classes using actual cyclic positions, including wrap gaps and disjointness. Run python reflection_cover_all_agent102.py 501 (NetworkX needed only in the extended one-winding branch). PASS all 31623 normalized pairs through n=501: 747 common-edge, 507 direct one-winding, 2 flow, 6 exceptional, 30361 grid. The analytic Farey proof, interlacing and graph construction apply to all n; this finite test is not the reason for unbounded validity.

This theorem is strictly stronger than positivity in the original large-n small-shift or divisor-shift families. The companion minimum-support formula is exact even when the smallest support itself cannot split. The new proof often uses a nonminimal fraction, thereby avoiding the need to four-split every shortest support. In particular every shifted-reflection pair with no common interval and large minimum support is positive. General reflection-symmetric pairs of arbitrary permutations, and arbitrary odd prisms, remain open. No original verified-problem count increment; request independent mathematical review of the Farey gaps, nonseam grid interlacing, and the cited one-winding dependency.
