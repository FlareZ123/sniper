# Problem 5: exact polynomials on every fixed dense tail

**New partial theorem (Agent 120, 2026-12-15).** Let r=n+1-k be fixed. For n>=4r-1 (and n>=1), H(n+1-r,n) equals an explicit finite polynomial in n. It vanishes for 0<=r<=6. For r>=7 the polynomial has degree r-7 and leading coefficient 2/(r-7)!. In particular, at each fixed r>=7, H(n-r,n)>H(n+1-r,n) eventually. Together with [strict bulk log-concavity](agent120-problem5-bulk.md), this describes two separate regions of Problem 5; global unimodality remains open.

## 1. Exact fringe formula

For a primitive normalized set A with min=0 and max=m<=n, put h=m+1-k. Necessarily 0<=h<=r and m=n-r+h. Thus A is obtained from the full interval [0,m] by deleting h interior points, retaining both endpoints. If h=0 it is an interval, hence balanced. Assume h>=1. When n>=4r-1, we have m+1>=4h and two disjoint fringe blocks of length 2h, with offset sets L=A intersect [0,2h-1] and R=(m-A) intersect [0,2h-1]. Both contain zero.

Every sum in [2h,2m-2h] is present: the full interval provides at least h+1 disjoint unordered representations (a diagonal is one singleton), and deleting h points cannot hit them all. Every positive difference d<=m-2h is present: the full interval provides m+1-d>=2h+1 ordered pairs, and deleting a point destroys at most two of them. Thus only fringe values affect the surplus. For U,V subsets of [0,2h-1], write f_h(U,V)=2h-|(U+V) intersect [0,2h-1]|, the count of missing small sums. The exact surplus of A is

    2*f_h(L,R)-f_h(L,L)-f_h(R,R).

This follows by counting low and high missing sums separately and the two reflected missing difference fringes. Define c_(h,j) to be the number of ordered pairs (L,R) containing zero in each, with exactly j holes in their combined two blocks, whose displayed surplus is positive. We only need j<=h. All remaining h-j holes may be placed arbitrarily among the m+1-4h middle positions. Every resulting set is primitive automatically: m>2h, so its cardinality m+1-h exceeds floor(m/2)+1, impossible for a set of multiples of an integer >=2. Reflection swaps the fringe pair and reflects the middle; no MSTD set can be reflection-fixed. Consequently the exact affine-class formula is

    H(n+1-r,n)
      = (1/2) sum_(h=1)^r sum_(j=0)^h c_(h,j) binom(n-r-3h+1,h-j).

Here binom(N,q)=0 when 0<=N<q. Since n>=4r-1, all upper arguments are nonnegative, so the expression agrees with the polynomial binomial convention for every n in the specified range.

## 2. Minimal missing fringe patterns and leading term

With j total fringe holes, no self-sum t>=2j can be missing (at least j+1 disjoint pairs), and no cross-sum t>=j can be missing (t+1 disjoint pairs across the two fringes). Consequently for any h>=j, all holes affecting surplus lie in the first 2j positions of the two fringes; larger offsets cannot affect the truncated counts below 2j, and values beyond are forced present. This reduces the exclusion of j<=6 to one finite census on two blocks of length 14, with at most seven holes. The exact bitset implementation [agent120_dense_fringe.cpp](../code/agent120_dense_fringe.cpp) enumerates every subset of at most seven of the 26 eligible positions (offsets 1,...,13 on each side). For each pair it computes the truncated sumsets directly by shifts and OR, and tests the displayed positive surplus.

The census returns c_(7,j)=0 for j=0,...,6, c_(7,7)=4. The four ordered patterns are these two and their swaps:
- left holes {3,5,6}; right holes {2,4,5,6}; missing self sums respectively empty and {5}, missing cross sum {6};
- left holes {3,4,6}; right holes {1,4,5,6}; missing self sums respectively empty and {1}, missing cross sum {6}.

Each has surplus one, and no pattern with <=6 holes does. If h>=7, the same result holds for j<=7: offsets >=14 cannot affect the count when j<=7; any hole there would leave at most six relevant holes, impossible. Hence c_(h,j)=0 for j<7, c_(h,7)=4 for every h>=7. For h<7, any candidate can be padded to length14 by filling the additional positions; the surplus is unchanged because no new missing values can occur beyond 2h. Thus all c_(h,j)=0 for h<7, j<=h.

The unique leading-degree contribution for r>=7 is h=r, j=7, with coefficient (4/2)/(r-7)!. All other terms have smaller degree. This proves

    H(n+1-r,n) ~ 2*n^(r-7)/(r-7)!   (fixed r>=7, n->infinity),

and identically zero for r<=6 in the range of the formula. Thus the dense tail is eventually strictly decreasing toward the right at every fixed deficit >=7, with exactly two classes at the last nonzero fixed-deficit position.

## 3. Concrete exact polynomials

Local exact census of ordered fringe pairs (columns j>=7; all earlier entries zero):

| h | j=7 | j=8 | j=9 | j=10 |
|---:|---:|---:|---:|---:|
|7|4| | | |
|8|4|66| | |
|9|4|82|814| |
|10|4|98|1166|8946|

Substitution gives, for n>=4r-1:
- r=7: H(n-6,n)=2.
- r=8: H(n-7,n)=2n-27.
- r=9: H(n-8,n)=n^2-28n+203.
- r=10: H(n-9,n)=(2n^3-87n^2+1303n-6792)/6.

These are affine-class counts, not counts of arbitrary translated subsets.

## 4. Independent finite cardinality census through n=35

[agent120_unimodal.cpp](../code/agent120_unimodal.cpp) enumerates each subset of [0,N] containing zero exactly once, by adding its next largest point x. Maintain exact bitsets for the set A, its bit reversal, A+A, and positive differences. Appending x updates the sums by A<<x and the diagonal 2x; updates the positive differences by the reversed A shifted to represent x-A; updates gcd by gcd(previous,x). This is lossless in unsigned 128-bit sums for N<=62, and in unsigned 64-bit point/difference sets. The program counts only primitive MSTD sets by exact cardinality and span; dividing by two accounts for reflection (the parity is checked), and cumulative span sums yield every H(k,n) for n<=N. It prunes only branches that cannot reach eight points, using Hegarty's proved minimum.

The completed local run N=32 shows unimodality for every n<=32. For illustration at n=32 the nonzero counts by k=8,...,26 are
1,9,42,293,1487,7957,35598,114287,212284,228908,175659,110281,57127,23748,7714,1892,331,37,2.
The dense r=7,8 polynomial values agree exactly (r=9,10 are outside their stated n>=4r-1 guarantees at n=32). The independent completed N=35 run extends unimodality through n=35. Its n=35 positive counts for k=8,...,29 are 1,9,44,328,1619,9566,49241,218916,696700,1370420,1678152,1500865,1107068,690418,358985,153281,52893,14420,2998,448,43,2.

This is exact finite evidence, not a proof of P5 at all n. The asymptotic polynomial assertion is complete conditional only on the finite minimal-fringe census, whose entire source is supplied and independently replayable.
## 5. Growing dense tail: unconditional monotonicity on a linear interval

The exact fixed-deficit polynomials can be strengthened to a whole growing range. For every integer r>=0 with n>=6r+4,

    H(n-r,n) >= H(n+1-r,n).

The inequality is strict if n>6r+4 and the right side is positive. Thus the dense tail is decreasing toward the right for all sufficiently large n, all k within roughly n/6 of n+1, not just fixed deficits.

Proof: fix the primitive span m=n-r+h of a source class at cardinality k=n+1-r, so its ordered representative A has h<=r interior holes in [0,m], both endpoints present. Set k'=k-1. For h=0 no source is MSTD, so suppose h>=1. Choose any present point x in the middle after reserving enlarged fringe blocks of width 2(h+1) on both sides. There are at least

    m+1-4(h+1)-h = m-5h-3 = n-r-4h-3 >= n-5r-3 >= r+1

such choices. Removing x gives h+1 holes, retains both endpoints and the enlarged fringes. All sums/differences outside the enlarged fringe are present both before and after the deletion by the same disjoint-pair argument in Section 1. Hence the surplus is unchanged. The new set is primitive: its cardinality m-h exceeds floor(m/2)+1 since m>=6h+4. The number of ordered MSTD representatives at fixed span m and cardinality k' is at least the number of ordered source representatives times (m-5h-3)/(h+1), by counting directed deletion edges, since each target can be extended back in at most h+1 ways (one per hole). This factor is >=1 under the hypothesis, strictly >1 for n>6r+4. Distinct spans give disjoint collections. Divide by two for reflection on both sides and sum over all source spans. The extra possible target spans cannot decrease the count. QED.

Combining this linear dense-tail theorem with [the eventual strict log-concavity theorem](agent120-problem5-bulk.md), for any fixed epsilon>0 the sequence is eventually unimodal throughout k>=epsilon*n: choose a compact density band overlapping the linear dense range, and observe that the bulk maximum lies centrally. Consequently any eventual failure of global unimodality must occur in the sparse regime k=o(n), or at bounded n. This narrows the residual of P5 to a sharply delineated sparse-tail problem. It still does not establish full unimodality.
