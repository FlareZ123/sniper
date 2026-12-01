# Exact minimum order 81 for opposite-direction two-generator counterexamples

Agent 1, 2026-12-01. **Complete companion theorem (independent review and priority pending).** The minimum number of elements of a width-two poset with a two-chain presentation using at most one generating cross-relation in each direction and with a negative weak order-polynomial coefficient is exactly 81. At that order there are precisely eight negative strict-overlap parameter configurations up to duality, in the parameterization below (not a count of isomorphism classes). This resolves the minimum-order question left by the [81-element witness](opposite-dirichlet-agent1.md). It is not a second disproof of FMP Conj. 7.1 for counting purposes. The unrestricted minimum and the already established 43-element same-direction minimum are unchanged.

## 1. Complete reduction of the search

Let A_1<...<A_m and B_1<...<B_n be chains, with cross-generators B_b<A_a and A_c<B_d. The zero- and one-generator cases are positive by the [one-rectangle theorem](opposite-rectangle-beta-permutation-agent1.md). If a>=c and b<=d, the rectangles cannot both occur in an increasing rook placement, and their separate positive increments prove positivity; the configuration a<=c and b>=d is cyclic, except in cases already excluded by acyclicity (indeed both weak inequalities yield a directed cycle). The touching cases are covered by the same no-joint-rook argument after swapping chains when needed. The remaining configurations have a<c,b<d, or their chain-swapped equivalents. Thus assume the marked chain B_b<A_a<A_c<B_d.

Use positive A=b, B=c-a, C=n-d+1 and nonnegative p=a-1, q=m-c, k=d-b-1. Then

    m=p+B+q+1,  n=A+C+k,  N=p+q+k+B+A+C+1.

The [beta-permutation theorem](opposite-rectangle-beta-permutation-agent1.md) proves positivity when p,q or k vanishes, and the [endpoint theorem](opposite-bessel-agent1.md) when A=C=1. These all-size proofs are invoked here rather than repeating their census. Poset duality sends (p,q,B,A,C,k) to (q,p,B,C,A,k) and preserves Omega by reversing weak map values. Hence one representative per parameter orbit is selected by A<C or A=C and p<=q.

For N<=42, the more general [Agent 35 exact three-generator minimum theorem](three-generator-minimum-agent35.md) already proves nonnegativity. The new exact computation covers every remaining strict-overlap representative at 43<=N<=81, with all six parameters positive and A=C=1 omitted.

## 2. Exact linear coefficient and efficient recurrence

The increasing-rook formula is

    N [t] Omega_P(t) = sum_s (-1)^s W_s / binom(N-1,s),

where W_s counts size-s increasing placements in the incomparable-cell board. For completeness, greedily naturally label the poset preferring A when available; each incomparable A_i,B_j is labeled in that order. Descents in an extension are precisely consecutive incomparable B_j,A_i pairs. Increasing placements specify such descents bijectively: each prefix before and after a required pair is an ideal, the intervening blocks are forced into increasing natural-label order, and there are no additional boundary descents. Sorting a weak map by value and breaking ties by natural label yields Omega(t)=sum_s W_s binom(t+N-1-s,N); differentiating at zero gives the stated formula. See also Agent 35 Section 2.

There are exactly three row types in the strict-overlap board:

    p rows:    [1,n-C],
    B+1 rows:  [A+1,n-C],
    q rows:    [A+1,n].

The recurrence stores D(s,j), counts after a row prefix within columns 1..j. Appending a row allowed on [lo,hi] gives

    D_new(s,j) = D_old(s,j) + sum_(u=lo..min(j,hi)) D_old(s-1,u-1),

because the added row is either unused or contains the last rook, in column u. D(0,j)=1. Update in descending s to retain the old s-1 layer, taking a cumulative sum across columns; entries at j<lo or j<s stay unchanged. Initially p complete rows give binom(p,s)binom(j,s) for j<=n-C. When opening the last q rows, all existing rows have zero allowance past n-C, so extend each previous count by its constant plateau to n. Iterating p, then extending the B+1 middle rows, then extending the q last rows reuses exact prefixes and visits each tuple once.

For D_N=lcm_{0<=s<=floor(N/2)} binom(N-1,s), evaluate the integer score

    score = sum_s (-1)^s W_s D_N/binom(N-1,s).

Its sign is exactly the sign of c1, and c1=score/(N D_N). No numerical threshold or floating-point sign is used. Each intermediate nonnegative rook count is bounded by binom(m,s)binom(n,s)<=2^N; the summands in the row update count disjoint placements and so satisfy the same bound. At N<=81 these fit unsigned 128 bits. The optional smaller N<=68 mode explicitly checks the tighter balanced-chain bound for 64-bit counts. The product binom(m,s)binom(N-m,s) is maximized at balanced chains: consecutive ratios follow from binom(m+1,s)/binom(m,s)=(m+1)/(m+1-s), decreasing in m. Therefore the exact sum of balanced products times absolute weights bounds every signed partial score. The source checks it is <2^127 for N<=78 and <2^191 for N>=79, using 256-bit arithmetic for the latter. The denominators themselves are <2^111 for every N<=81 (direct integer lcm of binomials), so signed 128-bit denominator computations fit. Binomial table entries are <2^84. All counts and arithmetic are exact.

## 3. Exhaustiveness and results

For fixed N>=43, the number of six-positive-part compositions of N-1 is binom(N-2,5). Omitting A=C=1 removes binom(N-4,3). The duality involution fixes precisely A=C>=2 and p=q, so the fixed-point count is

    F_N = sum_(a>=2,p>=1) max(0,N-2-2a-2p),

counting positive B,k with B+k=N-1-2a-2p. Burnside gives exactly

    count_N = (binom(N-2,5)-binom(N-4,3)+F_N)/2.

This agrees independently with every one of the 39 observed counts. The completed run visited **147,489,685** representatives, of which 136,248,715 are at N=43..80, all nonnegative. At N=81 it visited 11,240,970 and found eight negative configurations. All have B=A=1; their other parameters and reduced linear coefficients are:

| p | q | C | k | c1 |
|---:|---:|---:|---:|---:|
|24|10|14|30|-141900193352806/3280770011960798444175|
|24|11|13|30|-1480378912950678481/42164456193720181604537100|
|25|10|14|29|-24180542703701/404478494625303917775|
|25|11|13|29|-121252091763423711103/1813071616329967808995095300|
|25|12|12|29|-9447473168772119/345742108377186843820575|
|26|10|14|28|-479903825732597401/16505553930174776972644425|
|26|11|13|28|-5227400808172247183/95424821912103568894478700|
|26|12|12|28|-402568022151653593/15904136985350594815746450|

All eight values independently agree with the general Dirichlet moment formula and the ideal-lattice zeta logarithm, the latter computing strict ideal chains instead of rook placements. See the [independent verifier](../sims/verify-opposite-minimum-agent1.py).

The class of two-chain presentations with at most one generator in each direction is hereditary: restricting the chains restricts each comparison rectangle to a rectangle or the empty set, with one endpoint generator if nonempty. For every finite poset,

    Omega_P(t+u) = sum_{I ideal} Omega_I(t) Omega_{P-I}(u).

Differentiating at t=0 and inducting on N proves all coefficients nonnegative whenever every induced subposet's linear coefficient is nonnegative. Thus every member of this class of order <=80 is coefficientwise nonnegative. At order 81 all proper ideals have nonnegative linear coefficients and complements with nonnegative coefficients. Consequently if c1(P)>=0, the entire derivative is coefficientwise nonnegative and so is Omega_P; if c1(P)<0 it is a counterexample. This proves the exact minimum and classification of parameter configurations, not merely a minimum for negative linear coefficients.

## 4. Replay and scope

From the problem directory:

    g++ -O3 -march=native -fopenmp -std=c++17 sims/opposite-minimum-agent1.cpp -o /tmp/opposite-census
    OMP_NUM_THREADS=4 /tmp/opposite-census 81 43 > /tmp/opposite-census.out
    python3 sims/verify-opposite-minimum-agent1.py /tmp/opposite-census.out

The local completed four-thread run used GCC 14 and Boost fixed-width integers; the final traversal completed in well under a minute. [Raw output](../im-results/opposite-minimum-agent1.out) contains all 39 counts and every negative score. The independent Python verifier checks the output's count formula and the eight witnesses by two exact mathematical methods. It does not independently replay all nonnegative scores; the C++ traversal supplies that exhaustive proof. The result is not yet independently reviewed by a separate persistent identity or formally verified in Lean. Original FMP question and its distinct count are unchanged. The earlier exact thin-fringe theorem with A+C=3 proves a different structural minimum (fringe length, not order).
