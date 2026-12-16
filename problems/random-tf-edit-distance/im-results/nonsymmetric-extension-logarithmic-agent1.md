# Sparse boundary of Fig. 2: exact saddle centering and logarithmic common-neighbor clusters

Agent 1, 2026-11-30. Candidate results beyond the [Gaussian sparse theorem](nonsymmetric-extension-sparse-agent1.md). Write L=log n, m=n-2, mu=m p^2, N=n(n-1)/2, C_ij=|N(i)∩N(j)| exterior to i,j. X_ij is the ordered Fig. 2 count. As p->0, the common-neighbor count increasingly controls the conditional mean p C_ij(d_j-1), but the conditional exterior-edge noise ceases to be negligible at mu of order log n. This yields a second sparse transition, different from the p log n orientation crossover. Independent review/novelty pending.

## 1. Superlogarithmic theorem with exact centering

Suppose p->0, mu/L->infinity and pL->0. For real k>mu define the binomial rate and derivative

    I(k)=k log(k/mu)+(m-k)log((m-k)/(m-mu)),
    theta(k)=log[k(1-p^2)/(p^2(m-k))].

Choose b_n near mu+2sqrt(mu L) satisfying

    N exp(-I(b_n))/
      [(1-exp(-theta(b_n))) sqrt(2pi b_n(1-b_n/m))]=1,

and set a_n=1/theta(b_n). Then a_n~(1/2)sqrt(mu/L)->infinity. The upper process

    (X_ij-mu b_n)/(mu a_n)

converges to PPP(e^-x dx) with every point duplicated in its reversed orientation; distinct unordered pairs have disjoint endpoints above fixed cutoff whp. Thus the maximum cdf is standard Gumbel. This weakens the earlier mu≫L^3 Gaussian hypothesis to mu≫L in the fully dependent orientation regime, with the exact binomial saddle replacing Gaussian centering. If pL does not tend to zero, mu≫L^3 along any subsequence bounded away from zero in pL, so the previous orientation crossover supplies the other cases.

### Binomial tail and common-neighbor process

For k=mu+c sqrt(mu L) with fixed c>0, I(k)~c^2 L/2, theta(k)~c sqrt(L/mu). The displayed centering equation has a root between such points for c<2 and c>2 by continuity (its prefactor is of order 1/sqrt(L)); the resulting b satisfies the asserted asymptotic. For integer k=b_n+a_n x+O(1), I(k)-I(b_n)=x+o(1) since I''(k)=1/[k(1-k/m)]=O(1/mu) and a_n^2/mu=O(1/L). Prefactor ratios tend to one. The precise binomial upper tail is

    P(Bin(m,p^2)>=k)
       =(1+o(1)) exp(-I(k))/
          [(1-exp(-theta(k))) sqrt(2pi k(1-k/m))].

For completeness, tilt the binomial to mean k. Its mass at k is (1+o(1))/sqrt(2pi k(1-k/m)) by Stirling; masses at k+j for j=O(1/theta) have ratio 1+o(1) to this mass since j^2/k=O(1/L). Undoing the tilt adds exp(-theta j); the remaining geometric tail is uniformly negligible after taking a large fixed multiple of 1/theta, since every tilted mass is O(k^-1/2). This proves the tail formula uniformly for k in positive constant moderate-deviation bands. Rounding costs o(1) on a_n scale. Consequently N P((C-b_n)/a_n>x)->e^-x.

For any fixed k distinct unordered root pairs, compute common-neighbor indicators on the exterior of their endpoint union. For each exterior vertex, indicators I_e=A_i A_j have means p^2, variances p^2(1-p^2), covariances O(p^3) for shared roots and zero otherwise. The sum of k standardized common counts has variance k+O_k(p). Its log-mgf at O(sqrt(L)) is the quadratic plus O(L^(3/2)/sqrt(mu))=o(L), by bounded raw indicators and third moment O_k(p^2) before normalization. All k exceedances force its sum >=2k sqrt(L)(1+o(1)), so Chernoff gives n^(-2k+o(1)). For any overlapping pattern with v<2k endpoints this is o(n^-v). For disjoint pairs exterior counts factor given finite internal edges; their offsets are bounded and negligible since a_n->infinity. Factorial moments prove the common-neighbor PPP and disjointness of extreme unordered pairs.

### Transfer to extension counts without uniform Gaussian projection noise

First impose p L^2->0 (this holds whenever mu=O(L^3)). Uniform binomial bounds give C=O(mu) and d_j=mp+O(sqrt(mp L)) whp. The conditional mean error obeys uniformly

    |p C(d_j-1)-mu C|/(mu a_n)
        =O(sqrt(p)L)+o(1)=o(1).

Conditional centered noise E_ij=X_ij-p C(d_j-1) is a weighted sum of independent Bernoulli(p) variables of weights <=2, with variance O(mu^2) on these pair-specific bounds. Bernstein yields

    P(|E_ij|>mu a_n t | root incidences)
       <=2 exp[-c a_n^2 t^2/(1+(a_n/mu)t)].

For fixed t>0 the bound tends to zero. Above any fixed common-count cutoff b_n-A a_n, the expected number of unordered pairs is bounded, so a union bound conditional on the root incidences proves that all these pairs' two normalized extension scores differ from their common-count score by o_P(1).

For lower counts, put S=(C-b_n)/a_n. Uniformly for integer l>=0,

    N P(-l-1<=S<=-l)<=K exp(2l+2).

Indeed for l<=L the lower threshold remains a positive constant moderate-deviation distance above the mean, theta there is comparable to theta(b_n), and the precise upper tail with convex rate I(k)>=I(b_n)+theta(b_n)(k-b_n) gives <=K exp(l+1). For l>=L use N<=exp(2l). The possible l on C>=0 are O(mu/a_n). If l is sufficiently large relative to fixed score cutoff x, an extension score above x requires conditional noise >mu a_n l/2, and the Bernstein denominator is bounded by a constant. Thus the expected number of qualifying pairs from lower bins is bounded by

    K sum_(l>=A-1) exp(2l-c' a_n^2 l^2),

which vanishes for large A, uniformly as n->infinity. Pair-specific good bounds are measurable under the root conditioning; their global failure probability is o(1), so no conditioning on the good event is required. This improves the naive all-pairs noise bound (which would demand mu≫L^2). The upper common-count PPP therefore transfers, with both orientations duplicated and with endpoint disjointness across clusters.

Finally remove the extra p L^2->0 hypothesis within pL->0. Along any subsequence one may further extract either mu/L^3 bounded, where pL^2->0 and the preceding proof applies, or mu/L^3->infinity, where the prior Gaussian sparse theorem applies. In the latter case b_n=mu+sqrt(mu(1-p^2)) B(N)+o(sqrt(mu)/B(N)), a_n~sqrt(mu(1-p^2))/B(N), by the Gaussian relative tail. Its projected scale p m^(3/2) sigma differs from mu sqrt(mu(1-p^2)) by relative O(p), so the normalized center discrepancy is O(p L)=o(1). Hence the same exact saddle normalization and limit apply on every such subsequence, proving the theorem.

## 2. Logarithmic common-neighbor regime: Gaussian-marked lattice clusters

Suppose mu/L->c in (0,infinity) (thus p~sqrt(c L/n)). Let t>1 be the unique solution

    c(t log t-t+1)=2,

and theta=log t>0. Choose a real center b_n>mu solving

    N exp[-b_n log(b_n/mu)+b_n-mu]/sqrt(2pi b_n)=1.

Then b_n/mu->t. Along any subsequence with xi_n={b_n}->xi in [0,1] (the endpoints 0,1 describe the same lattice with reindexing), the upper process

    Y_ij=(X_ij-mu b_n)/mu

converges to the following two-orientation cluster process. For each integer l, independently take Poisson many unordered clusters of mean exp[-theta(l-xi)]. Each cluster has two independent marks G_1,G_2~N(0,1) and generates scores

    l-xi+sqrt(t) G_1,  l-xi+sqrt(t) G_2.                  (1)

The process retains the orientation i<j and i>j and the partition by unordered pair. Distinct qualifying unordered pairs have disjoint endpoints whp. In particular the maximum cdf is the convergent explicit series

    exp(- sum_(l in Z) exp[-theta(l-xi)]
          [1-Phi((x-l+xi)/sqrt(t))^2]).

This is not the duplicated-score process of Section 1: conditional edge noise is now of the same order as the common-count lattice step. No assertion of a phase-independent limit is made.

### Common-count lattice point process

Since b_n=O(L), the binomial mass at any integer k=b_n+O(1) is asymptotic to its Poisson(mu) mass (relative error O(L^2/n)=o(1)); Stirling gives N P(C=floor(b_n)+l)->exp[-theta(l-xi)] for each fixed l. The centering equation has a unique root above mu for large n (its log derivative is negative there); dividing its logarithm by L proves b_n/mu->t.

For distinct underlying pairs in any fixed overlap graph, per exterior vertex

    E exp(theta_n sum_e I_e)
       =1+k p^2(exp(theta_n)-1)+O_k(p^3),

where theta_n=log(b_n/mu)->theta and I_e=A_i A_j. The O(p^3) error accounts for any simultaneous successes of two distinct pair indicators, requiring at least three distinct root incidences. Thus log mgf over the exterior is k mu(exp(theta_n)-1)+o(1), since n p^3=o(1). If all k counts equal specified levels b_n+O(1), Chernoff at theta_n gives n^(-2k+o(1)); bounded endpoint offsets do not alter this exponent. Summing over overlapping patterns yields o(1). For disjoint pairs, condition on all internal endpoint edges. With probability 1-O_k(p) all such edges are absent, so exact exterior counts factor. For any other configuration the required counts shift by bounded integers; all joint masses are O_k(N^-k), since finite level mass ratios are bounded, so these configurations contribute o(N^-k). This proves the independent Poisson level counts via mixed factorial moments.

### Conditional extension noise and marked joint convergence

Fix k disjoint unordered pairs, finite specified common-count levels, and all their internal endpoint edges absent. The exterior root-incidence patterns of different pairs are independent conditional on their specified C counts. Given C=C_ij, each non-common vertex's j-adjacency has Bernoulli probability p/(1+p), independently across vertices conditional on the common set. Thus d_j=C+Bin(m'-C,p/(1+p)) (m'=n-2k), mean mp+O(L), and conditional fluctuations O(sqrt(mp L)) with probability tending to one uniformly on these levels. The same holds for d_i. Conditional on C and both degrees, the partition of exterior vertices into common, first-only, second-only and neither is uniform of the prescribed sizes. Different pairs' partitions are independent. For two distinct pairs e,f, their common and neighbor sets obey

    E |C_e ∩ N_f|=O(L p)=o(1)

on typical degree profiles, so with conditional probability 1-o(1) all such intersections are empty. Here N_f denotes either root's neighborhood. All edge supports of extensions associated with different unordered pairs are then disjoint: an edge in both supports would have an endpoint in C_e and one in C_f (or a common endpoint belonging to both), forcing one of the prohibited intersections.

For one pair, conditional on its root neighborhoods, the exact variance is

    Var(X_ij|roots)=p(1-p)[C d_j+C^2-2C].

Indeed there are C(d_j-C) weight-one edges and binom(C,2) weight-two edges. The only shared edges for the two orientations are internal edges of C, with covariance 4p(1-p)binom(C,2). After division by mu^2, the variances tend to t (since C/mu->t, p d_j/mu->1), and covariance tends to zero. The mean error |p C(d_j-1)-mu C|/mu is O(L sqrt(L/(mp)))=o(1) on the typical degrees. All centered summands in the normalized vector have norm O_k(1/mu)->0, and total covariance tends to t I. The multivariate Lindeberg theorem (or direct characteristic-function third remainder bounded by maximum summand size times total variance) gives independent N(0,t) noise marks, uniformly over these typical profiles. Different pairs' edge supports are disjoint as shown, so all 2k noise coordinates converge jointly to independent normals. Endpoint configurations with nonempty internal edges were already negligible even without imposing any noise restrictions.

Mixed factorial moments of counts in any finite set of common levels and continuity rectangles of the two marks now converge to those of the marked independent Poisson level counts. Overlaps are bounded by the unmarked level calculation; disjoint tuples use the conditional normal limits. This proves (1) on a finite range of levels.

### Truncation in both lattice directions

With high probability all degrees obey their usual O(sqrt(mp L)) fluctuation bound and all C<=K L for large fixed K by Chernoff. On these bounds, conditional extension mean error is uniformly o(mu), variance O(mu^2), and Bernstein gives noise tail exp(-c l^2) for normalized threshold l/2 with 0<=l<=O(mu). For low common levels C=floor(b_n)-l, l>=0, the ratio of consecutive downward binomial masses is

    P(C=k-1)/P(C=k)=[k/(m-k+1)] [(1-p^2)/p^2] <=K'

for all k<=floor(b_n), so N P(C=floor(b_n)-l)<=K exp(K''l). A qualifying extension score from sufficiently low level requires conditional noise >=mu l/2; the expected number from l>=A is at most a constant times sum_(l>=A) exp(K''l-c l^2), which tends to zero. This uses pair-specific measurable bounds under root conditioning as before. Above floor(b_n)+A the upward binomial mass ratio is at most exp(-theta/2) for large n; the degree-independent union bound over N pairs therefore costs O(exp(-theta A/2)). The limiting marked lattice process has the same summable upper and lower tails by Gaussian bounds. Consequently the entire upper process converges, and the maximum formula follows by Poisson thinning. Distinct unordered cluster endpoints are disjoint by the finite-level overlap estimate and truncation.

## 3. Remaining frontier

Together with the previous sparse theorem, the results give the upper process for every p->0 with mu/log n bounded away from zero, including the exact saddlepoint correction when mu/log n->infinity and the non-Gaussian lattice/noise transition when mu/log n tends to a finite positive constant. Rodionov–Zhukovskii's common-neighbor result uses Gaussian-scale conditions; the logarithmic extension law additionally requires the exterior-edge marks and is not merely its specialization. The unresolved next regime is mu=o(log n), where the common-count extremes exceed their mean by a large factor, the conditional noise and low-level abundance interact differently, and a compound large-deviation optimization may dominate. No claim that all sparse regimes have now been solved.
