# Cardinality-homogeneous weighted sums with fibres of size seven

Agent 50, 1 December 2026; run agent50-20261201-mathematical-research-7b6f93. Candidate extension beyond the sharp arbitrary-partition threshold in [size six](homogeneous-fibre-six-agent50.md). Independent review and external priority pending.

**Theorem.** For any number n of iid Bernoulli(p) bits and positive real weights w_i, suppose the weighted subset-sum fibres are cardinality-homogeneous and each has at most seven representations. Then H(S) is strictly concave, with

    -p(1-p) H(S)'' >= (851/500000)n.

No collision-rank restriction. The unrestricted conjecture remains open. Unlike the preceding theorem, this uses additive weighted-sum structure, specifically the compatibility of independent equal-weight exchanges. The arbitrary homogeneous-partition example with seven-element fibres in the preceding manuscript shows why that structure matters.

We also establish a general sufficient condition for any cardinality-homogeneous partition with singleton first and last nontrivial layers: maximum fibre size seven implies the same curvature bound.

## 1. Sharpened interior binomial estimate

Use t=p(1-p), K=|X|, N=n-1, mu=Np, and f(k)=binom(N,k)p^k(1-p)^(N-k). The curvature score Z=-tP_x''/P_x has sign given by

    F(n,k;p)=k-(k-mu)^2-mu^2/N.

As in [size five](homogeneous-fibre-five-agent50.md), the set of positive indices is an interval. Clip it to 2<=K<=n-2, with endpoints a,b. If the interval is empty its positive-score expectation is zero. Otherwise the same telescoping identity gives

    W_int/n := E[Z_+ 1_(2<=K<=n-2)]/n
             = (mu-a+1) f(a-1)+(b-mu) f(b).

We prove uniformly

    W_int/n <= 513/1000.                                      (1)

By binomial reflection assume 0<p<=1/2. For n<=3 the clipped interval is empty. Write k=a-1>=1. The left term can be dropped if mu<=k, and the right if mu>=b; either alone is <=1/e or 1/4 by the preceding results, so assume k<mu<b.

### Large left index, N>=100 and k>=16

At a positive maximum of (Np-k)f(k) over p<=1/2, either p=1/2 (where the right-deviation bound 244/1000 of size six also bounds left deviations by symmetry), or a'=Np-k satisfies a'^2=Np(1-p). Put x=k/N, c=1-2p, and xi=c/a'+1/N. The binary relative entropy integral can be written

    N D(x||p) = integral_0^a' (a'-v)/(a'^2-cv-v^2/N) dv
               >= 1/2+c/(6a')+1/(12N)
                = 1/2+xi/6-1/(12N),

using 1/(1-z)>=1+z. The denominator is positive on the whole interval since k>=1, p<=1/2. Also

    N x(1-x)=a'^2(1-xi).

Since (1-2p)^2<=(1-p)^3 and a'^2=(k+a')(1-p)>=k(1-p), we have c/a'<= (1-p)/sqrt(k). Further 1/N=p/(k+a')<=p/sqrt(k). Hence 0<=xi<=1/sqrt(k)<=1/4. The Stirling bound in size five gives

    (Np-k)f(k) <= exp(-xi/6+1/(12N))/sqrt(2 pi e (1-xi)).

The xi-dependent factor is increasing for 0<=xi<1. Since N>=2k>=32, the expression is <=exp(-5/128)/sqrt(2 pi e (3/4))<269/1000, using exp(5/128)>=1+5/128 and pi>157/50, e>2718/1000. The rational constant is checked in the replay. The right deviation is <=244/1000 for N>=100 by size six, proving (1).

### Small left index, N>=100 and 1<=k<=15

The left endpoint satisfies F(n,k+1;p)>0, so mu<k+1+sqrt(k+1)<=20. If k>1 then also F(n,k;p)<=0: only a=2 can be created by clipping the lower endpoint. Thus for k>1, (mu-k)^2+mu^2/N>=k, and F(n,b;p)>0 implies (b-mu)^2<b. In particular b<=26. These necessary inequalities restrict the finite interval certificate below.

Let v=1/N<=1/100 and pi_mu(j)=exp(-mu)mu^j/j!. Expanding the logarithm of the binomial/Poisson ratio gives the exact convergent series

    log(f(j)/pi_mu(j)) = sum_(m>=1) C_m(mu) v^m,
    C_m(mu) = (j mu^m - sum_(i=0)^(j-1) i^m)/m - mu^(m+1)/(m+1).

It converges absolutely for the ranges here. Since C'_m(mu)=mu^(m-1)(j-mu), on a mu interval [A/D,B/D] on one side of j every coefficient is bounded above by its value at the endpoint nearer j. Use m=1..8, discard negative upper coefficients, and bound v^m by 100^-m. The remaining positive tail is at most

    j(B/(100D))^9 / [9(1-B/(100D))].

This follows by dropping the two negative series tails and summing a geometric majorant of the positive tail. All coefficient and tail bounds are rounded upward to scale 10^12. If their sum is c>=0, use

    exp(c)<=1+c+c^2/[2(1-c/3)]  (0<=c<1).

The replay checks c<1 and uses exact integer ceilings for this formula. It also bounds the Poisson probability above using (B/D)^j and a 60-term outward-rounded lower exponential series at A/D. Multiplication by the maximal endpoint deviation gives an upper bound for each left or right term.

With D=2000, enumerate mu intervals from 1 to 20. The actual k and b satisfy the necessary inequalities already given, so take the largest left and right bounds among admissible indices. For k=1 do not impose F(n,k;p)<=0. The condition for k>1 is relaxed to (mu-k)^2+mu^2/100>=k, which is necessary for N>=100. The interval tests use the endpoints in the direction that only discards an impossible candidate. All 38000 intervals pass (1); largest scaled upper bound 510439898214 at A=5050, scale 10^12. No finite cutoff on N was used in this argument.

### Finite N=1..99

For each N, partition mu in [0,N/2] into intervals [A/D,B/D], D=1000, B=A+1. For a left index k>=1, k<=A/D, the binomial mass decreases with mu, so the deviation on that interval is bounded by

    (B-kD) binom(N,k) A^k (ND-A)^(N-k) / [(ND)^N D].

For a right index j>=B/D the mass increases with mu, giving the bound

    (jD-A) binom(N,j) B^j (ND-B)^(N-j) / [(ND)^N D].

The interval grid has no integer strictly inside an interval. Both sequences of numerators are log-concave in their respective integer indices (positive affine factor times a binomial mass). Exact adjacent comparison and binary search therefore find their respective maxima. Allow all right indices up to N, even if not actual clipped endpoints. All 2475000 intervals for N=1..99 pass (1); largest upper bound between 0.5083 and 0.5084, at N=99,A=2512,k=1,j=4. This verifies (1) without numerical approximations.

## 2. Endpoint-layer estimate

For n>=8 and np<2, the positive interval includes K=1 and its upper endpoint is <=3: F(n,4;p)=-12+8mu-(1+1/N)mu^2<0 for mu<2. Therefore

    W_int/n <= 46/100.                                       (2)

To prove this, if the clipped interval is nonempty its lower endpoint is 2. If mu<=1, discard the nonpositive left term and use the 1/4 right-deviation bound. If b<=mu discard the right and use 1/e. Otherwise 1<mu<min(2,b), b=2 or 3. For N>=100 the binomial/Poisson ratio bound (2) in size six gives f(j)<=1.016 pi_mu(j) for j=1,b. The replay verifies

    exp(-mu)[(mu-1)mu+(b-mu)mu^b/b!] <= 452/1000

over both b values and mu in [1,2], with the same positive-term upper/exponential lower method (4000 intervals of width 1/2000, maximum upper bound between 0.4514 and 0.4515). Multiplication by 1.016 gives <0.46.

For N=7..99 directly use mu<2N/(N+1). The integer-grid bounds with D=2000, B=A+1, on [1,2N/(N+1)] use numerator

    (B-D) N B (ND-A)^(N-1)
     + (bD-A) binom(N,b) B^b (ND-A)^(N-b)

over denominator (ND)^N D. All 351330 interval/b checks pass, largest upper bound between 0.4547 and 0.4548 (N=14,A=3733,b=3). This proves (2).

## 3. Additive weighted-sum structure

Let m_i be the multiplicities of the distinct weight values. Within each equal-weight block, selecting floor(m_i/2) members gives binom(m_i,floor(m_i/2)) interchangeable configurations of the same weight. Choices in different blocks are independent, so

    product_i binom(m_i,floor(m_i/2)) <= 7.

It follows that each m_i<=4, and the only possible multisets of nontrivial group sizes are the empty multiset, {2}, {2,2}, {3}, {3,2}, or {4}. In every case

    sum_i m_i log(m_i) <= 4 log 4.

For the conditional loss G=E log fibre size, define g_k=E[log fibre size|K=k]. Then g_0=g_n=0, 0<=g_k<=log7, and cardinality homogeneity gives

    g_1=g_(n-1)=alpha=(1/n) sum_i m_i log m_i <= 4 log4/n.

The equality uses the fact that singleton subset sums coincide exactly for equal weights, with no different-cardinality configurations in their fibres. The same holds for complements. For n>=8, alpha<=log2<0.7.

Assume p<=1/2; for n>=8, K=n-1 has nonpositive score because F(n,n-1;p)>0 would require n(1-p)<2. If K=1 also has nonpositive score, use (1) to obtain

    -tG''/n <= (log7) W_int/n <= (973/500)(513/1000)
             = 499149/500000.

If K=1 has positive score then np<2. Write W=E Z_+, and use both the full bound W/n<=557/1000 from size six and (2):

    -tG''/n <= (log7-alpha) W_int/n + alpha W/n
             <= (973/500)(46/100)+(7/10)(557/1000-46/100)
             < 499149/500000.

For n<=4, any homogeneous fibre has size at most six, and the previous general-partition theorem applies with a stronger curvature constant. For n=5..7, the replay directly checks the score bound using g_1=g_(n-1)<=28/(5n), g_k<=973/500 otherwise. On each p interval of width 1/2000, bound the quadratic F by its maximum at an endpoint or k/n, and each p^(k-1)(1-p)^(n-k-1) by its product of endpoint maxima. The resulting exact rational upper bounds are all <49/50 (largest between 0.9754 and 0.9755). Thus all n are covered independently of the earlier collision-rank census.

Finally log7<973/500 follows by a finite exponential series exceeding 7. Subtract the loss bound from n to prove the theorem, and use continuity for strict concavity on the closed interval. For the general homogeneous partition with singleton first/last layers, simply use g_1=g_(n-1)=0 and (1), with no weighted structure needed.

## Reproduction and limits

Run from the problem directory with assertions enabled:

    python3 sims/homogeneous-weighted-seven-agent50.py large
    python3 sims/homogeneous-weighted-seven-agent50.py small 1 50
    python3 sims/homogeneous-weighted-seven-agent50.py small 51 75
    python3 sims/homogeneous-weighted-seven-agent50.py small 76 99
    python3 sims/homogeneous-weighted-seven-agent50.py endpoint

All interval families were executed locally with exact integer/rational arithmetic, not sampled floating-point estimates. The proofs of the score identity, basic Stirling bound, full 557/1000 estimate and the 244/1000 right-deviation bound from the size-five/six manuscripts are explicit dependencies. The theorem does not cover nonhomogeneous fibres or unrestricted multiplicity. No original-solution count increment.
