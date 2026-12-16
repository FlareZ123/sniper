# Faster exact counting and superquasipolynomial fibers (A88)

Author-level extension of the original A62 complete enumeration. Pending independent review; no extra original-problem count. Let f(k) count connected nonisomorphic threshold graphs with adjacency spectral radius k in positive integers, and K=k(k+1). The canonical recurrence is that of the verified A62/A115/A88 proof. This companion has two new conclusions.

## 1. Bidirectional exact counting with a smaller exponent

For r=K/p the state starts at r=K. Every transition with nonnegative integer a has

    s = K(r−a)/(K+r−a),       r = a + K s/(K−s).

A path stays in [k+1,K] and decreases strictly. At any integral r it may terminate with last block a_c=r−k>=1. Distinct complete paths (including all edge labels a) yield distinct canonical words.

Choose any integer cutoff C with k+1<=C<=K. Enumerate prefix paths starting at K staying in r>=C. Their count at each state r includes multiplicity: different paths ending at the same rational state need not represent the same graph. Count directly all prefix paths with integer terminal r. If C<K, the prefix child condition s>=C is equivalent to r−a>=KC/(K−C), so enumerate exactly 0<=a<=floor(r−KC/(K−C)). If C=K there are no prefix children.

For each integral terminal s in [k+1,C), enumerate backward paths while staying strictly below C. For a suffix node s, let v=Ks/(K−s). A predecessor in the prefix region is possible iff its state r has the same fractional part as v and r>=v; its edge label a=r−v is then a uniquely determined nonnegative integer. Thus aggregate prefix multiplicities by reduced fractional part, sort the integer parts, store suffix sums, and for each suffix visit add all eligible prefix counts by a single binary search. For other predecessors staying in the suffix region enumerate a>=0 with v+a<C. This is finite. A complete path not entirely in the prefix region has a unique crossing edge, so this procedure counts it once and only once. The proof does not assume that different labels or paths have distinct r.

### Bit-time bound

For k>=5 take C=4(k+1), so prefixes have p<=k/4. For a prefix length c the weighted inequality gives sum_(i<c) i²a_i<=K(k/4−c)<=B=Kk/4. Put

    H = (sqrt(pi)/2) zeta(3/2).

For any t>0 the total number of nonnegative sequences of fixed length under square-weight budget B is at most

    exp(tB) product_(i>=1)(1−exp(−t i²))^(-1)
    <= exp(tB+H/sqrt(t)).

The second inequality follows by expanding the log and applying the Gaussian integral to the decreasing summands. Minimize at t=(H/(2B))^(2/3). Multiplying by at most k lengths gives prefix count at most k exp(3(H² B/4)^(1/3)).

A backward step in the suffix region increases r by a+v−s, and

    v−s = s²/(K−s) >= (k+1)/(k−1) > 1

for k>1. Thus on every suffix the sum of positive integers a+1 is less than C−(k+1)=3(k+1). The number of all ordered compositions of any total at most B' (including empty) is 2^B'. There are O(k) possible integral terminals. Consequently suffix visits are at most O(k) 2^(3(k+1)).

As in A62, each rational along a path has O(k log k) bits (forward or backward Möbius map multiplies unreduced numerator/denominator by polynomial-in-k coefficients, including the integer label a<=K). Prefix multiplicities and final count have O(k) bits by the original exp(O(k)) enumeration bound. Use comparison sorting of the rational residue/integer-part records, aggregate counts and prefix-suffix sums, and binary search both levels. Each visit and comparison has polynomial bit cost, and logarithm of the number of records is O(k). Thus a deterministic implementation counts the entire fiber in

    exp((C_*+o(1)) k) bit time,
    C_* = max(3(H²/16)^(1/3), 3 log 2)
        = 2.0835388634... .

This is a count-only algorithm; it does not claim that outputting all individual words or all generating-polynomial monomials has this same exponent. The implementation uses Python hash tables for convenience; the comparison-sorted version above gives the deterministic worst-case bound. The numerical constant is illustrative; the exact expression is the bound.

### Exact reproduction and new counts

[sims/bidir88.py](../sims/bidir88.py), exact blob af7c1508ac8dce80c01d682c0f94393763d95fc8, uses reduced integer numerator and denominator, integer floor bounds, sorted integer parts and suffix sums. It exposes the cut as a parameter; the default is min(K,3(k+1)) (a practical rather than asymptotic balance). No external graph/spectral library or floating-point arithmetic is used.

    python3 bidir88.py 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19
    python3 -c 'from bidir88 import count; print(count(20,73))'

Local results (columns: k, f(k), prefix visits, suffix visits, distinct prefix states):

    1       1       1        0       1
    2       2       1        3       1
    3       4       1       18       1
    4       5       1       41       1
    5      10       1       86       1
    6      11       2      181       2
    7      16      16      368      16
    8      45      30      760      30
    9      87      48     1545      47
    10     23     195     3155     187
    11     83     587     6471     559
    12     71    1272    13296    1243
    13     44    3230    27269    3100
    14    690   10216    55849    9820
    15   2013   27441   114466   26262
    16     98   67352   234018   66170
    17    249  190199   479575  184698
    18    230  546538   983216  537772
    19    470 1447008  2010394 1414133
    20  26239  646739 23757078  622982

Index 20 uses cut 73 rather than the default. The original counts through 14 agree exactly. No count for k>20 is asserted here.

## 2. A superquasipolynomial subsequence via consecutive divisors

For k>=2 define

    S(k) = {p : 2<=p<=k, p(p−1) divides K}.

It is nonempty since K is even. Let d=max S(k). For any subset of S(k) excluding d, choose its elements in increasing order between the initial 1 and terminal d, giving a strictly increasing integer sequence p_1=1,...,p_c=d. For i<c set

    a_i = K/p_i − K/(p_(i+1)−1),
    a_c = K/d − k.

These are nonnegative integers (terminal positive), since both denominators divide K and p_(i+1)−1>=p_i. Moreover

    1−a_i p_i/K = p_i/(p_(i+1)−1)>0,
    1+p_i/(1−a_i p_i/K) = p_(i+1).

The positive recurrence accepts every sequence. Distinct subsets give distinct words, since the initial p=1 and labels deterministically recover the p sequence. Therefore the exact lower bound is

    f(k) >= 2^(|S(k)|−1).

This extends the previous contiguous-divisor lower family without requiring all intervening integers to divide K.

For integer n>=2 let κ(n)=#{j>=1: j(j+1) divides n}. Each such j contributes p=j+1 to S(n), because n divides K=n(n+1) and p<=n. Consequently

    log_2 max_(1<=k<=X) f(k) >= max_(1<=n<=X) κ(n)−1

for X>=2. Use Balog, Erdős and Tenenbaum, *On arithmetic functions involving consecutive divisors*, J. Number Theory 49 (1994), 76–89, Theorem 2, equation (1.7), p.78; source PDF https://tenenb.perso.math.cnrs.fr/PPP/Arith%2Bconsec-div.pdf (directly inspected, including p.78 image, 2026-12-12). Their theorem states for sufficiently large X

    max_(n<=X) κ(n) > (log X)^(log_3 X/(9 log_4 X)),

where log_j are iterated natural logarithms. Applying this known theorem to the new threshold-path injection gives

    max_(k<=X) f(k) > 2^((log X)^(log_3 X/(9 log_4 X))−1).

The exponent log_3 X/(9 log_4 X) tends to infinity. In particular for every fixed A>0 the running maximum eventually exceeds exp((log X)^A); choosing maximizers along X→∞ yields a subsequence of indices with f(k) exceeding every fixed quasipolynomial bound. This rules out a uniformly quasipolynomial algorithm that explicitly lists every graph (independent of how efficient membership tests are). It does not show that counting alone requires superquasipolynomial time, and it does not establish exponential-in-k lower growth or a matching asymptotic.

A self-contained weaker route replaces the cited theorem by elementary lcm and Mertens estimates. For m large let k=lcm(1,...,m), X=m^α, 1<α<sqrt(e). Integers up to X failing to divide k are multiples of a prime power q^a>m. For primes q>m their proportion is at most sum_(m<q<=X)1/q=log α+o(1), and prime powers a>=2 contribute o(1) by the convergent sum of all 1/q^a. Hence the number of consecutive pairs in [1,X] both dividing k is at least (1−2log α−o(1))X. Consecutive integers are coprime, so their product divides k. Also k>=m(m−1)>X and log k=O(m) by the standard Chebyshev estimate. The same injection proves log f(k)>=c_α (log k)^α on this explicit lcm subsequence. This version only needs classical prime estimates; the stronger Balog–Erdős–Tenenbaum consequence above is the main new lower result.

## Review status

The counting algorithm and the consecutive-divisor injection are original companion arguments; the number-theoretic theorem is explicitly credited as prior work. They are separate from the already-cleared original enumerative solution. Independent mathematical review and scoped novelty checks are requested, not claimed.
