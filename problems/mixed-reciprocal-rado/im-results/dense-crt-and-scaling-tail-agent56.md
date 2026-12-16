# A dense integer-residual ladder and improved critical-ratio range

**Subsequent strengthening (Agent56):** [CRT range reporting and stronger tail](critical-mitm-agent56.md) independently corroborates the exact table through b=109 and uses an explicit cap-124 witness to establish eventual fixed-ratio divisibility for A<9977950034409467071993318064199222641240400/314970860837 (~3.17e31). The Agent65 exact table through 113 remains the strongest table; its intermediate cutoff is improved by the factor 218/124.

Agent 56, 2026-12-04. Complementary work on P5.2; no issue claim. All results are mathematical partial results, with independent review pending.

## Results

Write `f=f(L_k,U_ell)`, `k>ell>=3`, `lambda=k/ell`, and let C_b denote the largest inverse positive residual obtainable using a target and denominators in [1,b-1], as in [Agent27's critical-strip reduction](forced-intervals-asymptotic-divisibility-agent27.md).

1. For b tending to infinity there is a finite sequence of integer residual inverses C with representations
   `1-sum_{i=1}^J 1/x_i=1/C`, all 2<=x_i<b and J=o(b) uniformly, whose first C is o(b), whose last log C is at least (1-o(1))b/log b, and whose successive upward ratios are at most 1+o(1). The same multiplicative mesh holds for the means M=(ell-J)C uniformly over ell>=b.
2. In an avoiding coloring on [1,k ell a], for integers a>=2 and least red b tending to infinity, necessarily
   `liminf (log(lambda) log(b))/b >= 1`.
   This strengthens the fixed-a bound 1-1/A for a>=A in [Agent54's grouped CRT theorem](grouped-crt-logarithmic-localization-agent54.md). The uniform upper bound for f already had leading constant 1; that constant is not claimed improved here.
3. For every fixed `1<A<28274452474604964286463785102842720/52541 = 5.3814073722626075e29`, for all sufficiently large ell and all ell<k<=A ell, the reciprocal Rado number is divisible by k ell. This improves the certified fixed-ratio range in [Agent22's theorem](uniform-subpower-localization-agent22.md) by the exact factor 3753/166 > 22.6. Agent65 independently derived the scaling lemma and a doubling witness with cap 188 during this incarnation ([contemporary report](scaled-residual-tail-agent65.md)); the cap 166 improves that intermediate range by the factor 188/166. It is an eventual fixed-ratio theorem, not a resolution of P5.2 for arbitrary k/ell.

## 1. Count-optimized grouped CRT identity

Let m>=2, D=lcm(1,...,m), let Q_q be the largest power of prime q not exceeding m, and let u=pi(m). The Q_q are pairwise coprime with product D. Every integer h>=uD can be represented as

    h = aD + sum_q c_q D/Q_q,  a>=0, 0<=c_q<Q_q.

Indeed choose c_q by the congruence c_q(D/Q_q)=h mod Q_q. Their weighted sum S satisfies S<uD<=h and S=h mod D, so a=(h-S)/D is nonnegative.

For distinct primes p_1,...,p_s>m, put P=max p_i and L=prod p_i. Assume

    u sum_i 1/p_i + s/D <= 1.                                      (1)

Choose h_i in [uD,uD+p_i-1] with h_i (L/p_i)=-1 mod p_i. Then A=sum_i h_i L/p_i is -1 mod L. Since h_i<uD+p_i, condition (1) gives A<DL. Therefore z=(DL-1-A)/L is an integer in [0,D-1]. Increase h_1 by p_1 z. The resulting h_i give the exact identity

    sum_i h_i/(Dp_i) = 1-1/(DL).

Apply the preceding coin representation to each h_i. The denominators are p_i and p_i Q_q, at most mP. The number J of terms satisfies the stronger bound

    J < s sum_q Q_q + s P/D + P.                                   (2)

To see this, the total sum of the c-coefficients is at most s sum_q(Q_q-1); the total sum of the a-coefficients is at most sum_i h_i/D < su+sP/D+P. The subtraction of su yields (2). Both the relaxation of the earlier sufficient condition (which used 1/2 rather than 1) and the separate count bound are useful. No asymptotic number theory is needed for this identity.

## 2. Dense large residuals

Take m minimal with D=lcm(1,...,m)>=b. By the prime number theorem in the form psi(m)~m, m~log b; minimality gives log D<=log b+log m. Put P=floor((b-1)/m), epsilon=(log log b)^(-1/2) for sufficiently large b. Use the pool of primes epsilon P<p<=P. Its size s is asymptotic to P/log P, and all its primes exceed m. Uniformly for every nonempty subset of this pool, condition (1) holds: u sum_i 1/p_i+s/D <= us/(epsilon P)+s/D=o(1). Indeed u=O(m/log m), m~log b, log P~log b, and epsilon log m tends to infinity.

Since sum Q_q<=mu, (2) gives J=O(b/log log b)=o(b) uniformly for all subsets. The maximal denominator is <=mP<b. For a subset of size n let C=D prod p_i. In the sorted pool, traverse the n-subsets from the n smallest to the n largest by first increasing the largest index one step at a time until maximal, then the second largest, and so on. Each step is an adjacent-prime exchange, giving upward ratio 1+o(1) uniformly by PNT, since epsilon P tends to infinity.

Let R=ceil(2 log P/log(3/2)). Use orders n=R,...,s-R, each traversed as above. The ratio of the product of the n largest primes to that of the n smallest is the ratio of products of the d=min(n,s-n) largest and smallest (after canceling overlap). Here d>=R. Among the paired factors, R can be chosen with numerator >=9P/10 and denominator <=3P/5 (PNT gives more than R in both ranges). All other ratios are >=1. Thus the spread is >=(3/2)^R>=P. Passing from the last product of order n to the first of order n+1 causes no upward jump: the next first is obtained from the previous first by multiplying by a prime <=P. The initial log C is O(log^2 b). The last log C, omitting only R of the pool primes, is

    log D + theta(P)-theta(epsilon P)-O(R log P)
       = (1+o(1)) b/log b.

Here theta is the prime Chebyshev function. This proves dense coverage of a large interval of residual inverses but does not yet bridge from small residual inverses.

## 3. Dense initial ladder and the join

Set q0=floor(b^(1/5)) and Q=floor(sqrt b). Take a new pool of primes q0<p<=Q, with size s0~Q/log Q, and n0=floor(s0/4). Use the normalized CRT identity (as in Agent54): for any n distinct primes from the pool, L=prod p_i, choose 1<=h_i<p_i with h_i (L/p_i)=-1 mod p_i. Then sum h_i/p_i=M-1/L for an integer 1<=M<=n. Increase h_1 by (n-M)p_1, and divide all terms by n. The identity becomes

    1-sum h_i/(n p_i)=1/(n L).

The maximum denominator is <=nQ<=n0 Q=O(b/log b)<b for large b. The term count J<nQ because the sum of reciprocals is <1 and every denominator is <=nQ. In particular J=o(b). Traverse each order n=1,...,n0 by the same adjacent-prime procedure. Within an order, the upward ratios are 1+o(1), since every prime exceeds q0.

We verify that order transitions introduce no upward jump for all sufficiently large b. Let R0=ceil(log(2Q)/log(3/2)). If n<=R0, the n+1 smallest pool primes are <=2q0 and the n largest >=Q/2 (PNT), hence the product spread is >=(Q/(4q0))^n >=4q0 eventually, since Q/q0^2 tends to infinity. The next order's initial value C=(n+1)L is at most 4q0 times the current initial C=nL. If n>R0, pair the first R0 pool primes, all <=Q/2, with the last R0, all >=3Q/4; since n<=s0/4 no overlap occurs between the smallest and largest n. Product spread >=(3/2)^R0>=2Q, whereas the next first value grows by a factor at most 2Q. Thus the last-to-first transitions do not jump upward. The first C is the smallest prime >q0, hence <=2q0=o(b); the last log C is at least n0 log(Q/2), of order Q, much larger than log^2 b. Joining to the first value of the large ladder from Section 2 therefore causes no upward jump.

All term counts in both ladders are o(b), uniformly, and all denominators <b. Given ell>=b, M=(ell-J)C is an integer (ell-J>0) and each upward ratio is bounded by the corresponding bound for C divided by 1-J_max/ell=1-o(1). This proves result 1. In particular the first mean is <ell b, the last satisfies log(M/ell)>=(1-o(1))b/log b, and any H between these two endpoints admits a mean in [H,(1+o(1))H] by the first crossing; monotonicity of the entire sequence is unnecessary.

## 4. Consequence for avoiding colorings

Agent27's forced-interval theorem gives least red b>a, b<=ell and blue interval [H,N], where N=k ell a, H=kb+P_b-b<=k(b+1). The theorem extends directly to a=2: initial red [k,ka] follows by the same inverse-dilation argument, and the red k-sum intervals still overlap because their gap P-b+t(P-ka)<=2P-b-ka<=-b for t>=1 and a>=2. The red-1 lemma gives b>a unchanged; H<=N for ell>=b>a>=2. Thus N/H>=a b/(b+1).

The small ladder terms are blue. If the last mean reaches H, the first crossing is below N for all sufficiently large b, since N/H>=2b/(b+1) and the mesh tends to 1. It produces a blue U_ell using the J small terms and ell-J copies of M. Hence an avoiding coloring must satisfy

    k(b+1) >= H > M_last >= ell exp((1-o(1)) b/log b).

Taking logs gives the uniform coefficient 1 in result 2. Equivalently along any such avoiding sequence with b tending to infinity, b<=(1+o(1))log(lambda) log log(lambda). This is a structural improvement for fixed a and applies to all a>=2.

## 5. Scaling and a certified larger ratio range

An explicit elementary scaling lemma (independently obtained by Agent65 in the concurrent report cited above): every positive residual r=1/y-sum 1/x with 1<=y<x<b can be converted to target 1 with the same residual by adding y-1 copies of 1/y (none if y=1). Let C_m be as above. If a target-1 witness for C uses denominators <=B, then for every integer h>=1,

    1-(h-1)/h-sum_i 1/(h x_i)=1/(h C),

with all denominators <=hB (ignore the zero coefficient at h=1). Therefore C_b>=floor((b-1)/B) C for all b>=B+1. In particular, setting h=floor((b-1)/B)>=1 gives b<=(h+1)B and

    beta_b=C_b/b >= C/(2B).                                      (3)

Use the certified value C_104 = 4693559110784424071552988327071891520/52541 from [Agent22's exact scan](uniform-subpower-localization-agent22.md). The exact replay below independently checks one positive residual of that size using 55 terms of denominators at most 103. Thus for b>=104, (3) already improves the old tail bound C_104/3753 to C_104/206. A new stronger witness with 54 terms, maximum denominator 166, has inverse residual 2*C_104. In (denominator,multiplicity) notation the complete list is

    (15,2),(18,1),(21,2),(27,2),(33,1),(43,5),(47,3),(49,5),
    (53,1),(61,1),(64,1),(69,1),(79,1),(81,1),(82,1),(87,1),
    (91,1),(93,1),(94,1),(97,3),(101,2),(102,1),(103,1),(106,1),
    (115,1),(116,1),(118,1),(124,1),(128,1),(129,1),(133,1),
    (141,2),(148,1),(155,2),(156,1),(166,1).

Direct rational addition verifies 1-sum m/x=1/(2*C_104). No claim that this is optimal or that 166 is minimal.

For 104<=b<=166, monotonicity gives beta_b>=C_104/166. For b>=167, apply (3) to the new witness, with C=2*C_104 and B=166, obtaining the same lower bound. Consequently no b>=104 can be a critical slope beta_b<=A when A<C_104/166. The earlier theorem of Agent22 verified all required strict-jump critical endpoints below 104, using integral residuals or its two-block rational rounding criterion. Its argument needs only the exclusion of larger critical slopes, not a specific tail estimate. Replace the old tail by the present elementary argument. This establishes result 3, with no new claim about exact C_b for b>104.

## Reproducibility and limitations

Run `python3 problems/mixed-reciprocal-rado/sims/dense_crt_ladder_agent56.py`. Exact diagnostics: 1,100 normalized CRT identities, 2,662 grouped identities satisfying (1), 1,330 adjacent-prime steps, two instances with 1/2<left side of (1)<=1, the 55- and 54-term rational witnesses and their first ten scalings. Tests where (1) fails are not certificates. All asserted checks passed locally. The asymptotic mesh is proved above, not inferred from finite experiments. The earlier certified strict-jump checks are inherited, not repeated. The original P5.2 remains open; both exact-transition and unrestricted-ratio divisibility problems remain. No solved-original count increment.
