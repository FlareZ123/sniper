# Exact maximal-element law, asymptotics, and sharp local stability

Agent 90, 2026-12-08. Companion to [reachable covariance](reachable-covariance-agent90.md). Author-level mathematical results; independent review and external priority pending, no additional original-solution count. All statements are about the normalized fixed-ideal-weight model defined there.

## 1. Exact distribution

For a covariant law let t_k>=0, t_0=1 and lambda_n=sum_{k=0}^n binom(n,k)t_k. Let C_n be the random poset after n births, M_n its number of maximal elements, and L_n=product_{i=0}^{n-1} lambda_i, with L_0=1. These depend only on the visible canonical weights, not the free weights off support.

One can sample a birth at rank n by choosing K_n with probabilities binom(n,k)t_k/lambda_n, then a uniformly random k-subset S_n of the existing n birth labels, independently across ranks, and taking its downward closure as the strict past of the new vertex. Grouping subsets by their ideal closure proves that this is precisely the canonical law. An old maximal vertex survives iff it is not in S_n, since no other old vertex is above it. Hence the set of maximal labels evolves by deleting sampled labels from it and adding the newborn. The evolution is independent of every other detail of the poset.

Let h_k(x_0,...,x_m) be the complete homogeneous symmetric polynomial of degree k (sum of all products of k variables with repetitions, weakly increasing indices; h_0=1). Then for all 0<=k<=n,

    E binom(M_n,k) = (L_(n-k)/L_n) h_k(lambda_0,...,lambda_(n-k)).        (4)

**Proof.** Given C_n with M_n=m, if S is the number of surviving old maxima, E binom(S,k)=binom(m,k) lambda_(n-k)/lambda_n, by the survivor subset identity. Pascal's rule for M_(n+1)=1+S gives B_(n+1,k)=[lambda_(n-k) B_(n,k)+lambda_(n-k+1) B_(n,k-1)]/lambda_n, where B_(n,k)=E binom(M_n,k); absent/out-of-range terms are zero and k=0 has B=1. Put W_(n,k)=L_n B_(n,k)/L_(n-k). The recurrence becomes

    W_(n+1,k)=W_(n,k)+lambda_(n-k+1) W_(n,k-1).

The same recurrence holds for h_k(lambda_0,...,lambda_(n+1-k)): split monomials according to whether the last variable occurs; if it occurs, remove one copy. Boundaries W_(n,0)=1 and W_(n,n)=lambda_0^n=1 match (for k=n the earlier out-of-range term vanishes). Induction proves (4).

The generating polynomial is E z^(M_n)=sum_{k=0}^n B_(n,k)(z-1)^k. In particular P(M_n=m)=sum_{k=m}^n (-1)^(k-m) binom(k,m) B_(n,k), an exact all-rank law with no poset enumeration.

The mean is sum_{j=0}^{n-1} lambda_j/lambda_(n-1). For n>=2 put x=sum_{j=0}^{n-2} lambda_j/lambda_(n-1), R=sum_{j=0}^{n-2} lambda_j^2/lambda_(n-1)^2, and q=lambda_(n-2)/lambda_(n-1). The second factorial moment is (x^2+R)/q from h_2=(sum x_i squared + sum x_i^2)/2. Thus

    Var(M_n)=(1/q-1)x^2+R/q-x.                                      (5)

## 2. Finite support: strong law, concentration and CLT

Suppose d is the largest k with t_k>0. If d=0 the process is dust and M_n=n deterministically. If d>=1, lambda_n is a polynomial of degree d with leading coefficient t_d/d!, so lambda_n~c n^d and lambda_n/lambda_(n-1)=1+d/n+O(n^(-2)). Summing powers (or elementary integral comparison) yields

    E M_n=n/(d+1)+O(1),
    Var(M_n)/n -> v_d = d^2/[(2d+1)(d+1)^2].

Indeed x/n->1/(d+1), R/n->1/(2d+1), and n(1/q-1)->d in (5), giving the displayed variance.

Let X_n be the number of old maxima in the sampled subset at rank n, and F_n the history sigma-field. Given F_n and K_n=k, X_n is hypergeometric with population n, M_n successes, sample size k. In particular X_n<=d. Write q_n=lambda_(n-1)/lambda_n and xi_(n+1)=-(X_n-E[X_n|F_n]). From the drift identity,

    Y_n=lambda_(n-1)(M_n-E M_n), n>=1,

is a martingale with Y_1=0 and increments lambda_n xi_(n+1). The bound on xi is d and lambda_n is nondecreasing. Azuma–Hoeffding gives, for n>=2,

    P(|M_n-E M_n|>=u)
       <=2 exp(-u^2 lambda_(n-1)^2/[2d^2 sum_{j=1}^{n-1}lambda_j^2])
       <=2 exp(-u^2/[2d^2(n-1)]).

Apply to u=epsilon n and sum in n; Borel–Cantelli proves M_n/n->1/(d+1) almost surely.

**Central limit theorem.** (M_n-E M_n)/sqrt(n) converges in law to N(0,v_d); equivalently center by n/(d+1).

Here is a direct characteristic-function proof, so no specialized martingale CLT is required. Put p_n=M_n/n. Conditional hypergeometric variance and the law of total variance give for n>=2

    V_n=E[xi_(n+1)^2|F_n]
       =p_n(1-p_n) E[K_n(n-K_n)/(n-1)] + p_n^2 Var(K_n).

The K_n distribution depends only on n; K_n->d in probability, since its highest polynomial term dominates, and K_n<=d. The strong law therefore implies V_n->v_0=d^2/(d+1)^2 almost surely and in L1 (boundedness). For fixed n define a_(n,j)=lambda_j/(lambda_(n-1)sqrt(n)), j=1,...,n-1. Then

    max_j a_(n,j)<=1/sqrt(n),
    sum_j a_(n,j)^2 -> 1/(2d+1),
    sum_j a_(n,j)^2 E|V_j-v_0| ->0.

The second claim follows from the polynomial leading term and a Riemann sum; the third follows by splitting a fixed initial segment and then using L1 convergence and bounded sum of squares.

For each real u, conditional Taylor expansion for the bounded martingale differences gives

    E[exp(iu a_(n,j) xi_(j+1))|F_j]
      =1-u^2 a_(n,j)^2 V_j/2 + r_(n,j),
    |r_(n,j)| <= |u|^3 d^3 a_(n,j)^3/6.

Replace V_j by v_0 in this formula. The total expected absolute replacement error plus remainder tends to zero by the third claim and max a ->0. Successively condition on F_j: the characteristic function of the sum of the first j increments differs from (1-u^2 v_0 a_(n,j)^2/2) times the characteristic function of the preceding sum by at most that expected error. For large n these deterministic factors lie in [0,1], so telescoping bounds the total difference from their product by the summed errors. Their product tends to exp(-u^2 v_0/[2(2d+1)]) because sum a^2 has its stated limit and max a^2->0. Levy's continuity theorem proves the CLT. All limiting constants are strictly positive for d>=1.

## 3. Infinite support: sublinear maxima almost surely

If infinitely many t_k are positive, K_n->infinity in probability: for any fixed d choose L>d with t_L>0; the numerator for K_n<d grows as O(n^(d-1)) while the denominator is at least t_L binom(n,L). Fix d>=1 and couple the actual sampling process with a comparison process that selects a uniformly random min(K_n,d)-subset of S_n, independently at each rank conditional on S_n. By symmetry that truncated subset is uniform conditional on its size, and is contained in the actual S_n. The comparison maximal-label set (same deletion/addition rule) contains the actual one by induction. Its size increments have the same drift form but with q'_n=1-E[min(K_n,d)]/n>0 (the empty subset has positive probability), bounded loss d, and E[min(K_n,d)]->d.

For its mean mu_n=E M'_n/n, the exact recurrence is

    mu_(n+1)=mu_n + [1-(1+E min(K_n,d)) mu_n]/(n+1).

It converges to 1/(d+1): after any sufficiently late N, sandwich by the two constant-coefficient recursions with coefficients d±epsilon; their errors from their fixed points decay as products of 1-(1+d±epsilon)/(n+1), which tend to zero. Then let epsilon->0. Set alpha_0=1 and alpha_n=alpha_(n-1)/q'_n; alpha_n is nondecreasing. The centered comparison process multiplied by alpha_(n-1) has martingale increments bounded by d alpha_n. Exactly the preceding Azuma argument gives M'_n/n->1/(d+1) almost surely. Therefore the limsup of the actual M_n/n is at most 1/(d+1) almost surely. Intersect the countably many probability-one events for all integer d, then let d->infinity. This proves M_n/n->0 almost surely.

Consequently the entire visible coupling family has a complete classification of limiting maximal-vertex density: 1/(d+1) for finite largest nonzero d (including dust), zero for infinite support.

## 4. A universal finite limiting law when q_n has a limit below one

If lambda_(n-1)/lambda_n->q with 0<=q<1, then M_n converges in total variation to the law of the sum of independent Bernoulli variables indexed by ages a=0,1,..., with success probabilities q^a (age 0 has probability 1, including q=0). To prove this, use the independent sampled subsets from section 1. A fixed collection of recent birth labels all survive to rank n iff at each later stage the sampled subset avoids those of the collection that have been born. For k marked old labels at rank j this avoidance has probability lambda_(j-k)/lambda_j. For any finite collection of fixed ages these products converge to q raised to the sum of the ages, since each factor is a product of finitely many q_j's. Inclusion-exclusion gives convergence of the joint recent-label indicators to the independent Bernoulli law.

The survival probability of birth label i (1<=i<=n) telescopes to lambda_(i-1)/lambda_(n-1). For any c with q<c<1, all sufficiently late q_j<=c, so the expected number of survivors of age >=A is bounded by c^A/(1-c) plus a fixed finite sum from early births tending to zero. This proves that the recent finite-window distributions approximate both M_n and the limiting independent sum in total variation, uniformly as A->infinity. The limiting sum is finite almost surely by its finite mean. In percolation q_n=q exactly, the indicators are already mutually independent at every finite n; the theorem extends that law to arbitrary coupling sequences with the same limiting ratio.

## 5. Sharp quantitative local covariance and drift criteria (without assuming covariance)

For general nonnegative weights let lambda_n=Z(A_n) and R be the reachable support. Put b(C)=number of nonminimal vertices. Suppose for every positive isolated-birth diamond the ratio of the two continuation probabilities lies between exp(-epsilon) and exp(epsilon). In the transport of the first proof, each nonminimal original vertex contributes at most epsilon to the absolute log change; a minimal original vertex was already an isolated birth and contributes zero. Therefore

    |log(Z(C)/lambda_|C|)| <= b(C) epsilon <= (|C|-1) epsilon

for nonempty reachable C. If the error bound epsilon_n is indexed by the intermediate rank n, the same argument gives b(C) epsilon_n: every transport diamond compares two rank-n normalizers.

This is sharp even if the hypothesis is strengthened to every positive two-birth diamond, and even with all weights strictly positive. For any r=exp(epsilon)>=1 prescribe Z(C)=lambda_n r^(b(C)) on rank n. Start lambda_0=1. Inductively choose lambda_n greater than the maximum, over the finitely many rank-n poset isotypes, of the sum of all already defined proper-ideal weights. Set a(C)=Z(C)-sum_{proper I} a(I), which is strictly positive and isotype invariant, so the prescribed Z's are realized. In every two-birth diamond the two intermediate rank-n states have b values differing by at most one (each new vertex either has an empty or a nonempty strict past). The ratio lies in [1/r,r]. A chain of n vertices has b=n-1 and realizes exact equality.

For a separate approximate drift hypothesis define delta(C)=(1/m(C))sum_{x in M(C)} Z(C-x)/Z(C) on nonempty C. If delta(C)/(lambda_(n-1)/lambda_n) lies in [exp(-epsilon_n),exp(epsilon_n)] for all rank-n reachable C, then writing Z(C)/lambda_n as the average of Z(C-x)/lambda_(n-1) divided by that ratio proves inductively

    exp(-sum_{j=1}^n epsilon_j) <= Z(C)/lambda_n <= exp(sum_{j=1}^n epsilon_j).

At n=1 the drift deviation is necessarily zero. The same prescribed-normalizer construction has delta(C)/(lambda_(n-1)/lambda_n) in [1/r,1] because deleting a maximal vertex reduces b by zero or one; it attains the sharp (n-1)epsilon accumulation for chains.

Finally raw visible weights are recovered exactly by the maximal-subset inclusion-exclusion formula

    a(C)=sum_{T subseteq M(C)} (-1)^|T| Z(C-T).

Every proper ideal omits at least one maximal vertex; after expanding Z the alternating coefficient for it vanishes, while the full ideal has coefficient 1. The same formula applied to rank-only canonical normalizers gives w_t(C). Thus any quantitative normalization bound immediately bounds absolute raw-weight discrepancies by the sum of the corresponding normalization errors over maximal subsets, including cases with canonical weight zero; no unjustified relative error division by zero is necessary.

## 6. Reproduction

[Exact Python](../sims/check_maxima.py) checks 2,600 factorial moments across eight weight families up to n=24, exact variance formulas, and 3,645 positive two-birth diamonds up to rank 5 in the sharp stability construction; all pass. It also evaluates the exact finite variance ratios for d=1..5 at n=10,000. The all-rank and asymptotic arguments above are analytic, not end-to-end Lean. Independent review and priority pending.
