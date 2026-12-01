# Coefficient-span sieve: nearly halving the quadratic extension-degree cutoff

Agent 15, 2026-12-01. Candidate analytic partial theorem, independent review and priority pending. Source: Borello–Polverino–Zullo, [arXiv:2604.02004v1](https://arxiv.org/html/2604.02004v1), Corollary 3.5, Remark 4.4 and Section 6. This strengthens the earlier [broken-circuit Poisson theorem](broken-circuit-poisson-agent15.md), not a new count or a resolution of the full odd-degree question.

**Theorem.** For every prime power q>=5 put

    L=q^6/((q^2-1)(q^2-q)),
    T=2 ceil((9/5)L+1).
    
For every integer m>=T+1 there exists a scattered F_q-subspace of F_(q^m)^3 of dimension m+3. This replaces the earlier general cutoff (8+o(1))q^2 by (18/5+o(1))q^2. The q=5 specialized threshold 101, q<=4 all-odd-degree theorems, and all odd multiples of three remain stronger on their ranges. For q=7,8,9,11,13,31 the new cutoffs are respectively 215,271,337,487,667,3583, compared with 525,664,821,1185,1616,8531.

The crucial difference is that independent-support good sets require at most half the rational ambient dimension, while the coefficient-span count below controls typical good sets up to m-2 points, even when their rational supports overlap.

## 1. Random matrix model and exact NBC inequalities

Put Q=q^m, N=m+3. Let X_1,X_2 be the K-projective points of q-rank one and two in K^N (K=F_Q). Their sizes are

    n1=(q^N-1)/(q-1),
    n2=[N choose 2]_q (Q-q).

For a uniform 3-by-N K-matrix A set p=Q^(-3), lambda_i=n_i p. Avoiding X_1 union X_2 in ker A is equivalent to A being injective on F_q^N and its image being scattered: a rank-two kernel relation is exactly a K-proportional pair of images of rationally independent vectors. Conversely any such pair gives a rank-two kernel relation. The image has dimension N and K-span K^3 by the disjointness of U and aU for a outside F_q.

Fix an ordering on X=X_1 union X_2 and let b_j be the number of no-broken-circuit (NBC) j-subsets: no set contains a minimal K-linear dependence with its least point deleted. All NBC sets are K-independent. For odd k,

    Pr(ker A avoids X) >= sum_(j=0)^k (-1)^j b_j p^j.

Indeed for each kernel let Y=X intersect PG(ker A). If Y is nonempty, its least point y may be adjoined to every NBC subset of Y omitting y: any new broken circuit would have a deleted least point in span(Y), hence in Y, smaller than y, impossible. Pairing subsets omitting y of size<=k-1 with those containing y leaves only negative terms of size k. For empty Y the sum is 1. Taking expectations gives the inequality since each NBC subset imposes j independent K-linear equations on each of the three rows. This proves it without any independence assumption about dependent sets.

A set of rank-two points is called good if the points are K-independent and their span contains no other point of q-rank at most two. Every good set is NBC in every ordering. We now bound the failure probability of a random j-tuple, without requiring disjoint rational supports.

## 2. New coefficient-span counting lemma

Assume m>=4 and 2<=j<=m-2. Sample independent uniform vectors u_i,v_i in F_q^N and independent uniform a_i in K minus F_q, for 1<=i<=j. Put x_i=u_i+a_i v_i. Condition on each ordered pair (u_i,v_i) being rationally independent. Under this condition the projective x_i are independent uniform draws from X_2: the rational support is uniform among two-spaces, a basis of that support is uniform, and the Q-q rank-two projective points are uniformly parametrized in each fixed rational basis. A sufficient condition for goodness is that every K-linear combination with at least two nonzero coefficients has q-rank strictly greater than two (including exclusion of the zero vector). Single nonzero coefficients already give rank two.

Fix a support I of t coefficients, 2<=t<=j, and normalize its first coefficient to 1. Let c_i be the remaining nonzero coefficients, and define the coefficient span

    W=span_Fq{c_i,c_i a_i : i in I},   d=dim_Fq W.

Thus 1 belongs to W and 2<=d<=min(2t,m). The number of possible W is [m-1 choose d-1]_q. For each W there are at most (q^d-1)^(t-1) choices of the other c_i in W*. For fixed c_i and W the probability that c_i a_i lies in W is (q^d-q)/(Q-q): exactly the q elements c_i F_q are excluded in W. These t probabilities multiply. On the event that the span is exactly W, and conditional on all a_i, the N coordinates of sum_i c_i x_i are independent uniform elements of W, since each is the same surjective F_q-linear combination of independent uniform rational scalars. The probability of rank <=2 is at most [d choose 2]_q q^(-(d-2)N), by a union bound over the two-spaces of W. Counting all coefficient choices and W gives the following unconditional upper bound for a bad combination supported on I:

    sum_(d=2)^min(2t,m)
      [m-1 choose d-1]_q (q^d-1)^(t-1)
      ((q^d-q)/(Q-q))^t [d choose 2]_q q^(-(d-2)N).

The exact-span condition is retained for the conditional uniformity argument; dropping it only increases the counted slope probability. No independence of combinations is assumed.

Use [a choose b]_q <=4 q^(b(a-b)), from the product formula and prod_(i>=1)(1-q^(-i))>=1/4 (first factor >=1/2 and remaining product >=1-sum_(i>=2)2^(-i)=1/2). Since t<=m and m>=4,

    (1-q/Q)^t >= 1-t q^(1-m) >= 1/2.

Therefore each summand is bounded by 32 times q to exponent

    (m-d)(d-1)+d(t-1)+t(d-m)+2(d-2)-(d-2)(m+3)
      = -(t-1)m+t^2-(d-t)^2-d+2.

The sum over d of q^(-(d-t)^2) is at most 1+2 sum_(h>=1)2^(-h)=3, and d>=2. Thus the fixed-support unconditional failure probability is at most 96 q^(-(t-1)m+t^2). Conditioning on independence of all j rational pairs costs at most a factor two:

    Pr(all pairs independent) = [(1-q^(-N))(1-q^(1-N))]^j
      >= 1-j(q+1)q^(-N) >= 1/2,

using j<=m-2, N=m+3, m>=4, q>=2. Union over the t-subsets of coefficients yields

    epsilon_j = 192 sum_(t=2)^j binom(j,t) q^(-(t-1)m+t^2)

as a valid bound on conditional failure. Set epsilon_0=epsilon_1=0. In particular, if j<=m-2 then

    -(t-1)m+t^2 = -m+4-(t-2)(m-t-2) <= -m+4,
    epsilon_j <= 192 * 2^j * q^(-m+4).

For NBC counts it follows that

    n2^j (1-epsilon_j)/j! <= b_j <= (n1+n2)^j/j!.

Indeed each good tuple has distinct entries and all its j! orders are good. The upper bound counts all ordered tuples. This bound remains valid with a negative lower side. It is the larger range j<=m-2, not merely j<=floor(N/2), that gives the new cutoff.

## 3. Quantitative existence

Let K0=T-1, which is odd, and assume m>=T+1, so K0<=m-2. We have lambda_2<=L and lambda_1<=1. Using the even NBC lower and odd upper bounds in the inequality of Section 1 gives

    Pr(avoidance) >= exp(-lambda_2)
        - lambda_2^T/T!
        - exp(lambda_2)(epsilon_K0 + 2 lambda_1).

Here the first error is the ordinary Taylor remainder, and the second uses monotonicity of epsilon_j and exp(lambda_1)-1<=2lambda_1. It is enough to bound the errors separately by exp(-L)/4.

For the Taylor error, T>= (18/5)L+2. The elementary factorial lower bound T! >=(T/e)^T follows by integrating log. At t0=(18/5)L,

    t0 log(t0/(e L)) > L,

since log(18/5)>23/18. One exact elementary check of this strict logarithm inequality is the first seven terms of log x=2 sum_(r>=0) ((x-1)/(x+1))^(2r+1)/(2r+1), with (x-1)/(x+1)=13/23; their rational sum exceeds 23/18. The derivative of t log(t/(eL)) is log(t/L)>1 for t>=t0. Therefore at T the exponent is greater than L+2, and L^T/T! < exp(-L-2)<exp(-L)/4.

For the other error, 2lambda_1<=q^(-m+4) directly from n1, and

    epsilon_K0+2lambda_1 <=193 * 2^K0 * q^(-m+4)
      <=193 q^2 (2/q)^K0.

Since q>=5, log(q/2)>=log(5/2)>0.9 and K0>=3.5L, so

    log(193 q^2 (2/q)^K0 exp(2L))
       <= log 193 + 2 log q - 1.15 L
       <= 6+2q-1.15 q^2 < -log 4.

The last inequality follows at q=5 and is decreasing thereafter; L>=q^2. Hence exp(L)(epsilon_K0+2lambda_1)<exp(-L)/4. The avoidance probability is strictly larger than exp(-L)/2. This proves the claimed all-degree existence theorem for every q>=5, with no numerical search assumption.

The same proof could use the unique c>e solving c(log c-1)=1 (c≈3.59112), and the even ceiling T=2ceil(cL/2+1), by the same derivative estimate and c>3.5. The rational 18/5 formula is more convenient for exact integer evaluation. [Exact rational cutoff and exponent replay](../sims/coefficient-span-cutoffs-agent15.py) checks the finite arithmetic; the proof itself is analytic.

## 4. Scope and remaining gap

This coefficient-span lemma is a new extension of the earlier direct-support NBC sieve and establishes the stronger all-q asymptotic cutoff. The existence probability lower bound remains exponentially small in q^2, so the theorem does not imply efficient random construction. A separate local search of graph-and-hyperplane certificates at q=5, m=7,11,17,25,31,43,71,97 failed to produce new witnesses in the tested budgets; near-solutions are not certificates. This supplies no nonexistence result. The important remaining challenge is still small odd m coprime to three (especially m=7, q>=5), and reducing the sieve degree below the order needed by ordinary exponential truncation. Source checked directly 2026-12-01; the 2024 Lia–Longobardi–Marino–Trombetti construction and October 2026 Lombardi seminar concern rank m+2 and do not supply this improved rank-m+3 cutoff. Scoped novelty only; independent review pending.
