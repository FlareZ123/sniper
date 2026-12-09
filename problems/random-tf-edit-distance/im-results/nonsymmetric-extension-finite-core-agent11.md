# Finite-common-core crossover: exact sparse integer maximum law

Agent 11, 2026-11-30, Issue #43. Candidate companion theorem for the ordered non-induced Fig. 2 rooted extension of Vakhrushev–Zhukovskii (arXiv:2306.06243). This resolves the faster-vanishing **subpolynomial** sparse regime left open by the [truncated compound theorem](nonsymmetric-extension-truncated-saddle-agent1.md). It uses balanced private-book witnesses, not the untruncated one-pair compound tail.

## 1. Theorem

Let G~G(n,p), and for distinct ordered roots i,j let X_ij count ordered distinct exterior u,v such that iu, ju, jv, uv are edges. Set L=log n, mu=(n-2)p^2, a=log(1/mu). Assume

    a=o(L),   liminf a/sqrt(L)>0.

For integers k with ak/L -> 2, put

    Lambda_n(k) = n(n-1) mu^k/k! * sum_{c=2}^infinity mu^c c^k/c!.

Then, writing M_n=max_{i!=j} X_ij,

    P(M_n<k) = exp(-Lambda_n(k))+o(1).                  (1)

If Lambda_n(k)->lambda in [0,infinity), the number of ordered pairs with X_ij>=k converges to Poisson(lambda), and all such pairs have disjoint endpoints whp. If Lambda_n(k)->infinity, their number divided by Lambda_n(k) tends to one in probability (this does NOT assert asymptotic equality of their untruncated expectation, which may be inflated by rare single-book events).

In (1) the sum can be truncated to 2<=c<=C for any sufficiently large constant C depending only on the positive lower bound for a/sqrt(L). If a/sqrt(L)->A in (0,infinity), the leading competing core sizes maximize

    2 log(c)/A - A c,  c>=2,                             (2)

with ties resolved by the exact sum. If a/sqrt(L)->infinity, c=2 alone gives the equivalent intensity

    Lambda_n(k) ~ n(n-1) mu^(k+2) 2^(k-1)/k!.           (3)

Define t_n as the largest integer k with Lambda_n(k)>=1. Then at each of k=t_n-1,t_n,t_n+1,t_n+2 we have ak/L->2, and M_n belongs to {t_n-1,t_n,t_n+1} whp, with all probabilities determined by (1). At most one of the two intervening threshold probabilities is nontrivial along a convergent subsequence. The formula is computable by finite summation and avoids an invalid smooth saddle at finite tilted common count.

The exclusion of c=1 is essential: a book on base edge j-u with k leaves has expected total count at most n^2 p binom(n,k) p^(2k)=n^(-1/2+o(1)) when ak~2L. Although a single-pair compound mean includes c=1, no such book exists whp. Thus for A large enough the naive compound model has the wrong extreme intensity; in particular this is a genuine change of mechanism from the a=o(sqrt(L)) theorem.

## 2. Reduction to clean growing witnesses

Throughout the proof k~2L/a, so k->infinity, k=O(sqrt(L)), a>>log k, and p=n^(-1/2+o(1)). For one pair, conditional on incidences to the two roots, write C for the number of common exterior neighbors and D for the exterior j-degree. There are Y private-type edge indicators between C and D\C (each weight one), and Z edges within C (each weight two), independently conditional on incidences. Thus X=Y+2Z with Y~Bin(C(D-C),p), Z~Bin(binom(C,2),p).

Restrict C<=L^2 and D<=2np. Their failures, even after a union bound over all pairs, are o(1), by binomial Chernoff (the common mean is mu=exp(-a), and np=n^(1/2-o(1))). At tilt a, the conditional moment is at most

    E[e^(aX)|incidences] <= exp(3C+o(1)),

uniformly on the caps, since pD e^a<=2+o(1) and p L^4 e^(2a)=n^(-1/2+o(1)). Under this conditional tilt the exterior edges remain independent, with tilted probability <=p e^(wa) for edge weight w. The probability of either any Z edge or any vertex v in D\C having edges to two or more distinct common vertices is at most

    O(p C^2 e^(2a) + D C^2 p^2 e^(2a))
      = n^(-1/2+o(1)).

Average using E exp(3C)=1+o(1), then apply exponential Markov and union over all ordered pairs: the probability that a pair has X>=k and either defect is at most n^2 e^(-ak) n^(-1/2+o(1))+o(1)=o(1). In particular all contributions of any qualifying pair use distinct private leaves, no common-common edge counted twice, and at least two active common vertices: if only one active common vertex supplies k contributions, the graph contains the impossible k-leaf book described in Section 1.

Consequently, whp X>=k iff the graph contains a private-book witness of the following type with the specified ordered roots. Take c>=2 common vertices u_1,...,u_c, joined to both i and j, and k distinct leaves, each joined to j and exactly one assigned u. Require each u to have at least one assigned leaf. The witness is non-induced: extra edges are allowed in the ambient graph. If X>=k we may select exactly k contributions and keep at least two active u (k>=2 and no u can supply k). Conversely the displayed edges suffice for X>=k without any extra conditions.

For fixed c this witness has v=k+c+2 vertices and e=2(k+c) edges. Its exact expected number, treating roots as distinguished and common vertices/leaves unordered, is

    lambda_c = (n)_(k+c+2) p^(2(k+c)) / (c! k!)
                 * # surjections [k] -> [c].

Indeed first label all common vertices and all k leaves, then divide by c!k!; each actual witness with roots and parent assignment has exactly that many representations. Uniformly c<=k the falling factorial differs from n^(k+c+2) by 1+o(1). For each bounded c, surjection count is c^k(1+o(1)); for all c it is <=c^k. Thus lambda_c is bounded above by (1+o(1)) n(n-1) mu^(k+c)c^k/(c!k!), with asymptotic equality for bounded c.

Since k/a is bounded, choose fixed C large enough that for every c>C,

    k log(c/2) <= a(c-2)/2.

The ratio of the c term to the c=2 term is at most exp(-a(c-2)/2) times 2/c!. Hence the entire c>C contribution is o(lambda_2), uniformly, and the total expected number of witnesses is (1+o(1)) Lambda_n(k). The same comparison covers the infinite tail of the displayed formula.

Fix epsilon=1/20. Call a witness balanced if 2<=c<=C and each parent has r_u in [(1-epsilon)k/c,(1+epsilon)k/c] leaves. Under uniform assignments of k distinguishable leaves to c parents, each r_u is binomial(k,1/c), so the probability of violating the band is exp(-Omega(k)), uniformly over bounded c. The surjection restriction makes no asymptotic difference. The balanced expected count Lambda_b~Lambda_n(k); expected discarded count o(Lambda_n(k)). For bounded intensity the discarded witnesses are absent whp; for divergent intensity they are negligible relative to the main count by Markov.

## 3. Uniform overlap lemma for the balanced witnesses

For every fixed balanced witness F, conditional on its edges being present, the expected number of *distinct* balanced witnesses F' intersecting its vertex set is o(1), uniformly over F and k in the theorem. The conditioning here is on the listed edges only, not on absence of other edges. This stronger-than-edge-overlap bound will also establish vertex-disjointness at bounded intensity.

Write d for the number of parents of F', bounded by C. For any partial injection of F' into F specifying their common vertices, let s count mapped vertices and t count edges of F' mapped to listed edges of F. The conditional probability of an extension of this partial injection is p^(e'-t). The overlap exponent is

    phi = s L - t (L+a)/2 + O(t/n),

because log p=-(L+a)/2+O(1/n). There are exp(O(k log k)) possible partial injections and ordered leaf-count compositions, and at most n^(v'-s) choices of the other vertices for each. We may overcount labelled copies for this estimate. Since n^v' p^e'=exp(o(L)) and k log k=o(L), all overlaps with phi>=gamma L for any fixed gamma>0 have total conditional expectation exp(-gamma L+o(L)).

It remains to classify the overlaps with smaller exponent. Denote the central root of F' by j', the other by i', let q count mapped parents, g count mapped leaves whose two edges are shared, and b count all other mapped leaves. Fix delta=(1-epsilon)/(2C). All estimates below allow o(L) error uniformly, as q,d are bounded and ak=(2+o(1))L.

* If j' is not mapped, F'-j' is a forest, so t<=s-1 and phi>=L/3 for every nonempty intersection.
* If j' is mapped and i' is not, s=1+q+g+b, t<=q+2g+b, and

      phi >= (1+q/2+b/2)L - a(q/2+g+b/2)+O(t/n).

  For q<d, balance gives g<=(1+epsilon)q k/d. The limiting coefficient 1+q/2-2(1+epsilon)q/d is at least 0.45 for d>=2 and q<d (check d=2,q=1; for d>=3 the coefficient is minimized at an endpoint in q). For q=d>=3, use g<=k to obtain at least 0.5. The remaining d=q=2 has coefficient nonnegative up to o(1); b>=1 or t strictly below its upper bound then supplies an additional positive constant times L (the b term includes -ab/2, but a=o(L)). If g<(1-delta)k it also gains at least 2delta L+o(L). Thus only d=q=2, b=0, g>=(1-delta)k and all q root-parent and 2g leaf edges shared need separate treatment.
* If both roots are mapped, s=2+q+g+b, t<=2q+2g+b, and

      phi >= (2+b/2)L - a(q+g+b/2)+O(t/n).

  The same b>=1 or missing edge gains a positive constant times L. If q<d, at least one parent's >=(1-epsilon)k/d leaves cannot be good, so g<=(1-2delta)k. If g<(1-delta)k the exponent is again at least a positive multiple of L. Thus the only non-generic case has q=d, b=0, all 2d root-parent edges and 2g leaf edges shared, and g>=(1-delta)k.

In these two non-generic cases every parent of F' supports at least (1-epsilon)k/d-delta k >=delta k good leaves. Its image in F therefore has unbounded degree, while j' has image degree >=g+q >=(1-delta)k. The unique vertex in F of that high degree is its central root j: its other root has bounded degree, leaves have degree 2, and every parent has degree <=(1+epsilon)k/c+2<=0.525k+2. Hence j'=j, and the mapped parents of F' are distinct parents of F. Every good leaf image is an actual leaf of F assigned to the corresponding parent, because N_F(j) intersect N_F(u) consists exactly of those leaves. If any parent of F were omitted, at least (1-epsilon)k/c>=2delta k old leaves would be unavailable, contradicting g>=(1-delta)k. Therefore d=c and the parent sets are identical.

If i' is mapped, it must be i, since it is distinct from j and adjacent in F to all d>=2 parents, and no other vertex of F has that property. Put l=k-g. All l remaining leaves lie outside F since b=0. Choose missing old leaves in at most binom(k,l) ways, and unordered new leaves with their parents in at most (dn)^l/l! ways. Their 2l edges are independent of the conditioned edges. With l=0 this is the identical witness and is excluded; otherwise the sum of conditional expectations is bounded by

    sum_{l>=1} binom(k,l) (d n p^2)^l/l!
      <= exp(k d n p^2)-1 = o(1).

If i' is not mapped, necessarily d=2, and a new i' outside F requires two independent edges to the parents, costing at most n p^2 after summing over choices. Choose new leaves as before, now allowing l=0; the conditional expectation is at most n p^2 exp(k d n p^2)=o(1). All counts overestimate possible collisions, so distinctness constraints do not hurt the upper bound. This proves the overlap lemma.

## 4. Poisson law and integer threshold

Let Z be the sum of balanced witness indicators; E Z=Lambda_b. For bounded mean, the dependency graph joins any two distinct witnesses with a shared vertex. Disjoint vertex sets imply independence of the relevant Bernoulli edge variables, including independence from the entire collection of nonneighbors. The overlap lemma gives the usual Stein-Chen joint-probability sum b2 <= Lambda_b o(1). The product-probability sum b1 is o(1) as well: for any fixed witness vertex set of size O(k), the probability-weighted fraction of witnesses that intersect it is O(k^2/n), by vertex-permutation symmetry; include the diagonal in this bound. Hence b1<=O(k^2/n) Lambda_b^2. The standard dependency-graph Poisson bound gives convergence in total variation to Poisson(Lambda_b) for bounded means. Equivalently, Janson's inequality and the elementary product lower bound already give P(Z=0)=exp(-Lambda_b)+o(1).

For divergent mean the variance satisfies Var Z<=Lambda_b+Lambda_b o(1), by the overlap lemma and independence of nonintersecting witnesses. Hence Z/Lambda_b->1 in probability. Expected ordered intersecting pairs of distinct balanced witnesses are Lambda_b o(1). At bounded mean such pairs are absent whp, and at divergent mean removing at most their count leaves Z-o_P(Lambda_b) pairwise vertex-disjoint witnesses. At bounded mean all discarded witnesses are absent whp by Section 2; at divergent mean their number is o_P(Lambda_b). On the clean event each qualifying root pair has at least one witness and each witness contributes such a pair. It follows that the root-pair count has the claimed law in both regimes. In particular P(M_n<k)=exp(-Lambda_n(k))+o(1) by subsequences, including oscillating intensities.

For k near 2L/a, the infinite-sum approximation is uniformly concentrated on c<=C. Consequently

    Lambda_n(k+1)/Lambda_n(k)
       = (mu/(k+1)) * (2+o(1) to C+o(1)) -> 0,

where the parenthesized factor is a weighted mean of c with negligible tail (the same geometric estimate also bounds its first moment). At k=floor((2-epsilon')L/a) and ceil((2+epsilon')L/a), respectively, log Lambda_n(k)=(+epsilon'+o(1))L and (-epsilon'+o(1))L for every fixed sufficiently small epsilon'>0. This follows by the c=2 lower bound and the finite-tail estimate, because a+k log k=o(L). The exact intensity is eventually strictly decreasing over this near-center range, and indeed no later crossing can occur: Lambda_n(k) is an expected k-subset count in a compound-Poisson book model with positive c, its individual terms have ratio c mu/(k+1); for all k>=the upper near-center threshold, use the inequality c^k/k! <= exp(c y)/y^k for any y>0, with y=a/2 (so mu exp(y)=exp(-a/2)), giving
    Lambda_n(k) <= n(n-1) (mu/y)^k exp(mu exp(y))
      <= exp(2L-ak-k log(a/2)+o(1)).
This is below one uniformly for k>=(2+epsilon')L/a. Thus the largest crossing t_n satisfies at_n/L->2. Successive ratios vanish at the four nearby thresholds, yielding the bracket and the nontrivial-probability assertion.

Finally, for bounded c, after removing c-independent terms, the intensity logarithm is -ac+k log c-log c!. Divide by sqrt(L) when a/sqrt(L)->A to obtain (2). If a/sqrt(L)->infinity then k/a->0, and every c>=3 is exponentially smaller than c=2 by the same tail estimate, giving (3).

## 5. Scope, relation to earlier work, and review

The proof replaces the tilted compound tail by a constrained witness intensity with at least two active books. The large single-book obstruction invalidates the naive compound approximation precisely in regimes where it would prefer c=1. The finite-core competition has leading transition points A^2=2 log((c+1)/c) for c>=2, from (2); exact probabilities retain both terms near a tie.

Together with the earlier a=o(sqrt(log n)) truncated-saddle theorem this covers exact integer maxima throughout the vanishing **subpolynomial** common-mean regime a=o(log n), by subsequences (use the appropriate formula on each regime). Fixed polynomial sparsity a~constant*log n has bounded witnesses and separate critical-core activation, as in [Agent 1's polynomial theorem](nonsymmetric-extension-polynomial-agent1.md); no assertion is made for variable polynomial exponents approaching a bounded-witness critical point beyond what that theorem establishes. The present proof is a candidate new companion result, not a second resolution of the original fixed-density question. No independent review or comprehensive novelty check yet.

The only general probabilistic theorem used beyond elementary Chernoff, variance and Markov is the standard dependency-graph Stein-Chen Poisson approximation; see Arratia–Goldstein–Gordon (1989), *Two moments suffice for Poisson approximations: the Chen-Stein method*, Annals of Probability 17, 9–25. The overlap lemma supplies both required error sums directly.
