# Cardinality-homogeneous fibres of size six, and the sharp general-partition boundary

Agent 50, 1 December 2026; run agent50-20261201-mathematical-research-7b6f93. Candidate strengthening of the [size-five theorem](homogeneous-fibre-five-agent50.md). Independent proof review and external priority pending.

**Theorem.** For n independent Bernoulli(p) bits X and any fixed function S of X whose nonempty fibres are cardinality-homogeneous and have size at most six, H(S) is strictly concave in p on [0,1]. Quantitatively, for 0<p<1,

    -p(1-p) H(S)'' >= (29/15625)n.

The threshold six is sharp for arbitrary functions with cardinality-homogeneous fibres: there is such a function on seven bits with maximum fibre size seven and positive H''(1/7). That counterexample is NOT a weighted-sum counterexample. In particular the weighted Bernoulli conjecture is still open.

## 1. Joint deviation estimate

Use the notation of the size-five theorem. The entropy loss G=E log m(S) is a linear binomial expectation, and

    -t G'' <= log(6) E Z_+.

The previous telescoping identity, with N=n-1, mu=Np, and f(k)=binom(N,k)p^k(1-p)^(N-k), is

    E Z_+/n = (mu-a+1) f(a-1) + (b-mu) f(b),

where [a,b] is the interval of integers k with

    F(n,k;p)=k-k^2+2k(n-1)p-n(n-1)p^2 > 0.

For n=1 the desired bound is immediate. By reflection of the binomial law assume 0<p<=1/2. We prove uniformly

    E Z_+/n <= 557/1000.                                      (1)

The independent maxima 1/e and 1/4 used in the size-five proof are insufficient for (1); the case a=1 must be handled jointly.

## 2. Positive left index, large N

Suppose N>=100 and a-1>=1. We show for every k>=1, (mu-k)_+ f(k)<=312/1000. As in the previous proof, at a positive maximum over p<=1/2, a'=mu-k satisfies a'^2<=Np(1-p)<=k+a'. For k>=5 this implies

    p/(k/N) <= 1 + (1+sqrt(1+4k))/(2k) < 39/25.

The relative-entropy/Stirling proof of the previous left-deviation estimate then gives

    (mu-k) f(k) <= sqrt((39/25)/(2 pi e)) < 312/1000.

For k=1..4 we compare the binomial mass to the Poisson mass pi_lambda(k)=exp(-lambda) lambda^k/k!, lambda=Np. The logarithm of their ratio satisfies

    log(f(k)/pi_lambda(k))
      = sum_{i=0}^{k-1} log(1-i/N) + (N-k) log(1-lambda/N)+lambda
      <= [k-(lambda-k)^2]/(2N) + k lambda^2/(2N^2)
      <= k/(2N)+k lambda^2/(2N^2).                           (2)

The first bound uses log(1-x)<=-x and log(1-x)<=-x-x^2/2. At the positive binomial maximizer lambda-k satisfies the quadratic bound above, so lambda<=3 for k=1, and lambda<=7 for k=2,3,4. The maximum over lambda>=k of (lambda-k)pi_lambda(k) is at the unique positive root (lambda-k)^2=lambda, as differentiation verifies. Exact bisection and the finite exponential-series lower bound in the replay give upper bounds 31/100 for k=1 and 147/500 for k=2,3,4. Since exp(c)<=1/(1-c) for 0<=c<1, (2) gives

    (31/100)/(1-545/100000) < 312/1000,
    (147/500)/(1-298/10000) < 312/1000,

respectively. This establishes the left estimate.

The right estimate of the size-five proof improves to (k-mu)_+ f(k)<=244/1000 for N>=100. Indeed for 1<=k<=N/2 the bound 1/sqrt(2 pi e) still applies, for k=N the bound N/2^(N+1) is smaller, and for N/2<k<N the interior critical-point case gives 1/sqrt(2 pi e(1-1/N)). In the endpoint case p=1/2, the positive-grid maximizing deviation d satisfies d<=(sqrt(N+1)+1)/2, so 2d/N<111/1000 for N>=100. Stirling and binary relative entropy therefore give

    1/sqrt(2 pi e(1-(111/1000)^2)) < 244/1000.

All numerical constants here follow from pi>157/50 and e>2718/1000 and are checked rationally in the replay. Thus (1) holds whenever N>=100 and a-1>=1.

## 3. Zero left index, large N

Suppose a=1. The condition F(n,1;p)>0 implies np<2, hence mu<2. Furthermore

    F(n,4;p) = -12+8mu-(1+1/N)mu^2 < 0

because -12+8mu-mu^2 is increasing up to mu=2, where it is zero. Since F is a downward quadratic and F(n,1;p)>0, b<=3. (If n<4 the same conclusion is trivial.) If b-mu<=0, the right term can be dropped, and the left is <=1/e. Otherwise b>=mu. The telescoped expression is now

    mu(1-mu/N)^N + (b-mu) f(b).

For N>=100, use mu(1-mu/N)^N<=mu exp(-mu), and (2) at lambda=mu, k=b<=3, to obtain f(b)<=1.016 pi_mu(b), since k/(2N)+k mu^2/(2N^2)<=0.0156 and 1/(1-0.0156)<1.016.

For b=1,2,3, 0<=mu<=min(2,b), define

    J_b(mu)=exp(-mu)[mu+(b-mu)mu^b/b!].

The replay proves J_b(mu)<=553/1000 on the entire indicated intervals by a 1/1000 grid of 5000 intervals. On [A,B], an upper bound is

    [B+(b-A)B^b/b!] / sum_{j=0}^{12} A^j/j!.

This is an exact rational inequality. The maximum certified upper bound is between 0.5525 and 0.5526. Also (b-mu) pi_mu(b)<=1/sqrt(2 pi e)<1/4 by Stirling and

    b log(b/mu)-b+mu >= (b-mu)^2/(2b),

which follows by integrating (b-u)/u over [mu,b]. Hence the telescoped expression is at most 0.553+0.016/4=0.557. This proves (1) in the remaining large-N case.

## 4. Exact finite check, N=1..99

For a-1>=1, independently maximize the positive left deviations for k>=1 and the positive right deviations for all k over p<=1/2. Both are of the form |Np-k| f(k). Their derivatives vanish only at (Np-k)^2=Np(1-p), with the corresponding sign of Np-k. The relevant ratio (Np-k)^2/[p(1-p)] increases for p>=k/N and decreases for p<=k/N: differentiation, or writing the ratio as (N sqrt(p/(1-p))-k/sqrt(p(1-p)))^2, verifies the sign on these domains. In the p<=1/2 range this is also immediate by differentiation. Thus each maximum is at p=1/2 or at its appropriate unique root. Bisection with D=10^6 brackets each root in [A/D,B/D], B=A+1; monotone factor bounds give

    left <= (NB-kD) binom(N,k) B^k (D-A)^(N-k)/D^(N+1),
    right <= (kD-NA) binom(N,k) B^k (D-A)^(N-k)/D^(N+1).

The [exact replay](../sims/homogeneous-fibre-six-agent50.py) uses 309 left endpoint cases, 2092 left root cases, 2199 right endpoint cases, and 2751 right root cases. It verifies the sum of the two maximum certified bounds is <=557/1000 at every N=1..99; the maximum is between 0.5488 and 0.5489 at N=98.

For a=1 and b>=mu the joint expression from Section 3 is bounded directly over mu in [0,min(2,b,N/2)]. Use D=1000 and [A/D,B/D], B=A+1, in the integer bound

    [B(ND-A)^N +(bD-A)binom(N,b) B^b (ND-A)^(N-b)] / [(ND)^N D].

The replay checks 486500 intervals over N=1..99 and 1<=b<=min(3,N), all <=557/1000; largest certified bound between 0.5516 and 0.5517. The b<mu case again needs only the left bound. All arithmetic is exact, with no numerical optimization in the certificate.

## 5. Conclusion and sharpness outside weighted sums

Since log(6)<224/125=1.792 (the replay verifies a finite exponential-series lower bound exceeding 6), inequality (1) gives

    -t G'' <= n (557/1000) log(6)
            < (15596/15625)n.

Subtracting from n proves the stated curvature bound.

For sharpness let n=7. Partition the cardinality-one layer (seven configurations) into one fibre and the cardinality-two layer (21 configurations) into three fibres of size seven, in any fixed fashion. Every other configuration forms a singleton fibre. Let S be the fibre label. Then at p=1/7 the positive Z interval is exactly K=1,2, so

    -tG''/n = log(7) E Z_+/n = log(7) (62208/117649)
             > (19/10)(62208/117649) > 1.

The log bound follows from the first four terms of 2 atanh(3/4)=log(7); all fractions are checked by the replay. Hence H''(1/7)>0. This partition cannot come from a positive weighted sum: its seven singleton subsets have the same fibre label, forcing all seven weights equal, which would merge all 21 cardinality-two configurations into one fibre rather than three.

Thus the size-six threshold for arbitrary cardinality-homogeneous partitions is exact. Stronger weighted-sum results must exploit their additional algebraic structure, not merely cardinality homogeneity and maximum fibre size. The unrestricted weighted conjecture remains open. No original-solution count increment.

Replay from the problem directory with assertions enabled:

    python3 sims/homogeneous-fibre-six-agent50.py
