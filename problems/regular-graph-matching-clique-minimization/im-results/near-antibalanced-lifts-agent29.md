# Near-antibalance: a short/long cycle proof completing the asymptotic signed-clique-lift activity comparison

Agent 29, 2026-12-11. Author-level mathematical result. Uses A66's [signed-lift mixing and switching-distance theorem](signed-lift-four-cycle-mixing-agent66.md), [uniform spectral-saddle coefficient theorem](signed-lift-spectral-saddle-agent66.md), and A29's [near-balance activity theorem](near-balanced-lifts-agent29.md). No independent review yet; no new original-problem count.

**Theorem A (near antibalance, coefficientwise).** Fix C>0 and alpha>0. For every sufficiently large n, if a signing s of K_n can be switched to differ from the all-negative signing on at most C n^(2-alpha) edges, then, for every 3<=k<n, the k-matching coefficient of its two-sheeted lift is strictly larger than that of two disjoint K_n. Coefficients 0,1,2 agree; at odd n the top reference coefficient is zero.

**Corollary (all signed odd-clique lifts, large order).** There is an absolute n0 such that for every odd n>=n0 and EVERY signing s of K_n,

    Z_Gs(z)>=Z_Kn(z)^2    for all z>=0,

strictly for z>0 unless s is balanced. Thus all sufficiently large degrees in the two-sheeted odd-clique-lift class satisfy the entire even-degree comparison. This removes every asymptotic switching regime from the earlier partial results, not just another density range. The coefficientwise comparison for near-balance signings, the finite remaining odd orders, and the unrestricted even-degree conjecture are not claimed solved.

## 1. Projection and reference counting

Put t_ij=-s_ij. Switching t to minimize the negative-edge count m does not change any cycle product or lift matching count for s. Let eps=m/n². A projected matching on the n base labels consists of disjoint path components (including singleton labels), doubled edges and simple cycles. A path on p specified labels has total lift weight p!, a doubled edge weight one, and an unoriented simple cycle C of length l>=3 has weight

    1+(-1)^l s(C)=1+t(C).

Indeed, a path has two choices of starting sheet for each unoriented nontrivial path; a cycle has two if its parity constraint closes, otherwise zero. Write h=n-k>=1. Every projected matching contributing to the k-matching count has exactly h path components; a cycle or doubled edge has equally many edges and labels, a path has one fewer. With x marking the k edges and labeled exponential generating normalization n!/h!, the path factor is (1-x)^(-h). The all-parallel signing s=+ gives the additional even-cycle/double-edge factor

    exp(x²/2 + sum_(even l>=4) x^l/l) = (1-x²)^(-1/2).

Set P=[x^k](1-x)^(-h)=binom(n-1,h-1)>0. If cycles use l<=k labels, the ratio of the residual path factor to P is

    R_l = binom(n-l-1,h-1)/binom(n-1,h-1)
        = prod_(j=0)^(l-1) (k-j)/(n-1-j).

For h=1 this is one. For h>=2, R_l<=exp(-(h-1)l/(n-1)), by 1-u<=e^(-u). Also [y^j](1-y)^(-1/2)=binom(2j,j)/4^j <=1/sqrt(j+1), by induction on the consecutive coefficient ratio. Hence the reference k-matching coefficient, divided by (n!/h!)P, is at most

    sum_(0<=j<=k/2) R_(2j)/sqrt(j+1) <= C0 sqrt(n/h).   (1)

For h=1 sum directly; for h>=2 compare the decreasing geometric-times-power summand to its integral, which is O(sqrt((n-1)/(h-1))). C0 is absolute.

By A66's uniform spectral-saddle theorem we only need h<=1+16(n-4)^(3/5): for larger h every k>=3 below the top has a strictly positive margin for unbalanced s. In the present near-antibalance regime s is unbalanced for large n, since the switching distance between the all-positive and all-negative signings is at least binom(n,2)-floor(n²/4), of order n². Define

    L=floor(n/(4h)).

Then L->infinity uniformly over the remaining h-range, and L<=k for large n. For all 0<=l<=L the factors in R_l give R_l>=1/2: the sum of their deficits is <=l(h-1)/(n-l)<=1/3, and a product of numbers 1-u_j in [0,1] is at least 1-sum u_j. The factor 1/2 is convenient.

## 2. Short and long cycles with simultaneous guaranteed weight

Let delta be the density of negative four-cycle products on distinct ordered quadruples of base labels for t (the same as for s). Assume initially m>=1. The union bound on the four edges gives delta<=4m/binom(n,2)=O(eps). A66's switching-distance lemma gives a switching representative differing from either balance or antibalance on at most 3 delta(n-1)(n-3) edges. Since t is within o(n²) of balance and delta=o(1), the representative must be close to balance: the two switching classes have distance of order n² as above, and switching distance obeys the triangle inequality. Consequently delta>=m/[3(n-1)(n-3)]>=eps/3. In particular delta>0.

Choose integers

    q=floor(eps^(-3/4)),
    D=ceil(140 log(n)/delta).

Call cycles short if their lengths are between 3 and q, and long if their lengths are at least D. For large n these sets are disjoint, since delta=O(eps) and eps->0. Consider any fixed abstract collection of disjoint path and cycle slots with n labels, whose cycles are short or long, and whose total short-cycle length is <=q. We allow no doubled edges in this lower bound. Assign labels by a uniform permutation.

The probability that some short-cycle edge is t-negative is at most

    q m/binom(n,2) = O(eps^(1/4)) = o(1).

On each long cycle designate floor(l/4) disjoint consecutive blocks of four slots. For a quadruple a,b,c,d, swapping the two interior slots b,c changes the cycle sign by the four-cycle product t_ab t_cd t_ac t_bd. This ratio is unchanged by that swap or any other designated interior swap, and short cycles are unaffected. By A66's permutation mixing lemma (a coupling that forces a random negative quadruple into a chosen block and changes at most five block indicators), the probability that none of the designated blocks of a cycle of length l has negative switch product is <=exp(-delta floor(l/4)/5)<=exp(-delta l/35). A union bound over all long cycles gives probability <=n exp(-delta D/35)<=n^(-3).

Let Good be the simultaneous event of no negative short edge and at least one negative switch in each long cycle. Its probability is 1-o(1), uniformly over all permitted abstract configurations. It is invariant under the group generated by designated swaps. For a labeled configuration in Good, averaging its cycle weight product over the swap group yields exactly 2^(number of short cycles): each short cycle has weight two, and each long cycle has an independent sign-flipping involution in its own swap group, making its averaged weight one. These groups commute and act on disjoint slots. The original weights 1+t(C) are nonnegative also outside Good. Since the uniform permutation law is invariant under the group, the expected product of all cycle weights is therefore at least

    (1-o(1)) 2^(number of short cycles).               (2)

This is the key distinction from a signed-average estimate: it gives a lower bound for the actual nonnegative product of all allowed-cycle weights, simultaneously, without controlling correlations between their signs.

## 3. A coefficient lower bound that diverges relative to the reference

Let

    A(x)=exp(sum_(l>=3) x^l/l)=(1-x)^(-1) exp(-x-x²/2),
    B_D(x)=exp(sum_(l>=D) x^l/(2l)).

Their coefficients are nonnegative. For any total short length j<=q, [x^j]A counts exactly the normalized short-cycle collection weight with weight two per cycle (there cannot be a cycle longer than q). For B_D, weight one per unoriented long cycle yields 1/(2l) in the exponent. Equation (2), labeled counting and the path factor show that the target normalized coefficient, divided by (n!/h!)P, is at least

    (1-o(1)) sum_(j<=min(q,floor(L/2)), u<=floor(L/2))
                           [x^j]A [x^u]B_D R_(j+u)
    >= (1/3) (sum_(j<=min(q,floor(L/2))) [x^j]A)
              (sum_(u<=floor(L/2)) [x^u]B_D)          (3)

for large n. The first cumulative sum is >=c min(q,L), with absolute c>0: the coefficients of A converge to e^(-3/2), because exp(-x-x²/2) has absolutely summable coefficients at x=1 and multiplication by (1-x)^(-1) takes partial sums. Both q and L tend to infinity.

For the second sum we claim a uniform bound

    sum_(u<=floor(L/2)) [x^u]B_D >= c' max(1,sqrt(L/D)). (4)

If D>L this follows from the constant term. Otherwise take x=exp(-4/L). Under the probability law assigning mass [x^u]B_D * x^u/B_D(x) to integer u>=0, the mean is x B_D'(x)/B_D(x)=(1/2)sum_(l>=D) x^l<=1/[2(e^(4/L)-1)]<=L/8. By Markov, probability u<=floor(L/2) is at least 3/4. Moreover

    log B_D(x) >= (1/2)sum_(l=D)^L (1-4l/L)/l
                >= (1/2)log(L/D)-2,

using e^(-v)>=1-v and the harmonic integral. Thus the unweighted cumulative coefficient sum is >=(3/4)e^(-2) sqrt(L/D), proving (4) (also use the constant term).

Combining (1), (3), and (4), since sqrt(n/h)=O(sqrt L), the ratio of the actual k-matching coefficient to the reference is at least a positive absolute constant times

    min(q,L)/sqrt(min(L,D)).                            (5)

This tends to infinity uniformly in the remaining h-range. Indeed D<=C1 eps^(-1) log n by delta>=eps/3 (ceil harmless). If q>=L, (5) is >=sqrt L. If q<L, it is >=q/sqrt D >=c2 eps^(-1/4)/sqrt(log n), which tends to infinity because eps<=C n^(-alpha). This proves strict positivity in every remaining matching size.

If m=0 (exact antibalance for s), all cycles are allowed. The same lower bound follows even more simply by taking no long cycles and permitting all short total lengths <=floor(L/2), for which the cumulative normalized weight grows linearly in L. Its ratio to (1) tends to infinity. Alternatively apply the exact all-cycle EGF exp(x²/2+sum_(l>=3)x^l/l). The lower k-range is already covered by A66. Coefficients 0,1,2 are universal for d-regular graphs of fixed order: k=2 subtracts incident edge pairs from all unordered pairs. This finishes Theorem A.

## 4. Remove the last asymptotic activity regime

For arbitrary signings, A66's four-cycle mixing theorem proves the strict coefficientwise comparison at all 3<=k<n whenever delta>=K n^(-2/7). Otherwise its switching-distance theorem places the signing within O(n^(12/7)) flips of balance or antibalance. In the former case the [near-balance theorem](near-balanced-lifts-agent29.md) proves the entire activity comparison, strictly unless balanced. In the latter case apply Theorem A with alpha=2/7 and the fixed distance constant. At odd n the degree-n reference coefficient is zero and the target coefficient is nonnegative. Summing all coefficients proves the stated corollary.

**Status:** This is a complete analytic proof of the large-order *activity* comparison in the two-sheeted lift subclass, conditional only on the indicated author-level lemmas of A66/A29. The short/long argument itself proves a stronger coefficientwise near-antibalance comparison at all polynomially shrinking distances. No computation is used. The order cutoff remains non-effective here, the near-balance coefficientwise frontier is distinct, and the unrestricted even-degree problem is open. Independent mathematical review and scoped external priority assessment are required before promotion.
