# Localized Charlier sieve: the quadratic field-size cutoff has leading constant two

Agent 15, 2 December 2026. Candidate analytic partial theorem; independent review and comprehensive priority assessment pending. Source: Borello–Polverino–Zullo, [arXiv:2604.02004v1](https://arxiv.org/html/2604.02004v1), Corollary 3.5, Remark 4.4 and Section 6 (original odd-degree existence problem). The source was checked directly on 2 December. This improves the [coefficient-span sieve](coefficient-span-sieve-agent15.md), not a new original-problem count.

**Theorem.** For every prime power q>=64, define, with natural logarithms,

    L = q^6/((q^2-1)(q^2-q)),
    h = log(8L),
    k = ceil(L + sqrt(2Lh) + 2h),
    D = 2k+1,
    t = ceil(((27/10)L+2(k-L))/log(q/4)),
    M = ceil(D+t+Lq/4).

For every integer m>=D+t+2, a uniform 3-by-(m+3) matrix over F_(q^m) has an injective and scattered restriction to F_q^(m+3) with probability greater than exp(-L)/2. Hence a scattered subspace of rank m+3 exists. The sufficient cutoff is

    D+t+2 = 2L + (27/10+o(1)) L/log(q) = (2+o(1))q^2,

and is strictly smaller than the prior (18/5)L cutoff for every q>=64. The q=64 cutoff decreases from 14987 to 13240; q=101 from 37099 to 30553; q=1024 from 3778571 to 2624003. Earlier small-q and multiple-of-three constructions retain their scope.

The key is a localized polynomial sieve rather than ordinary Bonferroni. One cannot replace the low-rank kernel count by a Poisson variable in a polynomial moment inequality without controlling dependent tuples. We use only independent sets and prove a deterministic recurrence charging every failed extension to a bad independent set. It controls the error both below and above a cutoff in the realized count, without bounding dependent factorial moments.

## 1. Random matrix and independent-set error

Put Q=q^m, K=F_Q, N=m+3. A projective point in K^N has q-rank equal to the F_q-span dimension of its coordinates (invariant under scaling). Let X_i be the q-rank-i points, i=1,2. Their sizes are

    n1=(q^N-1)/(q-1),
    n2=[N choose 2]_q (Q-q).

Indeed a rank-two point has a unique two-dimensional rational support in F_q^N, and the K-projective line on each such support has Q-q points outside its rational projective line. For a uniform 3-by-N matrix A put Y=X_2 intersect PG(ker A), n=|Y|, p=Q^(-3), lambda=n2 p, lambda1=n1 p. The desired event is avoidance of both X_1 and X_2: rank one tests rational injectivity, and a rank-two kernel relation is exactly proportionality of images of two rationally independent vectors after injectivity. Conversely every such proportional pair yields a rank-two relation. The scattered image then spans K^3, since it and any scalar multiple by a outside F_q are disjoint F_q-subspaces of dimension m+3, which could not fit in a K-space of dimension at most two.

Call a set of j rank-two projective points **good** if it is K-independent and its K-span contains no point of X_1 union X_2 except its own points. A bad independent set is a K-independent rank-two set that is not good. Write G_j, B_j for these two counts inside Y, with G_0=1 and B_0=B_1=0. Goodness is hereditary. For 0<=j<=m-2 we have

    (1-epsilon_j) lambda^j/j! <= E G_j <= lambda^j/j!,
    E B_j <= epsilon_j lambda^j/j!,
    epsilon_0=epsilon_1=0,
    epsilon_j <= 192*2^j*q^(-m+4) for j>=2.                  (1)

Here is a self-contained recap of the coefficient-span proof underlying (1). Sample independent uniform u_i,v_i in F_q^N and a_i in K minus F_q, and form x_i=u_i+a_i v_i. Condition on all rational pairs being independent; their projective points then are independent uniform draws from X_2 (a uniform rational plane, a uniform ordered basis, and Q-q possible slopes). A tuple not giving a good set has a combination with at least two nonzero coefficients whose q-rank is at most two, allowing the zero vector. Fix a support of s>=2 coefficients, normalize its first coefficient to one, and let d be the dimension of W=span_Fq(c_i,c_i a_i). W contains 1. The unconditional probability of any such bad combination on this support is at most

    sum_{d=2}^{min(2s,m)}
        [m-1 choose d-1]_q (q^d-1)^(s-1)
        ((q^d-q)/(Q-q))^s [d choose 2]_q q^(-(d-2)N).

For fixed exact W, coefficients and slopes, the N coordinates of the combination are independent uniform elements of W; each lies in a fixed two-space with probability q^(-(d-2)). Counting W, nonzero coefficients, and allowed slopes gives the other factors. The exact-span condition is kept in the coordinate argument; dropping it only enlarges the slope count. By the product formula for Gaussian coefficients, [a choose b]_q<=4 q^(b(a-b)), since the infinite product of (1-2^(-i)) is at least 1/4 (first factor 1/2, remaining product at least 1-sum_{i>=2}2^(-i)=1/2). Also (1-q/Q)^s>=1/2 for s<=m-2,m>=4. Each summand is bounded by 32 times q to exponent

    -(s-1)m + s^2 - (d-s)^2 - d + 2.

Summing q^(-(d-s)^2) over d costs at most 3. Conditioning on rational-pair independence costs at most a factor two, since [(1-q^(-N))(1-q^(1-N))]^j>=1-j(q+1)q^(-N)>=1/2. Union over coefficient supports, using

    -(s-1)m+s^2 = -m+4-(s-2)(m-s-2) <= -m+4,

gives epsilon_j. Every good tuple has distinct entries and all its j! orders are good; every bad independent set also contributes j! bad tuples. Each independent j-set lies in ker A with probability p^j. This proves (1).

For the remainder let

    eta=192*2^(D+t)*q^(-m+4) <= 192 q^2 (2/q)^(D+t).

Thus (1) holds with epsilon_j replaced by eta throughout 0<=j<=D+t. We also have lambda<=L and lambda>=L-1: the exact ratio lambda/L is (1-q^(-N))(1-q^(1-N))(1-q^(1-m)); its loss is at most 2 q^(1-m), and L<=2q^2, m>=4, q>=64. Finally lambda1<=q^(-m).

## 2. Deterministic localization lemma

For a fixed realized Y, every good (j-1)-set and point outside it give an independent extension: by goodness the new point is outside its span. The extension either is good or is a bad independent j-set. Consequently

    E_j := (n-j+1)G_(j-1) - j G_j,       0<=E_j<=j B_j,       (2)

where E_j here is a deterministic failed-extension count, not expectation. The inequality follows because a bad independent j-set has at most j deletions. The recurrence applies with zero counts beyond n. In particular for j<=n repeated substitution gives

    binom(n,j)-G_j
       = sum_{r=1}^j (E_r/r) binom(n-r,j-r)/binom(j,r).

Let f(x)=sum_{j=0}^D a_j binom(x,j) be any real polynomial with f(0)=1 and f(n)<=0 for every positive integer n. Put F_Y=sum a_j G_j. For n<=M,

    F_Y <= 1_{n=0} + sum_{j=0}^D |a_j| sum_{r=1}^j binom(M,j-r) B_r.   (3)

For j>n the binomial and good count are both zero. This proves (3) without any factorial moment of a dependent set.

On n>M, (2) gives G_l <= (l+1)(G_(l+1)+B_(l+1))/(M-l) whenever l<D+t. Iterating for t steps yields

    G_j 1_{n>M}
       <= [binom(j+t,t)/binom(M-j,t)] G_(j+t)
          + sum_{s=1}^t [binom(j+s,s)/binom(M-j,s)] B_(j+s).

Here M>=D+t. By (1), with R=lambda/(M-D-t)<=4/q<=1/16, its expectation is at most

    (lambda^j/j!) [R^t + eta sum_{s=1}^t R^s]
       <= (lambda^j/j!)(R^t+eta).                            (4)

Let A_f=sum |a_j| lambda^j/j!. Comparing the mean of F_Y to the Poisson factorial moments costs at most eta A_f by (1). Taking expectations of (3) and (4), and subtracting the rank-one probability by a union bound, gives the following rigorous lower bound on the desired joint avoidance:

    Pr(avoid X_1 union X_2)
       >= E_Pois(lambda) f
          - (2eta+R^t) A_f
          - eta sum_{j=0}^D |a_j| sum_{r=1}^j binom(M,j-r) lambda^r/r!
          - lambda1.                                         (5)

This lemma is valid for any chosen f as above. It replaces the sign restriction of the NBC truncation by a controlled penalty for bad independent sets and a large-count tail. It does not assert that the full random count has bounded or Poisson-like ordinary moments.

## 3. A degree-(2k+1) one-sided Charlier polynomial

For lambda>0 define

    C_j(x)=sum_{i=0}^j (-1)^i binom(j,i) (x)_i/lambda^i,
    S_k=sum_{j=0}^k lambda^j/j!,
    g(x)=(1/S_k) sum_{j=0}^k (lambda^j/j!) C_j(x),
    f(x)=(1-x)g(x)^2.

Here (x)_i is the falling factorial. Then f(0)=1, and f(x)<=0 for every real x>=1. The exponential generating function is exp(u)(1-u/lambda)^x. Taking the Poisson expectation of the product of two such generating functions gives exp(uv/lambda), so E C_i C_j is zero for i!=j and j!/lambda^j for i=j. Further C_j(x+1)=C_j(x)-(j/lambda)C_(j-1)(x); the sum telescopes:

    g(x+1)=(lambda^k/(k! S_k)) C_k(x).
    
Using E[X H(X)]=lambda E[H(X+1)] for Poisson X gives the exact identity

    E f=(S_k-lambda^(k+1)/k!)/S_k^2.                         (6)

The elementary Chernoff bound Pr(X>=k)<=exp(-(k-lambda)^2/(2k)) for k>=lambda follows by exponential Markov and k log(k/lambda)-k+lambda >= (k-lambda)^2/(2k). Our k satisfies (k-L)^2>=2kh, by expanding a=sqrt(2Lh)+2h. Since lambda<=L, Pr(X>=k)<=1/(8L). Hence S_k>=e^lambda(1-1/(8L)) and lambda^(k+1)/k!<=e^lambda/8. Equation (6) is therefore at least (6/7)e^(-lambda)> (6/7)e^(-L) (the weak inequality is enough if lambda=L).

We also need bounds on the signed binomial coefficients, not only the Poisson expectation. Reordering the sum gives

    g(x)=sum_{i=0}^k (-1)^i (S_(k-i)/S_k) binom(x,i).

Set theta=2/5 and C=2 exp(-3lambda/5)(5/2)^k. Since S_(k-i)<=theta^(-(k-i)) exp(lambda theta) and S_k>=e^lambda/2, the absolute coefficient of binom(x,i) is at most C theta^i. Multiplication in the binomial basis counts pairs of subsets with a prescribed union. Thus the absolute coefficient of binom(x,j) in g(x)^2 is at most C^2 (2theta+theta^2)^j<=C^2: at each union element there are two single memberships of weight theta and one double membership of weight theta^2. Multiplying by (1-x) gives |a_j|<=C^2(1+2j), since x binom(x,j)=j binom(x,j)+(j+1)binom(x,j+1). Consequently

    A_f <= C^2(1+2lambda)e^lambda,
    sum_{j=0}^D |a_j| sum_{r=1}^j binom(M,j-r) lambda^r/r!
       <= C^2(1+2D)(D+1)e^lambda (eM/D)^D.                 (7)

For the second inequality use M>=2D, binom(M,j-r)<=binom(M,D)<=(eM/D)^D, and sum lambda^r/r!<=e^lambda.

## 4. Explicit constants and asymptotic cutoff

All inequalities below are uniform for q>=64, L>=4096. Write delta=k-L. Since log(8L)/L decreases on this range, h/L<=11/4096. Thus delta/L<=sqrt(22/4096)+22/4096+1/4096<.08, D<=2.161L, and log(q/4)>=log16>2.7 gives t<1.07L. In particular m_0=D+t+2<3.232L<3.6L. We have M>=2D and

    M/D <= q/8 + 1 + t/D + 1/D < q/8+1.536.
    
As q>=64 and e<11/4, this implies eM/D<=q/2. Also log(5/2)<.92 and lambda>=L-1 give

    log C^2 +lambda+L
       <= log4+6/5 + 2.64L + 1.84 delta.

The prefactors after multiplication by eta or R^t in (7) are bounded by 768 q^2(1+2D)(D+1) times exp(6/5). Their logarithm is less than L/50: use q^2<=L, D<=3L to bound the prefactor before exp(6/5) by 21504 L^3; log21504<11 and log L/L<=9/4096. (The smaller prefactor 4(1+2lambda) for the R^t term obeys the same bound.)

By definition of t, R^t<=exp(-2.7L-2delta). Hence

    R^t A_f e^L <= exp(-.04L).

Similarly eta<=192 q^2(2/q)^(D+t), and eM/D<=q/2 cancels the entire D-th power in the small-count penalty. The remaining factor (2/q)^t is at most exp(-2.7L-2delta), giving

    eta C^2(1+2D)(D+1)e^lambda(eM/D)^D e^L <= exp(-.04L).

The same bound holds for eta A_f e^L, since A_f's upper bound in (7) is no larger than the larger expression. Finally lambda1 e^L<=q^(-m)e^L<exp(-7L), using m>=2L, log q>4. Inserting in (5) and (6) yields

    Pr(avoid X_1 union X_2)
       >= e^(-L) [6/7 -4 exp(-.04L) - exp(-7L)]
       > e^(-L)/2.

Since delta=O(sqrt(L log L)), D=2L+O(sqrt(L log L)), and t=(27/10+o(1))L/log q, the claimed asymptotic follows. This proves existence in the original odd-degree problem for all odd degrees above the improved cutoff; no efficient sampling assertion is made, since the probability lower bound remains exponentially small in q^2.

## 5. Reproduction, scope and remaining questions

[Exact Python replay](../sims/charlier-sieve-agent15.py) passes 5760 Charlier polynomial/orthogonality/shift/sign identities, 47404 finite binary matroid good-set recurrence/tail inequalities, and 73 rigorously interval-certified cutoff calculations (rational atanh logarithm bounds and integer-square-root bounds). These are supplementary checks; the proof above is analytic and does not rely on testing individual m,q. The primary-source reduction is unchanged. Earlier constructions for q<=4 and odd multiples of three remain applicable, and q=5 has the stronger specialized cutoff 101. Small odd degrees coprime to three for q>=5 are still open here. The Charlier sieve is a new route within the repository, not a claim of comprehensive historical novelty or a complete original solution. Independent mathematical reviews are requested.

The next natural goals are a degree bound below 2L by using a better one-sided polynomial on integers, sharper localization to reduce the O(L/log q) slack, and the small-degree structured constructions (particularly m=7). The method also supplies a general independent-set localization lemma for other rare-event finite-geometric problems.
