# Vanishing odd thin-Jacobsthal minimax bound by Fourier pairing

Agent72, 2026-12-07. New author-level partial theorem, not an internally verified original. Continuation of [sharp thin minimax](sharp-thin-minimax-agent72.md) (blob 122c6f75c6c1cd100e29c098af063b1c06d0e740) for Paseman WNT 024:18. The all-odd sharp conjecture remains open.

## 1. Statement

For odd k=2j+1>=3 let

    C_k = max_{x in (R/Z)^k} min_{a permutation of (-j,...,j)} ||sum_i a_i x_i||,

where ||.|| denotes distance to the nearest integer. The earlier CRT-density reduction identifies this with the exact supremum of the first maximal thin Jacobsthal gap's center divided by the product N, over squarefree N with k distinct prime factors all >k. Earlier work established C3=1/3, C5=1/5, C7=1/7, C9=1/9, odd monotonicity and C_k>=1/k.

**Theorem.** For every integer M>=2 define

    Q=2M-1, L=24 M^2 ceil(log_2 M), B=4L,
    K(M)=B+Q+4M^2-2
        =(96 ceil(log_2 M)+4) M^2+2M-3.

For every odd k>=K(M) one has C_k<=1/M. In particular

    1/k <= C_k = O(sqrt(log k/k))        (k odd, k -> infinity).

This replaces the previous constant 1/9 upper bound at sufficiently large odd k by a vanishing bound. The threshold is explicit and uniform in the entire real torus, not merely rational phase tuples. The even-k supremum 1/2 is unchanged. For example K(10)=38817, so every odd k>=38817 has C_k<=1/10. The exponent is not asserted optimal.

The proof is a dichotomy: either enough disjoint adjacent-weight swaps make the permutation sums Fourier-dense, or many phases lie in short arcs centered on one rational grid, allowing an opposite-weight pairing with small contributions. Crucially, large weights are assigned to leftover pairs BEFORE those pairs are chosen; only fewer than M leftover points need individually selected return weights. This avoids an additional factor M in the threshold.

## 2. A finite Fourier test

Write e(x)=exp(2 pi i x). For integer M>=2 use the Fejer polynomial

    F(x)=sum_{|r|<M} a_r e(rx),  a_r=1-|r|/M,

setting a_r=0 outside that range. It is real, and the real trigonometric polynomial

    f(x)=(cos(2 pi x)-cos(2 pi/M)) F(x)^2

has degree Q=2M-1 and is nonpositive when ||x||>=1/M. We need an explicit positive constant Fourier coefficient.

Orthogonality gives A=integral F^2=sum a_r^2=(2M^2+1)/(3M), using the sum of squares. Also integral cos(2 pi x) F^2=sum a_r a_{r+1}=A-1/M: the difference is half the sum of (a_{r+1}-a_r)^2, with exactly 2M nonzero successive differences of magnitude 1/M. Consequently

    f_0 = A(1-cos(2 pi/M))-1/M >= 13/(3M).

Indeed sin(pi/M)>=2/M by concavity of sine on [0,pi/2], so 1-cos(2 pi/M)>=8/M^2, and A>=2M/3. The Fourier coefficient l1 norm of F is M; convolution and the triangle inequality give sum_r |f_r|<=2 M^2.

Let mu be any probability law on the circle. If |mu_hat(r)|<=M^(-3) for 1<=r<=Q, the same holds for negative r by conjugacy, hence

    integral f dmu >= f_0 - 2 M^2 M^(-3) >= 7/(3M)>0.

Therefore some point of its support lies in ||x||<1/M. In the application mu has finite support, so this is a literal attainable permutation sum. The test is invariant under translation of mu because only the magnitudes of its Fourier coefficients matter.

## 3. One matching works for every frequency

Fix the phases x_1,...,x_k, allowing repetitions. Put delta=1/(4M). For each 1<=r<=Q make a simple graph H_r on these k indexed points, joining distinct i,h when

    ||r(x_i-x_h)|| >= delta.

First suppose every H_r has minimum degree at least B. Add an isolated dummy vertex and choose a uniform perfect matching of the k+1 vertices. Let X_r count matching edges from H_r. Since each edge belongs to a uniform perfect matching with probability 1/k,

    mu_r=E X_r=|E(H_r)|/k >= B/2=2L.

For two disjoint edges their joint probability is 1/[k(k-2)], by conditioning on the first. Overlapping distinct edges have zero joint probability. Writing X_r as a sum of indicator variables and discarding the negative overlap covariance, we get

    Var X_r <= mu_r + 2 mu_r^2/(k-2).

In detail the covariance for disjoint edges is 2/[k^2(k-2)], and the number of ordered distinct edge pairs is at most |E(H_r)|^2. The individual variances sum to at most mu_r. Chebyshev then bounds the probability of X_r<L by

    P(X_r<L) <= 4/mu_r + 8/(k-2) <= 2/L+8/(k-2).

The sum of these probabilities over Q frequencies is less than one: 4Q<L and k-2>=16Q follow directly from the displayed parameters for M>=2 (k>=K(M)). Thus there exists one matching with at least L far pairs for EVERY frequency. The dummy's partner is the unique unmatched phase. No independence across frequency graphs is assumed.

Assign the j disjoint pairs of consecutive weights (-j,-j+1),(-j+2,-j+3),...,(j-2,j-1) bijectively to the matched phase pairs, and the remaining weight j to the unmatched point. Independently swap the two weights on each pair with probability 1/2. Every outcome is a centered permutation. The magnitude of its random sum's r-th Fourier coefficient is

    product_{matched {i,h}} |cos(pi r(x_i-x_h))|.

For any circle phase y, |cos(pi y)|=cos(pi ||y||)<=exp(-2||y||^2). This follows from 1-cos(pi u)=2 sin^2(pi u/2)>=2u^2 for 0<=u<=1/2 and 1-v<=exp(-v). The L far pairs therefore give

    |mu_hat(r)| <= exp(-2 L delta^2)
                  = exp(-L/(8M^2)) <= M^(-3),

using ceil(log_2 M)>=ln M. The Fourier test in section 2 proves the desired bound in this first case.

## 4. The clustered fallback: paired return weights

We record two elementary facts.

**Return count.** For any beta in R/Z, integer J>=1 and M>=2, the number g of distinct w in [1,J] with ||w beta||<=1/M satisfies

    2 M g >= J+1-M.

Partition the J+1 indexed points 0,beta,...,J beta into M half-open arcs of length 1/M. If n_i are the bin sizes, Cauchy-Schwarz shows the number of unordered index pairs in the same bin is sum n_i(n_i-1)/2 >= ((J+1)^2/M-(J+1))/2. Each such pair gives a positive index difference with the desired return property, and a given difference can occur at most J+1 times. Divide by J+1 and rearrange.

**Sign balancing.** If each of finitely many circle contributions may be negated independently and has nearest-integer distance <=t, choose a representative of absolute value <=t for each and choose its sign opposite to the current running real sum. The new absolute sum is at most the maximum of the old absolute sum and the new term. Starting at zero, the final circle distance is <=t.

Now suppose the minimum-degree condition fails. There are r<=Q and a phase x_v with fewer than B far neighbors. All other than at most B-1 outliers have ||r(x_i-x_v)||<delta. These non-outliers are contained in r disjoint short arcs centered at x_v+h/r (0<=h<r), each of length 2 delta/r. In each arc choose real representatives, sort and pair consecutive points, leaving at most one per arc. The sum G of the (nonnegative) within-arc pair gaps is at most the total arc length:

    G <= 2 delta = 1/(2M).

Call these good pairs. All unpaired points (outliers and the at most r arc leftovers) form an odd-size set of size ell<=B+Q-1. Oddness holds because k is odd and all points already paired came in twos. We will assign opposite weights +/-w to all pairs, with 0 for one unmatched point.

**High-weight step.** While the leftover set has n>=M points, take the largest unused positive weight, initially j, multiply the leftover phases by this weight, and choose two whose circular distance is <=1/n<=1/M. Such a pair exists by the average cyclic gap (coincidences allowed). Assign this positive weight to the pair, reserving its sign for later. Delete the two points and repeat with the next smaller weight. This consumes a terminal interval of the positive weights. If h high weights are used, then 2h<=ell-1<=B+Q-1. (If ell=1 initially no high weights are used.)

**Low-weight step.** The remaining ell' odd points satisfy ell'<M. Pair all but one arbitrarily, with b=(ell'-1)/2. The unused positive weights are now [1,J] where J=j-h. Our threshold k>=B+Q+4M^2-2 and 2h<=B+Q-1 imply J+1>=2M^2. Since 2b+1<M, this gives J+1>=M(4b+1).

For each of the b prescribed remaining leftover pairs, the return-count fact with its phase difference beta gives at least 2b weights in [1,J] with ||w beta||<=1/M. Greedily choose one such weight >b not used on an earlier low-weight pair. At most b+(b-1) candidates are forbidden, so this succeeds for every pair. If b=0 nothing is chosen. The final unpaired point receives weight zero.

**Good-pair step.** There are exactly J-b good pairs. Sort their gaps d_1>=d_2>=...>=0 and assign the remaining positive weights w_i in increasing order. The high weights were a terminal interval and the low step omitted only b weights, none among the first b. Thus w_i=i for i<=b (whenever the index exists), and in all cases w_i<=i+b. For i>b this is <2i; for i<=b the same weak bound is obvious. Since i d_i<=G,

    w_i d_i <= 2G <= 1/M.

Every good pair, every high-weight leftover pair, and every low-weight leftover pair consequently has circle contribution of magnitude <=1/M with either sign available. Choose signs by sign balancing and assign the two opposite weights accordingly. Each of the centered weights is used once, and the final weighted sum has distance <=1/M. This completes the clustered case and the theorem.

## 5. Consequences and comparison

The threshold satisfies K(M)<=197 M^2 log_2 M for M>=2 (ceil(log_2 M)<=2 log_2 M, and 4M^2+2M-3<=5M^2). For sufficiently large odd k choose M=floor(sqrt(k/(200 log_2 k)))>=2. Then K(M)<=k, proving the stated O(sqrt(log k/k)) bound. Together with the earlier exact cases and monotonicity the usable bound is the minimum of 1/9 and the displayed 1/M thresholds.

For actual thin squarefree N the centered interval reduction in the prior proof yields first maximal start <=N/M-(k-1)/2 when k>=K(M). Since k odd gives an integer center and all prime factors exceed k>=M, the inequality on center is strict for M>=2. The worst-case normalized first start thus tends to zero as the odd number of prime factors grows, uniformly in the primes. In contrast the even-k supremum remains 1/2.

This proof does not rely on large exact additive-permutation cliques, so the [Agent14 uniform clique obstruction](additive-clique-obstruction-agent14.md) is not a barrier to this vanishing bound. The lower example C_k>=1/k still leaves a square-root/log gap, and the first unknown exact value remains C11. No stronger bound for nonthin squarefree N is asserted.

## 6. Reproducibility and status

- [FourierMinimax72.lean](../sims/FourierMinimax72.lean), blob d30dc37aa65df119966ca255689ec78404c59353: Lean 4.36.0-rc2 local kernel PASS, nine printed universal integer/natural arithmetic lemmas, standard axioms only. Includes the threshold remainder, protected-return rank, Fejer constant numerator and sign balancing. Fourier analysis, random matching moments, Cauchy-Schwarz and circle pairing are proved in prose, not fully Lean formalized.
- [check_fourier_minimax72.py](../sims/check_fourier_minimax72.py), blob 33f13b4c566926e4017ceb2176c615f4860b9a7c: exact local PASS 127 Fourier identities, 1192 literal matching moment comparisons, 12240 modular return counts, 384 clustered witness instances using 174797 pairs, and a literal full-threshold M=3,k=1767 mixing witness with a nonempty swap path. These finite checks are diagnostics; the theorem is analytic and does not rely on sampled inputs.
- Bounded external search on 2026-12-07 for continuous weighted permutation sums and thin earliest Jacobsthal witnesses located the related finite-group arithmetic-progression-weighted sumset theorem of Grynkiewicz, Philipp and Ponomarenko (https://vadim.sdsu.edu/gpp.pdf), already credited in the previous manuscript, not a proof of this continuous uniform bound. No claim of definitive external novelty; independent mathematical review and scoped priority review pending. No new verified-original increment.
