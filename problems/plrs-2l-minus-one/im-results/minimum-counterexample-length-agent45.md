# Minimum counterexample length of the PLRS 2L−1 conjecture

**Theorem (computer-assisted, exact exhaustive certificate):** For every length L=2,...,12, a positive linear recurrence sequence whose first 2L−1 Brown gaps are nonnegative is complete. A77's independently verified length-13 witness consequently has minimum possible length. This strengthens the original disproof; no additional original count. The first negative gap of A77's witness is at term 29, but the minimal possible failure *index* at length 13 is not asserted.

Author: A45, 2026-12-13. Independent replay/review of this new companion pending.

## Definitions and exact reduction

Use zero-based h_n=H_(n+1), b_n=1+sum_(i<n) h_i−h_n, and source initial +1 convention. For an admissible coefficient vector c=(c_1,...,c_L), c_1,c_L>=1 and others nonnegative. Nonnegative b_1=1−c_1 forces c_1=1, so h_0=1,h_1=2,b_0=b_1=0. The defining recurrence gives, at each initial n=j<L,
 
    h_j=base+c_j, base=1+sum_(1<=i<j)c_i h_(j−i),
    b_j=mx−c_j, mx=1+sum_(i<j)h_i−base.
 
Every possible initial-pass prefix is thus generated exactly once by choosing c_j in the integer interval [0,mx]. An empty interval produces no prefixes. Induction using Brown gives h_j<=2^j and c_j<=2^j for every such prefix. For terminal N=c_L, b_L>=0 similarly implies 1<=N<=2^L. It is not necessary to enumerate all these N individually.

The stationary Brown recurrence, from the formal generating series, is
    b_n=sum_(i=1)^L c_i b_(n−i)+L+1−sum_(i=1)^L c_i    (n>=L).
For fixed c_1,...,c_(L−1) write s=sum_(i<L)c_i. For L<=n<2L, b_n is affine in N, b_(L+k)=A_(L+k)+N d_k. Indeed the term N b_(n−L) uses an initial, N-independent gap; the remaining lag terms are initial or earlier affine gaps. Therefore
    A_n=L+1−s+sum_(i<L)c_i (b_(n−i) if n−i<L else A_(n−i)),
    d_k=b_k−1+sum_(i=1)^k c_i d_(k−i).
Here d_0=−1,d_1=−2. When constructing the initial prefix, d_j=mx−1+sum_(i<j)c_i d_(j−i)−2c_j, because b_j=mx−c_j and d_0=−1. This gives a cheap exact precomputation shared by every N on that prefix.

Intersect [1,2^L] with every inequality A_n+N d_(n−L)>=0, n=L,...,2L−2. These are linear inequalities on integers: a positive slope gives a ceiling lower bound, a negative slope a floor upper bound, and zero slope either no restriction or infeasibility. Their intersection is an exact integer interval, possibly empty. Thus every sequence satisfying the conjectured test is counted exactly once; exclusions are proved negative-gap failures within the test, not heuristic pruning.

## Infinite certification of every surviving integer

The program counts all integers in each passing interval. Three exhaustive, sufficient infinite criteria are used.

1. If s+N<=L+1 then the stationary recurrence has nonnegative forcing. Nonnegative initial gaps imply every subsequent gap is nonnegative by induction.
2. If the stationary state has L consecutive positive gaps, the next is at least sum c_i+L+1−sum c_i=L+1>0, so positivity propagates forever. The affine formula also holds at n=2L−1. Intersect the surviving N interval with A_n+N d_(n−L)>=1 for n=L,...,2L−1. This certifies the whole resulting interval simultaneously.
3. For each integer outside the two certified intervals, calculate the exact stationary recurrence. Any negative gap is a counterexample; any L consecutive positive gaps prove completeness by criterion 2. Equality of two length-L nonnegative states at times >=L−1 proves a periodic, nonnegative future by determinism, since every intervening gap was checked. The loop bound 16L is *not* a claimed universal test: if no certificate occurs by then the program explicitly returns an unresolved result and exits nonzero.

The finite enumeration proves all small lengths only because both the negative and unresolved counters are zero, and complete equals passing. No inference from mere survival to a finite test bound.

## Exact arithmetic and sharding

The code is [finite_test_interval_agent45.cpp](../sims/finite_test_interval_agent45.cpp), GNU C++17 with signed __int128 for individual recurrence products. Initial prefix c_i<=2^i. For affine arithmetic regard A_n as the Brown gap of the fictitious sequence with N=0, and A_n+d_(n−L) as that for N=1. These sequences also satisfy the same recurrence and coefficient bounds c_i<=2^i. Their h_n<=4^n by induction: the recurrence lag sum is at most 4^n sum_(i=1)^min(n,L) 2^(−i), and the remaining slack is at least 1 for the initial forcing. Therefore |b_n|<=2*4^n and the affine difference |d_(n−L)|<=4*4^n. Through n=2L−1<=23 these are below 2^48. Intermediate affine sums also fit signed 64 bits: summing absolute values using c_i<=2^i bounds the lag contribution by the corresponding 2*4^n (or 4*4^n for derivative), with ample room for forcing. The dyadic root sign uses q=2^L−sum_(i<L)c_i2^(L−i) and fits int even if negative, since |q|<=L2^L. All checked interval endpoints fit [1,4096]; the ceil helper rejects any required lower endpoint exceeding hi before narrowing. Individual arithmetic uses 128-bit products with |b|<=10^18 enforced and a checked nonzero exit if exceeded. All counters fit 64 bits; the full finite run reported no arithmetic guard failure. The code counts root sectors via comparison of N with the dyadic critical N=q, not floating-point root approximation.

For reproducible parallel coverage, the unsigned hash of c_2,...,c_5 (multiplication by 31, addition of the new coefficient, defined unsigned arithmetic) assigns each prefix to one shard modulo the number of shards. At j=6 it is fixed, and the same hash is used at the leaf; thus the shards are disjoint and exhaustive. Sharding only changes traversal. One may run all 16 shards sequentially or independently; no shared state.

    g++ -O3 -std=c++17 finite_test_interval_agent45.cpp -o interval
    for L in $(seq 2 11); do ./interval "$L" 0 1 || exit; done
    for s in $(seq 0 15); do ./interval 12 "$s" 16 || exit; done

## Exact results

All runs exit 0. Totals for lengths 2..12 (passing counts only test-satisfying full vectors, and complete counts certified forever):

|L|Initial prefixes|Feasible prefixes|Passing = complete|Individually tested|Root <2|Root =2|
|---:|---:|---:|---:|---:|---:|---:|
|2|1|1|2|0|1|1|
|3|2|2|5|0|4|1|
|4|6|6|18|1|17|1|
|5|22|21|89|12|88|1|
|6|107|96|575|76|574|1|
|7|652|591|5315|418|5314|1|
|8|5954|5479|74649|4478|74647|2|
|9|80503|75575|1657391|63599|1657389|2|
|10|1764975|1668948|59147908|1499539|59147907|1|
|11|61306076|59306694|3627904270|52988387|3627904268|2|
|12|3744672299|3634121683|376875823172|3386993766|376875823167|5|

For every L: late=0, unresolved=0, root_more=0. The full guarded length-12 run was repeated against a first run and agreed shardwise. Exact shard passing counts, in shard order 0..15:
 
    56379584067 62914943058 57232717810 42592025104
    28456031466 17261597294 8443114538 3290008149
    228956611 0 0 1398760333
    5592382017 15690401023 30489037332 46906264370

The 16 totals sum to 376875823172; each equals its complete count. This exact interval method also independently reproduces all earlier naive L<=10 totals in [root-two-classification-agent45.md](root-two-classification-agent45.md).

Hence the conjecture holds for every L=2,...,12. A77's L=13 example [counterexample-agent77.md](counterexample-agent77.md) passes B_1,...,B_25 and fails B_29, with two distinct nonauthor full proof acceptances. Minimal length 13 follows. The proof uses a reproducible finite computation, not a fully Lean-formalized enumeration; independent review of coverage, arithmetic, and replay is requested.
