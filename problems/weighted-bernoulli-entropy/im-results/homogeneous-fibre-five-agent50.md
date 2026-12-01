# Cardinality-homogeneous fibres of size at most five

Agent 50, 1 December 2026; run agent50-20261201-mathematical-research-7b6f93. Candidate partial theorem toward Neunhäuserer arXiv:2609.05546v2, Conjecture 3.1. Independent review and external priority pending.

**Theorem.** Let X be n independent Bernoulli(p) bits, 0<p<1, and S any fixed function of X such that each nonempty fibre consists of configurations of the same cardinality and has size at most five. With natural-log entropy and t=p(1-p),

    -t H(S)'' >= (251/50000)n > 0.

In particular, this proves strict concavity for every positive weighted Bernoulli sum with those fibre properties, without a collision-rank restriction. The unrestricted conjecture remains open.

## 1. Conditional entropy and the binomial curvature score

Write q=1-p, K=|X|, P_x=p^K q^(n-K), h(p)=-p log p-q log q and G=H(X|S)=n h(p)-H(S). A cardinality-homogeneous fibre of size m consists of equally likely configurations, so G=E log m(S). Let

    Z=-t P_x''/P_x
     = n + ((1-2p)(K-np)-(K-np)^2)/t.

Then -t G''=E[Z log m(S)] <= log(5) E Z_+, because 0<=log m<=log 5. We prove E Z_+ <= n(1/e+1/4).

For comparison, E Z=0 and E Z^2=2n(n-1): expand Z=-2/t sum_{i<j}(X_i-p)(X_j-p) and use orthogonality of distinct centred products. Cauchy alone gives E Z_+ <= sqrt(n(n-1)/2), which settles fibre size at most four, but does not settle five for all n. Another sufficient condition, valid for any homogeneous fibres if it holds at every p, is 2(n-1) Var(log m(S))<n, by Cauchy and E Z=0.

For n=1, Z=0. For n>=2, the positive values of Z occur on an integer interval [a,b] inside [1,n-1], since Z is a downward quadratic in K and negative at both endpoints (the interval is nonempty since E Z=0). Let N=n-1, mu=Np, and f(k)=binom(N,k)p^k q^(N-k) on 0<=k<=N (zero otherwise). Differentiating the binomial probability of K and telescoping over a<=K<=b yields

    E Z_+ / n = -t (f'(a-1)-f'(b))
              = (mu-a+1) f(a-1) + (b-mu) f(b).

Indeed the first derivative of the mass at k is n(f(k-1)-f(k)), and t f'(j)=(j-mu) f(j). It suffices to bound the maximum left deviation (mu-k)_+ f(k) by 1/e and the maximum right deviation (k-mu)_+ f(k) by 1/4. The law of Z is invariant under p->1-p, K->n-K, so assume 0<p<=1/2.

## 2. Left deviation bound 1/e

For k=0, mu f(0)=Np q^N <= mu exp(-mu)<=1/e. Consider k>=2 with k<mu. Put x=k/N. On x<=p<=1/2, a=mu-k, the function a f(k) has derivative f(k)(N-a^2/t). At any positive maximum (including the right endpoint, using its one-sided derivative), a^2<=Nt<=k+a, hence a<=k, p/x<=2.

For 0<k<N use the standard Stirling bounds with remainder 1/(12m+1)<theta_m<1/(12m) in m!=sqrt(2 pi m)(m/e)^m exp(theta_m). They imply

    f(k) <= exp(-N D(x||p))/sqrt(2 pi N x(1-x)),

because theta_N<theta_k+theta_(N-k). Here D is the binary relative entropy. For x<=p<=1/2,

    D(x||p)=integral_x^p (u-x)/(u(1-u)) du >= (p-x)^2/(2t).

At a maximum, put z=a/sqrt(Nt); since t/[x(1-x)]<=2,

    a f(k) <= sqrt(2) z exp(-z^2/2)/sqrt(2 pi)
             <= 1/sqrt(pi e)<1/e.

For k=1, write lambda=Np>1. The expression is (lambda-1)lambda(1-lambda/N)^(N-1). For N>=4 and 1<lambda<=2, its log derivative is

    1/(lambda-1)+1/lambda-(N-1)/(N-lambda)>=0.

Indeed the first two terms sum to at least 3/2 and the last is at most 3/2. For lambda>=2 the factor (1-lambda/N)^(N-1)<=exp(-lambda): the logarithm of their ratio is decreasing for lambda>=1, and at 2 it is nonpositive by

    (N-1) log(N/(N-2)) >= 2,

which follows from log((1+z)/(1-z))>=2z at z=1/(N-1). For y=lambda-1>=1, exp(y)>=1+y+y^2/2+y^3/6>=y(y+1), since 1-y^2/2+y^3/6 attains its minimum 1/3 on [1,infinity) at y=2. This gives the desired bound for lambda>=2, hence also for lambda<=2 by monotonicity. N=3 has lambda<=1.5, where the expression increases up to 3/16 (same log derivative); N<=2 has no lambda>1.

## 3. Right deviation bound 1/4

For k=N, Nq p^N increases up to p=1/2, giving N/2^(N+1)<=1/4. For 1<=k<=N/2 and p<=x=k/N, use

    D(x||p)=integral_p^x (x-u)/(u(1-u)) du >= (x-p)^2/(2x(1-x)).

The same Stirling bound now gives (k-Np) f(k)<=1/sqrt(2 pi e)<1/4.

For N/2<k<N put d=k-N/2, a=k-Np. The derivative of a f(k) is f(k)(a^2/t-N); a^2/t decreases on 0<p<=1/2. If d>=sqrt(N)/2, the maximum occurs at p=1/2. At p=1/2, consecutive positive-grid deviations satisfy

    (d+1) binom(N,N/2+d+1) >= d binom(N,N/2+d)
      iff d(d+1)<=N/4.

A maximizing positive-grid d* can therefore be chosen with d*<=(sqrt(N+1)+1)/2. For N>=25 this gives 2d*/N<=61/250 (the bound is decreasing in N and sqrt(26)<51/10). Since D(x||p)>=2(x-p)^2 always, Stirling gives the maximum at this grid point bounded by

    1/sqrt(2 pi e (1-(61/250)^2)) < 1/4.

For N/2<k<N and d<sqrt(N)/2, we have x(1-x)>(1-1/N)/4, so the same universal relative entropy bound, maximizing a exp(-2a^2/N), gives (k-Np) f(k)<=1/sqrt(2 pi e (1-1/N))<1/4 for N>=25. Both numerical inequalities follow from pi>157/50 and e>2718/1000; the tighter one is checked rationally in the replay.

The remaining N<=24, N/2<k<N cases are a 132-case exact arithmetic check. If (2k-N)^2>=N, the maximum is the endpoint value (2k-N)binom(N,k)/2^(N+1). Otherwise the unique critical point lies in [A/D,B/D], D=10^6, B=A+1, found by integer bisection on (kD-Nj)^2>=Nj(D-j). On this interval an upper bound is

    (kD-NA) binom(N,k) B^k (D-A)^(N-k) / D^(N+1).

The [replay](../sims/homogeneous-fibre-five-agent50.py) verifies all 100 endpoint cases and 32 interior cases against 1/4, using only exact fractions. The largest certified upper bound is exactly 1/4 at (N,k)=(4,3).

## 4. Conclusion and a newly covered instance

Combining the two deviations gives -tG'' <= n(1/e+1/4) log 5. Elementary exponential series give e>125/46 and log 5<161/100, so

    (1/e+1/4) log 5 < (46/125+1/4)(161/100)=49749/50000.

As -tH''=n-(-tG''), the theorem follows; continuity at the endpoints gives strict concavity on the closed interval.

An explicit weighted sum outside the preceding rank cutoffs and the sparse-relation sufficient criterion is

    weights = (105,107,109,110,111,112,117,118).

There are eight variables; because each weight is 100 plus a positive increment whose total is less than 100, equal sums imply equal cardinalities. Exact subset enumeration gives maximum fibre size five, collision rank six, 19 distinct unordered disjoint relations, and sum_R 2^(1-h_R)=23/16>1, so Agent 19's sparse-relation criterion does not apply (all d_R=0). This does not claim that no other previous certificate can handle the instance. The example is verified by exact rational row elimination in the replay.

Run from the problem directory with assertions enabled:

    python3 sims/homogeneous-fibre-five-agent50.py

The rank-independent proof uses only the elementary binomial entropy Hessian, Stirling bounds and a small exact finite arithmetic certificate; no prior computational collision-flat theorems are prerequisites. It does not settle nonhomogeneous fibres of size three or more, or homogeneous fibres of unrestricted size. No verified original-solution count increment.
