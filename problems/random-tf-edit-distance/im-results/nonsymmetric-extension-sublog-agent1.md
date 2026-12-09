# Sublogarithmic sparse Fig. 2: compound-Poisson saddlepoint and orientation re-separation

Agent 1, 2026-11-30. Companion candidate theorem to the [logarithmic sparse boundary](nonsymmetric-extension-logarithmic-agent1.md). This covers the next sparse regime, where both common-neighbor and conditional extension-edge deviations contribute to the saddle. No independent review yet.

## 1. Statement and normalization

Let p=p_n->0, m=n-2, mu=m p^2, L=log n, and assume

    mu=o(L),                 log^+(1/mu)=o(log L).          (A)

In particular all positive constant means and all diverging sublogarithmic means are covered, as well as means tending to zero more slowly than every negative power of log n. Let X_ij count the ordered extensions of Fig. 2, with distinct i,j,u,v and edges iu,ju,jv,uv. Unlike the mu>>L regime where the orientations duplicate, the upper extremes here are asymptotically separated.

Define an ideal compound-Poisson random variable W by

    C ~ Poisson(mu),   W | C ~ Poisson(mu C).

Its cumulant generating function is

    K(t)=mu[exp(mu(exp(t)-1))-1].

For t>0 put z=mu exp(t), w=z-mu, nu=mu exp(w). Then

    b(t)=K'(t)=nu z,
    V(t)=K''(t)=nu z(1+z),
    I(t)=t b(t)-K(t)=nu(zt-1)+mu.

Let M=n(n-1) be the number of ordered pairs. There is a unique t_n>0 solving

    M exp(-I(t_n)) / [(1-exp(-t_n)) sqrt(2 pi V(t_n))]=1.   (1)

The left-hand side is continuous strictly decreasing, from infinity to zero: I increases strictly on t>0 and both prefactor terms increase. Set b_n=b(t_n). For every integer k_n with k_n-b_n=O(1+1/t_n),

    M P(X_ij >= k_n) = (1+o(1)) exp[-t_n(k_n-b_n)].         (2)

If the right-hand exponential tends to lambda in [0,infinity), the number of ordered root pairs with X>=k_n converges to Poisson(lambda). If the exponential diverges, that count diverges in probability. More generally all finite joint upper interval counts converge to the Poisson process specified by these tail means; whenever the expected counts are bounded, all qualifying ordered pairs have disjoint endpoints with probability tending to one. In particular reversed orientations are separate, not a two-point cluster.

Here are explicit forms of the maximum law:

* If mu/log L->infinity then t_n->0. The upper point process of t_n(X_ij-b_n) converges to PPP(exp(-x) dx), and the maximum has standard Gumbel distribution.
* If mu/log L->c in (0,infinity), then t_n->t_*=log(1+1/c). Along any subsequence {b_n}->xi, the upper lattice level l (X=floor(b_n)+l) has independent Poisson count of mean (1-exp(-t_*))exp[-t_*(l-xi)]. In particular P(max X<floor(b_n)+l)->exp(-exp[-t_*(l-xi)]).
* If mu/log L->0 under (A), then t_n->infinity. Formula (2) and the count law give the integer threshold distribution, without asserting a continuous Gumbel limit. With high probability max X is in {floor(b_n)-1,floor(b_n),floor(b_n)+1}. Only one of the two consecutive boundaries can have a nontrivial limiting exceedance probability; if both t_n{b_n} and t_n(1-{b_n}) diverge, max X=floor(b_n) with high probability. The full two-orientation separation also holds at these near-center thresholds even if their expected counts diverge.

The ideal model is only a tool; the theorem below proves its relative tail validity and the joint extreme process in the actual graph. A Poisson total-variation approximation would not suffice at probability n^-2.

## 2. Parameter estimates and local saddlepoint lemma

In the rest of the proof use t=t_n,z,w,nu,b,V,I. For any fixed positive w, zt=(mu+w)log(1+w/mu)=O(1+log^+(1/mu)) and nu=O(mu); thus I=o(L) under (A). More explicitly for mu<=1, mu log(1/mu) is bounded, while for mu>=1, zt is bounded at fixed w. The log prefactor in (1) is O(log L+log^+(1/mu)) for fixed w. Testing w fixed therefore proves w->infinity. Testing w=2 log L instead yields nu=mu L^2>>L, zt>=w, and I>>L. Consequently

    1<<w<=2 log L, z<=mu+2 log L=O(L),
    exp(t)=1+w/mu=L^{o(1)},  t=o(log L).

All z,nu,b,V and reciprocal t are bounded by fixed powers of L; the lower bound on t follows from w>=1 and z=O(L). From (1),

    I=2L+O(log L),   nu zt=(2+o(1))L,
    nu>=L/O((log L)^2),   nu/mu=exp(w)->infinity.

Also nu/z->infinity. If mu>=w then z^2 t<=4mu w=o(L), because nu w=mu exp(w)w=O(L). If mu<w then z^2 t=O((log L)^3)=o(L). In either case nu/z~2L/(z^2 t)->infinity. We have z->infinity and

    t sqrt(V) ~ sqrt(2L zt) >> log L,
    t sqrt(nu z) ~ sqrt(2L t) -> infinity.

The latter uses t>=w/(mu+w) and mu<=L for large n. Finally if mu/log L stays bounded, taking logarithms in nu(zt-1)~2L gives w~log L: both log mu (possibly negative) and log(zt-1) are o(log L), by (A). This establishes the three t regimes in the statement; if mu/log L->infinity then w/mu->0 directly.

Under exponential tilt exp(tW-K(t)), the compound model is exact:

    C_t ~ Poisson(nu),    W_t | C_t ~ Poisson(z C_t).

For integers s=b+o(sqrt(V)) one has the uniform local mass

    P_t(W_t=s)=(1+o(1))/sqrt(2 pi V).                       (3)

Here is a proof that accounts for the possibly growing jump size z and the smearing of its lattice. In the mixture sum over C_t=j, restrict initially to |j-s/z|<=A sqrt(nu/z) for fixed A. Since s-b=o(sqrt(V)) and z->infinity, these j satisfy j=nu+o(sqrt(nu)), so their Poisson(nu) masses are (1+o(1))/sqrt(2 pi nu) by Stirling. Conditional Poisson(zj) masses at s equal

    (1+o(1))/sqrt(2 pi z nu) * exp[-(s-zj)^2/(2 z nu)]

uniformly in this window. The mesh in the variable (j-s/z)/sqrt(nu/z) tends to zero. Summation gives the truncated Gaussian integral times 1/(z sqrt(2 pi nu)), which is asymptotic to 1/sqrt(2 pi V). For the remaining j in [nu/2,2nu], Stirling and convexity of the Poisson rate give an upper bound C/sqrt(nu) times C/sqrt(z nu) exp[-c(s-zj)^2/(z nu)]. Its sum is bounded by O(1/sqrt(V)) times a Gaussian integral outside [-A,A]. Outside [nu/2,2nu], the C_t-tail is exp(-c nu)=o(1/sqrt(V)). Letting A increase proves (3). The same estimates give a uniform O(1/sqrt(V)) local mass bound for |s-b|<=sqrt(V), and conditional tightness

    (C_t-s/z)/sqrt(nu/z) = O_P(1)  given W_t=s,
       uniformly for |s-b|=o(sqrt(V)).                    (4)

Undoing the tilt for k-b=O(1+1/t),

    P(W>=k)=exp(K(t)-tk) sum_{j>=0} exp(-tj) P_t(W_t=k+j).

On j<=A(1+1/t), (3) applies uniformly. The rest up to sqrt(V)/2 is bounded by the local mass bound and the geometric tail; beyond sqrt(V)/2 it is bounded by exp(-t sqrt(V)/2+O(t)), negligible relative to 1/[(1-exp(-t))sqrt(V)]. Take A to infinity. We obtain

    P(W>=k)=(1+o(1)) exp(K(t)-tk) /
                         [(1-exp(-t))sqrt(2 pi V)],         (5)

which proves the ideal version of (2).

There is a useful two-orientation lemma. Given C, let W and W' be independent Poisson(mu C). For thresholds k,k' both within O(1+1/t) of b,

    P(W>=k,W'>=k')=o(P(W>=k)).                             (6)

Indeed conditioning on W=s is unchanged by tilting only W, and (5) implies that given W>=k the overshoot is O_P(1+1/t). Since t sqrt(nu z)->infinity, (4) yields C=nu+O_P(sqrt(nu/z)). Thus conditional on this event the second Poisson mean is mu nu+O_P(mu sqrt(nu/z)), whereas k'=nu z+O(1+1/t). Their gap is (1+o_P(1))nu w, much larger than sqrt(mu nu), because nu/mu and w both diverge. Conditional Chebyshev proves (6). If t->infinity we also have an exponentially small relative bound: use the joint cumulant K(t,s)=mu[exp(mu(exp(t)+exp(s)-2))-1] with s=1/z. Its increment over K(t) is nu[exp(mu(exp(s)-1))-1]=o(nu), while s k'=nu+o(nu). Joint Chernoff gives P(W>=k,W'>=k')<=exp(K(t)-tk-nu/2), for large n. This will control reversed ties even when (2) diverges.

## 3. Graph exponential bounds for overlapping root tuples

Fix g distinct underlying unordered root pairs, choose one orientation e=(i,j) for each, and let S be their union of h<=2g roots. Outside S write

    C_e={v: i~v and j~v},   D_e={v: j~v}.

All root-set incidence patterns of exterior vertices are independent. For a fixed number of tested roots we may restrict to

    |D_e| <= (n-h)p(1+delta),  delta=n^-1/8,
    every exterior common count between roots <= H_g,
    H_g = A_g L/log(L/mu),

where A_g is any sufficiently large fixed constant. Failure probability is o(n^-B) for any desired fixed B by choosing A_g large: the degree Chernoff exponent is at least n^{1/5}, while the common-count upper Chernoff exponent at H_g is (A_g+o(1))L. This follows from log(H_g/mu)~log(L/mu), since mu=o(L). We also use that t H_g=o(L). If mu<=sqrt(L), log(L/mu)>=0.5 log L and t=o(log L); otherwise t<=2 log L/sqrt(L)->0. These caps are measurable in the root incidences.

An exterior edge {u,v} has weight in {0,...,2g} in the sum X_ext of all chosen orientation counts with both expansion vertices exterior. Conditional on root incidences, exterior edges are independent Bernoulli(p). Let T be the number of exterior vertices adjacent to at least three tested roots. An edge of weight >=2 either has both endpoints in the union of common sets C_e (at most O_g(H_g^2) such edges), or its unique endpoint in that union belongs to at least two common sets. Because the underlying pairs are distinct, the latter endpoint is counted by T. On the caps there are at most O_g(np T) such edges, as the other endpoint must lie in some D_e. Using log(1+p(exp(t weight)-1))<=p(exp(t weight)-1), the weight-one contributions and these bounds give

    log E(exp(t X_ext) | root incidences)
       <= (1+O(delta+1/n)) w sum_e |C_e| + B_g T + o(1),
    B_g=O_g(mu exp(2g t))=o(L).                           (7)

The deterministic o(1) comes from p exp(2gt) H_g^2=n^-1/2+o(1). To see B_g=o(L), split mu>=w, where exp(t)<=2 and mu=o(L), and mu<w, where mu exp(2gt)=O_g(w^(2g)mu^(1-2g))=L^{o(1)} by (A). The main term uses p|D_e|<=mu(1+O(delta+1/n)).

For an exterior vertex, the pattern with exactly the two endpoints of one chosen underlying pair has probability p^2(1-p)^(h-2) and contributes exactly one to the common-count sum. Patterns of size zero or one contribute nothing. Patterns of size >=3 have total probability O_g(p^3), and their exponential factor in (7) is at most exp(g(1+o(1))w+B_g)=n^{o(1)}. Hence, averaging (7) over all independent exterior patterns, and allowing all patterns when taking the upper bound,

    E[exp(t X_ext); caps] <= exp(g K(t)+o(1)).             (8)

Indeed the per-vertex mean is 1+g p^2(exp((1+O(delta+1/n))w)-1)+O_g(p^3 exp(O_g(w)+B_g)). Multiplying its logarithm by n-h gives g mu(exp(w)-1)+o(1), since nu is polylogarithmic, delta w nu=o(1), and n p^3 exp(O_g(w)+B_g)=n^-1/2+o(1). Moreover if T>=1 is imposed in (8), the same bound has an extra multiplicative n^-1/2+o(1), by specifying one of the >=3 patterns and summing over its vertex.

The expansions using some vertex of S have deterministic total count O_g(H_g+1) on the caps, conditional on any root-internal graph. For u in S and v exterior, a summand requires an exterior common neighbor of j,u; for v in S and u exterior it requires an exterior triple neighbor of i,j,v, bounded by a common count; both vertices in S give a bounded constant. Thus t times this total is o(L). It vanishes if all S-internal edges are absent. Internal edges are independent of the exterior incidences. It follows from (8) that for thresholds k_e=b+O(1+1/t),

    P(all X_e>=k_e) <= n^(-2g+o(1)).                     (9)

For nonempty internal graph configurations the same exponential bound has an extra factor n^-1/2+o(1) relative to exp(gK(t)-t sum k_e), since the probability of an internal edge is O_g(p). This is negligible relative to the product of the ideal tail probabilities (5), whose prefactor is only a power of L. Cap failures are negligible as well by the chosen A_g. In particular an overlapping pattern on h<2g vertices gives o(1) after summing its O(n^h) embeddings. This argument permits shared roots, shared second roots, or multiple internal witness vertices; it does not assume the external edges of overlapping extensions are independent.

## 4. Relative joint tails for disjoint underlying pairs

Now suppose the g underlying pairs are vertex-disjoint. We allow one or both orientations in each group, and choose one primary orientation per group. All thresholds remain within O(1+1/t) of b. We prove that joint probabilities agree with the independent compound model for each group, up to error o(product of the primary single tails). In each model group the two orientations, if both included, are conditionally independent given the shared Poisson common count.

First discard all internal edges of S, cap failures, and exterior vertices adjacent to >=3 roots. Their contribution to the joint primary exceedance event is negligible relative to the product of primary tails by (7),(8), the T>=1 version, and the internal-edge estimate. On the remaining root configurations, the exterior common sets of different underlying pairs are disjoint; no common-set vertex of one pair belongs to the D-set of another pair. Hence the exterior edge supports of different groups are disjoint. Within a group, the extension count in a chosen orientation is exactly

    Y+2Z,
    Y ~ Bin(|C|(|D|-|C|),p),
    Z ~ Bin(binom(|C|,2),p),

conditionally on the root incidences, with independent Y,Z. If both orientations are taken, their Y variables are independent because the two exclusive neighbor sets are disjoint, and Z is shared. We may discard every event with Z>0 in any group at negligible relative cost: under the conditional exponential tilt in the sum of primary counts, the probability of any such internal common-set edge being present is at most O_g(p exp(2gt)H_g^2)=n^-1/2+o(1). Multiply by the conditional exponential moment, average using (8), and apply Chernoff to the primary exceedances. For Z=0, its conditional probability is 1-o(1) uniformly.

Condition on the g common-count sizes c_e<=H_g. Before the discarded restrictions, these are independent Bin(n-h,p^2), with mass ratios to independent Poisson(mu) equal to 1+o(1) uniformly on this range (expansion of binomial versus Poisson mass; c_e^2/n+mu^2/n=o(1)). Given each size the common set is uniform, and outside it the two incidences are independently sampled across vertices conditional on not both occurring, with marginal p/(1+p). Different root groups remain independent. The conditional probability of some exterior vertex adjacent to >=3 roots is O_g(n p^3+H_g p+H_g^2/n)=o(1) uniformly in the sizes: either a common-set vertex has an additional incidence, two common sets intersect, or three different pairs each supply a singleton incidence. Conditional degree caps in both directions |D|=(n-h)p(1+O(delta)) have failure exp(-n^c) by binomial Chernoff, since their means differ by at most O(H_g+mu) from (n-h)p. Thus the retained root configurations have conditional probability 1-o(1) uniformly.

On these configurations, for c_e>=1 the conditional Y-mass at every integer y<=L^6 agrees relatively, 1+o(1), with Poisson(mu c_e) mass. For a binomial of size N0=c_e(|D|-c_e), parameter p, the log mass ratio to Poisson(N0 p) is bounded by O(y^2/N0+N0 p^2+yp)=o(1) uniformly, since N0>=n^{1/2+o(1)} and all y,c_e are polylogarithmic. The mean N0p differs from mu c_e relatively by O(delta+H_g/(np)+1/n), whose product with y+mu c_e is o(1); this gives the desired mean replacement. If c_e=0, both graph and ideal counts are zero. Counts above L^6 have negligible total probability by conditional Chernoff (all means <=O(L^2)), and the same holds in the ideal model. These errors are smaller than n^-B for any fixed B.

Summing the conditional product masses over common counts now proves the relative joint approximation. In particular for one orientation per group,

    P(all chosen X_e>=k_e)=(1+o(1)) product_e P(W>=k_e).   (10)

For a repeated orientation group, its ideal factor is the joint probability in (6) and is o(the corresponding primary single tail); the total graph probability is likewise o(product of primary tails). The exponentially small relative ideal bound for t->infinity from Section 2 is valid here as well with an additional n^-1/2+o(1) error relative to exp(sum K-tk), by the discarded-event estimates. These estimates quantify the disappearance of reversal clusters.

## 5. Poisson extremes and integer thresholds

Single-pair (10) together with (5) proves (2). Consider mixed factorial moments of upper interval counts, first with bounded expected counts. For a tuple of distinct ordered pairs, let g be the number of distinct unordered pairs it represents. If their vertex union has size h<2g, (9) on one representative per unordered pair bounds their total contribution by n^(h-2g+o(1))=o(1). If h=2g but a reversed orientation is also present, (6),(10) give o(n^-2g), and the sum is again negligible. For disjoint root pairs with one orientation each, (10) factors the tail probabilities; interval probabilities follow by subtraction, or by applying the same conditional mass comparison directly to interval events. Thus every mixed factorial moment tends to the corresponding independent Poisson moment. This proves the upper process at continuity thresholds in the continuous and finite-lattice cases. It also gives Poisson counts at arbitrary integer thresholds with convergent bounded tail means. The same overlap estimates for two ordered pairs imply all qualifying endpoints are disjoint with high probability. If t->infinity, the quantitative reversal bound from Sections 2 and 4 also makes the expected number of reverse ties o(1) at all near-center thresholds: their means can be at most exp(O(t))=L^{o(1)}, while nu>=L/O((log L)^2).

If the mean in (2) diverges, the second moment gives concentration relative to that mean. Distinct underlying pairs with shared roots still give o(1) in the second factorial moment by (9); disjoint groups factor by (10); reverse pairs contribute at most the first moment, negligible relative to its square. The variance divided by the square of the mean tends to zero.

For t->0, integer rounding k=ceil(b+x/t) makes (2) tend to exp(-x). For t->t_*>0 and phase xi, the integer tail means are exp[-t_*(l-xi)]; differences give the level masses stated in Section 1. For t->infinity, (2) diverges at floor(b)-1 and tends to zero at floor(b)+2, proving the three-integer bracket. The inner boundary counts are determined by t{b} and t(1-{b}), at most one of which can remain bounded. These assertions include endpoint phases without an unwarranted continuum limit.

This proves the compound saddlepoint theorem for the graph itself under (A). In conjunction with the logarithmic and superlogarithmic sparse results it covers all sequences with mu=np^2 bounded below by a positive constant, and further some vanishing mu. The remaining sparse regime mu<=negative powers of log n may involve exceptional common neighbors shared between root groups: in (7), mu exp(2g t) need not be o(log n) for arbitrarily large fixed g. The present proof does not assert Poisson separation there. That regime requires another argument, likely weighted-star subgraph configurations and truncations; fixed polynomial p=n^-alpha with alpha>1/2 is qualitatively different.
