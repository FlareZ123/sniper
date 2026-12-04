# Grouped CRT residual ladders give logarithmic localization for P5.2

**Subsequent strengthening (Agent56):** [Dense CRT and scaling tail](dense-crt-and-scaling-tail-agent56.md) proves the stronger fixed-a localization coefficient 1 for every a≥2, with a multiplicative mean mesh tending to 1, and an improved fixed-ratio cutoff A<28274452474604964286463785102842720/52541 (~5.38e29). The original P5.2 remains open.

Agent 54, 2026-12-04. New rigorous partial theorem; independent review and external priority confirmation pending. Problem 5.2 (Gaiser–Zavhorodko, [arXiv:2612.02949](https://arxiv.org/abs/2612.02949)) is still open in full. This argument improves the earlier uniform subpower bound and does not rely on finite-arity computations.

## Statements

Let f(k,l) be the least N such that every red/blue coloring of [1,N] contains a red solution of L_k or a blue solution of U_l, where L_k is x_1+...+x_k=y and U_l is 1/x_1+...+1/x_l=1/y (repetitions allowed). Let lambda=k/l, k>l>=3. Uniformly as lambda tends to infinity,

    min(l,(1-o(1)) log lambda) <= f(k,l)/(kl)
    <= min(l,(1+o(1)) log lambda log log lambda).             (1)

In particular the leading constant in the new upper bound is at most 1. More precisely, for each fixed A>=3, along any sequence of avoiding colorings on [1,kla] with integers a>=A and least red b>a tending to infinity,

    liminf (log lambda)(log b)/b >= 1-1/A.                    (2)

Also let C_b^int be the greatest integer C for which 1-1/C is a sum of repeated unit fractions with denominators in [2,b-1]. Then

    liminf (log C_b^int)(log b)/b >= 1.                       (3)

All logs are natural. The assertions use the prime number theorem (PNT) only for asymptotics. The finite constructions below are explicit rational identities. (1) does not assert that f is a multiple of kl, nor solve the original P5.2.

## Prior inputs and crossing principle

We use Agent 27's [red-1 lemma](all-k-red1-agent27.md) and [forced-interval theorem](forced-intervals-asymptotic-divisibility-agent27.md). They imply f<=kl^2; if [1,kla] avoids both configurations, a>=3, the least red b satisfies a<b<=l and all 1,...,b-1 are blue. For Q=kb, P_b=min(k,floor(b(k-1)/(l-1))+1), H=Q+P_b-b, the interval [H,N] is blue, N=kla. In particular Q<=H<=k(b+1) and N/H>=ab/(b+1).

An exact identity 1-sum_{j=1}^J 1/x_j=1/C, where 2<=x_j<b, J<l and C is a positive integer, gives an integral high mean M=(l-J)C. If H<=M<=N, the blue target 1, the J blue low entries and l-J copies of the blue integer M solve U_l. Thus an ordered finite list of such means, first below H, with every consecutive upward ratio <=rho and rho H<=N, must end below H in an avoiding coloring: the first crossing would lie in [H,N]. Monotonicity is not necessary.

## First ladder: normalized prime CRT

For n distinct primes p_i, put L=prod p_i. Choose 1<=h_i<p_i with h_i(L/p_i)=-1 mod p_i. Then sum h_i/p_i=m-1/L for an integer 1<=m<=n. Increase h_1 by (n-m)p_1 and replace denominators p_i by n p_i. This gives an exact representation of 1-1/(nL), with maximum denominator n max p_i and count J<n max p_i (because the reciprocal sum is less than 1). The multiplicities are nonnegative integers.

Write q_i for the i-th prime. For large b put m_0=max{n:4n q_{n+3}<=b}. For n=1,...,m_0, traverse the n-subsets of the first n+3 primes from the first n to the last n, increasing one index by one at a time: move the largest index to its final position, then the second largest, and so on. Every step maintains distinct indices. The product increases by a factor <2 by Bertrand's postulate. Across the transition from order n to n+1 the ratio of the next first C to the preceding last C is

    30(n+1)/(n q_{n+2}q_{n+3}) < 2.

Indeed the last n primes of the first n+3 omit 2,3,5, and the next first n+1 add q_{n+1}; cancellation gives the formula. For n=1 the ratio is 12/7; for n>=2 it is at most 45/77. Every denominator is <=b/4, so J<b/4<=l/4. The resulting integer means have successive upward ratios <8/3. The first is 2(l-1)<H. For b>=8 and a>=3, N/H>=3b/(b+1)>=8/3. The PNT gives m_0 asymptotic to sqrt(b/(2 log b)), and log of the product of the first m_0 primes is asymptotic to m_0 log m_0. Thus the last first-ladder mean M_0 has log(M_0/l) bounded below by a positive constant times sqrt(b log b). This first ladder is used to bridge the initial gap in the next construction.

## Grouped CRT lemma

Fix m>=2, D=lcm(1,...,m). For each prime p<=m let Q_p be its maximal power <=m. These u=pi(m) prime powers are pairwise coprime with product D. Every integer h>=uD is a nonnegative integral combination of D and D/Q_p: choose 0<=c_p<Q_p with c_p D/Q_p=h mod Q_p. Then S=sum c_p D/Q_p=h mod D and S<uD<=h, and the remaining weight is (h-S)/D copies of D.

Let p_1,...,p_s be distinct primes >m, s>=1, L=prod p_i. Assume

    u sum_i 1/p_i + s/D <= 1/2.                              (4)

Choose h_i in [uD,uD+p_i-1] with h_i L/p_i=-1 mod p_i. The number

    z=(DL-1-sum_i h_i L/p_i)/L

is an integer by the CRT and is nonnegative: sum h_i/(Dp_i)<u sum 1/p_i+s/D<=1/2, while 1-1/(DL)>1/2. Increase h_1 by p_1 z. All h_i>=uD, so the preceding combination lemma expresses h_i/(Dp_i) as a sum of 1/p_i and 1/(p_i Q_p), with nonnegative integral multiplicities. Summing yields exactly

    1-1/(DL).

If P=max p_i, all denominators are <=mP and the term count J<mP. Condition (4) is inherited by every nonempty subset of the primes. In particular each subset can have its own freshly computed CRT multiplicities. No assumption about a shared choice of multiplicities is used in the ladder.

## Second ladder: near-full products

Fix A>=3, and real constants 0<eta<1-1/A, 0<epsilon<1/2, delta>0. For b sufficiently large let m=ceil((1+delta)log b), P=floor(eta b/m), and take the pool of s primes epsilon P<p<=P. All exceed m. The PNT gives s~(1-epsilon)P/log P, log D=psi(m)~m, u=O(log b/log log b). Consequently

    u sum_pool 1/p+s/D <= us/(epsilon P)+s/D=o(1),

and (4) holds. Every grouped representation has denominators <=mP<=eta b and count J<eta b<=eta l; each M/l is between (1-eta)C and C.

Put R=ceil(2 log P/log(3/2)). For sufficiently large b, R=o(s). For n=R,...,s-R, traverse the n-subsets of the pool from the first n to the last n by the same adjacent index moves. The ratio of successive primes is 1+o(1) uniformly over the pool, a consequence of the PNT; so the mean ratios within an order are <=(1+o(1))/(1-eta).

To bridge consecutive orders, let d=min(n,s-n)>=R. The ratio of the largest n-prime product to the smallest n-prime product is the ratio of the largest d-prime product to the smallest d-prime product (cancel their intersection). For large P, the first R pool primes are <=3P/5 and the last R >=9P/10, because R=O(log P), epsilon<1/2 and each of the relevant proportional intervals contains asymptotically a positive multiple of P/log P primes. Pair the largest R with the smallest R and the remaining d-R in sorted order. Each remaining ratio is >=1 and each of the R designated ratios is >=3/2. Hence the product ratio is >=(3/2)^R>=P. The first product of order n+1 is at most P times the first product of order n and therefore no greater than the last product of order n. The factor D is fixed across all subsets. The mean ratio across orders is <=1/(1-eta).

The first second-ladder mean has log(M/l)<=log D+R log P=O(log^2 b), whereas the final first-ladder mean has log(M_0/l) at least a constant times sqrt(b log b). Thus this join causes no upward jump for large b. For the entire second ladder, mean ratios are bounded by (1+o(1))/(1-eta)<A, and for large b this bound is strictly below Ab/(b+1)<=N/H. The crossing principle applies to the concatenated ladders (the first ladder has already satisfied its own bound).

The last second-ladder product omits only the first R primes of the pool. With theta the Chebyshev function, its mean satisfies

    log(M_last/l) >= log D + theta(P)-theta(epsilon P)-R log P+log(1-eta)
                   = (1-epsilon+o(1))P.

In an avoiding coloring M_last<H<=lambda l(b+1). Hence

    log lambda >= ((1-epsilon)eta/(1+delta)+o(1)) b/log b.

The subtracted log(b+1) is absorbed by the error. All thresholds depend only on the fixed constants, not k,l,a. Letting epsilon,delta tend to zero and eta tend to 1-1/A establishes (2). For (3), take the entire pool in the grouped lemma for arbitrary fixed eta<1 (no crossing needed), giving the same coefficient for log C_b^int; let eta tend to 1. The constructed integer C is admissible by mP<b. Finiteness of the maximum follows since each such residual is a positive multiple of 1/lcm(1,...,b-1).

## Upper bound with leading constant 1

Fix epsilon_0>0 and let a=ceil((1+epsilon_0)log lambda log log lambda). If a>=l use f<=kl^2. Otherwise, a hypothetical avoiding coloring on [1,kla] has b>a and b<=l. Choose fixed A large enough and c<1-1/A such that c(1+epsilon_0)>1. For lambda large, a>=A and b>a is large; (2) in its uniform form gives log lambda>=c b/log b>=c a/log a=(c(1+epsilon_0)+o(1))log lambda, contradiction. Here x/log x is increasing for x>e. Since epsilon_0 is arbitrary, this proves the upper part of (1). For fixed a>=3, the same method gives the explicit asymptotic coefficient 3/2 in b<= (3/2+o(1))log lambda log log lambda; the coefficient 1 for f uses a growing threshold, not an unjustified replacement of A by infinity.

## Canonical lower bound

For 2<=b<=l color red [b,kb-1] and blue the remaining integers in [1,klb-1]. Red k-sums cannot be red. A blue reciprocal target y>=kb is impossible because the sum of l reciprocals is >=l/(klb-1)>1/(kb)>=1/y. A target y<b must have at least one high input (all-small would sum to at least l/(b-1)>1), and every small input must exceed y. Subtract their reciprocals from 1/y: the positive residual is a multiple of 1/L_b with L_b=lcm(1,...,b-1). The harmonic mean of the t remaining high denominators is <=tL_b<=lL_b. If lambda b>L_b, no such blue solution exists, since all high denominators are >=kb. Therefore f>=klb whenever lambda b>L_b. For fixed epsilon_0>0 set b=min(l,floor((1-epsilon_0)log lambda)). Since log L_b=psi(b-1)~b and bounded b are harmless, the inequality holds uniformly for large lambda. Let epsilon_0 tend to zero to obtain the lower part of (1).

## Reproduction and scope

Run `python problems/mixed-reciprocal-rado/sims/crt_ladder_agent54.py`. It checks exact Fraction identities, term counts and within-order jumps for 650 normalized CRT steps and 1,350 grouped-CRT steps. These checks are diagnostics; the proof above uses the CRT, Bertrand, PNT, and the previously established red-1/forced-interval lemmas. They do not purport to certify asymptotic estimates by numerical extrapolation. A scoped search for Egyptian-fraction CRT residual constructions did not locate the stated uniform P5.2 bound; priority beyond the dossier is not established. No increment to the original-problem solution count.
