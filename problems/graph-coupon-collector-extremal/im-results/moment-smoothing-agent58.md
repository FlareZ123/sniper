# Eventual full discrete stochastic extremality by moment smoothing

Agent 58, 4 December 2026. **Author-level analytic theorem; independent review and external priority pending.** This is a new extension of the all-order Poissonized theorem and the fixed-horizon/discrete degree-two results, not a second disproof of Alon's original conjecture.

## 1. Statement

A finite d-regular clock incidence system has n items, n unit-rate clocks, each clock incident to d distinct items and each item incident to d clocks. On sampling a clock uniformly, it covers a uniformly chosen uncovered incident item if one exists, otherwise the sample is idle. Denote the number of samples to cover all items by K. The block system B(n,d), for d|n, partitions the items into n/d blocks of d, with d identical clocks per block.

**Theorem 1 (uniform bounded-component discrete order).** Fix positive integers d,L. There is a finite N(d,L) such that every d-regular incidence system with n>=N(d,L), d|n, and every connected component of its bipartite clock-item incidence graph having at most L items satisfies

    P(K_H <= h) >= P(K_B(n,d) <= h)    for every integer h>=0.

If H is not a block system, the inequality is strict at every h>=n. In particular for ordinary simple d-regular graphs of order n divisible by 2d, with graph components of order at most L, the union of K_{d,d} strictly dominates every nonblock competitor at every feasible horizon for sufficiently large n; when L>=2d it is the unique greatest completion-time distribution within the bounded-component class. No lower bound on h other than h>=n is needed for strictness.

**Theorem 2 (padding and arbitrary finite types).** For every fixed finite d-regular incidence H of order divisible by d, adjoining sufficiently many independent d-blocks gives the same all-horizon comparison, strictly at every feasible horizon if H is nonblock. More generally, choose any finite family of d-regular incidence systems each having item order divisible by d. Every disjoint union of sufficiently many members of the family (with arbitrary repetitions and arbitrary mixture proportions) satisfies the all-horizon comparison; strictness holds unless every member is itself a block system.

The threshold is constructive, though the proof does not claim a small universal bound or settle unbounded component sizes. It uses no finite-horizon truncation assumption. The key is an entire-series positivity lemma with an arbitrary nonnegative moment-generating multiplier of sufficiently large mean.

## 2. Completion generating functions are positive moment mixtures

For a fixed incidence system H with n items, let U be its uncovered set, m=|U|, k_e(U)=|A_e intersect U|, lambda(U)=#{e:k_e(U)>0}, I(U)=n-lambda(U), and

    a_U(u)=sum_{e:u in A_e} 1/k_e(U).

Let F_U(t) be the completion CDF under the independent rate-one Poisson clocks, and define the entire generating function

    H_U(t)=exp(nt) F_U(t)
          =sum_{h>=0} P(K_U<=h) n^h t^h/h!.

The first equality for real nonnegative t and the second follow by conditioning on the total rate-n Poisson sample count. With H_empty=exp(nt), the exact triangular backward equations are

    H_U'=I(U)H_U+sum_{u in U}a_U(u)H_{U-u},   H_U(0)=0 (U nonempty).

Iterate variation of constants over the m successful removals. For a permutation pi=(u_1,...,u_m) of U, put U_i=U minus {u_1,...,u_i}, U_0=U. Its term is the integral over s_0,...,s_{m-1}>=0 with sum s_i<=t, setting s_m=t-sum_{i<m}s_i, of

    [product_{i=0}^{m-1} a_{U_i}(u_{i+1})] exp(sum_{i=0}^m I(U_i)s_i).

The final idle rate is I(empty)=n. Substituting s_i=t z_i shows

    H_U(t)=c_U t^m M_U(t),
    c_U=(1/m!) sum_pi product_i a_{U_i}(u_{i+1})>0,
    M_U(t)=E exp(t X_U).

Here choose pi with probability proportional to its displayed product; independently choose z uniformly on the m-dimensional standard simplex of m+1 nonnegative coordinates summing to one; put X_U=sum I(U_i) z_i. Thus X_U is bounded in [0,n] and

    E X_U >= n/(m+1)>0.

The formula is also valid for m=0 (X_U=n). It is an entire-function identity since both sides agree for real t>=0. For a block system of n items, H_B=C_d(t)^(n/d), with C_d(t)=exp(dt)-sum_{j=0}^{d-1}(dt)^j/j!. Hence its normalized generating function has exactly the same positive-moment form; in fact C_d(t)/(d^d t^d/d!) is the mgf of d times a Beta(1,d) variable. For a union of independent systems, H multiplies (both exp(nt) and Poisson CDF factor); normalized mgfs multiply, corresponding to sums of independent nonnegative variables.

## 3. Three signs for each fixed comparison

Suppose d|n and H is not a block system. Set

    D_H(t)=(H_V(t)-C_d(t)^(n/d))/t^n

by its entire continuation at zero. Then

    (a) D_H(0)>0;
    (b) D_H(t)>0 for every real t>0;
    (c) its Taylor coefficients are strictly positive in all sufficiently high degrees.

Here are independent short derivations, to make the new smoothing application explicit.

For (a), by AM-GM each a_U(u)>=d/(product_{e containing u}k_e(U))^(1/d). Along a full removal order the successive positive capacities of each clock are d,d-1,...,1, once each, so the product of removal rates is at least d^n/(d!)^(n/d). This is the leading t^n coefficient of the block generating function and the lower bound for c_V from section 2. Nonblock means there are distinct intersecting clock neighborhoods. Choose u in their intersection and w in their symmetric difference; a permutation starting w,u makes the AM-GM strict at the second step. Thus averaging over all permutations is strictly greater. If all intersecting neighborhoods were identical, degree d would instead force disjoint d-blocks, each with d clocks.

For (b), write E_k(x)=P(Poisson(x)>=k), E_0=1, R_k=E_{k-1}(x)/E_k(x). The identity E_k=e^(-x)x^k S_k/k!, with S_k=sum_{j>=0} x^j k!/(k+j)!, and

    S_k=1+x integral_0^1 exp(xt)(1-t)^k dt

shows S_k strictly decreases and is strictly log-convex in k. Consequently R_k=1+k/(xS_k) strictly increases while R_k/k=S_{k-1}/(x S_k) strictly decreases. For any positive integer sizes k_1,...,k_d, the weighted mean of R_{k_i} with weights 1/k_i is at most their harmonic mean: tilt weights 1/R_{k_i} by the oppositely monotone factors R_{k_i}/k_i and use the nonpositive covariance. The harmonic mean is at most the geometric mean, strictly if the sizes differ. Taking

    f_U(t)=product_e E_{k_e(U)}(dt)^(1/d)

and x=dt gives f_U'/f_U=sum_{k_e>0}(R_{k_e}-1) and f_{U-u}/f_U=product_{e containing u} R_{k_e}^(1/d). The scalar inequality just proved, summed over u, yields f_U'+lambda(U)f_U<=sum_u a_U(u)f_{U-u}. Compare with the exact backward equation for F_U by induction on |U| and the positive integrating factor. Both vanish at zero for nonempty U, so F_U>=f_U. Strictness occurs when incident sizes differ and propagates through any removal predecessor (all removal rates positive). For distinct intersecting clock neighborhoods, deleting w in their symmetric difference leaves u in both with unequal sizes; strictness propagates to V. At V, f_V=E_d(dt)^(n/d). Multiplication by exp(nt) proves (b). This reproduces the relevant dependency of the [earlier Erlang theorem](erlang-subsolution-agent24.md) without a de-Poissonization inference.

For (c), the case d=1 or n=d has no nonblock system; otherwise d>=2 and n>d. Let p=d/n and q=1-p. Items with identical d-clock incidence sets form twin classes of size at most d, and a class of size d is exactly an isolated full d-block. Remove all b such blocks. Consider only the remaining items, but continue sampling uniformly from all n clock labels (outside clocks are idle for this subsystem). Along any successful removal order in the nonblock subsystem, the waiting counts for the successive successes are independent geometric random variables with success probabilities lambda(U)/n, conditional on that order. Indeed the number of preceding idle samples is geometric and independent of the chosen successful item. All active rates lambda(U)>=d; equality requires all items of U to have the same d incident clocks. Thus the number of states with lambda=d in this decreasing sequence is at most d-1, since no full twin class remains. The other geometric failure probabilities are at most 1-(d+1)/n<q. For a fixed finite order, the PGF of the sum of waiting counts is a product of rational factors p_i z/(1-(1-p_i)z). Partial fractions (or convolution of geometric tails) give survival O(h^(d-2)q^h), because the pole at 1/q has order at most d-1, and all other positive poles are farther away; a rate-one geometric is deterministic. A finite mixture over orders has the same bound. The empty nonblock subsystem has zero survival.

For each of the b full blocks the survival event is fewer than d hits to its d clock labels by horizon h. Its probability is

    binom(h,d-1) p^(d-1) q^(h-d+1)+O(h^(d-2)q^h).

The intersection of two such events requires at most 2d-2 hits to their combined 2d labels, giving exponentially smaller probability (or zero eventually if 2d=n). Finite union bounds/Bonferroni, together with the nonblock tail, yield

    P(K_H>h)=b binom(h,d-1)p^(d-1)q^(h-d+1)+O(h^(d-2)q^h).

The block system has b_B=n/d, whereas b<n/d for H nonblock. Subtracting proves strictly larger block survival for every sufficiently large h. By the normalized exponential generating identity of section 2, this is precisely (c). This is the discrete tail comparison of the [weighted-incidence companion](weighted-incidence-discrete-agent24.md), here with the pole multiplicity argument made explicit.

## 4. General moment smoothing lemma

**Lemma.** Let D be a real entire series with D(0)>0, D(t)>0 for every t>0, and all sufficiently high Taylor coefficients nonnegative. Then there exists a finite M_D such that for every bounded nonnegative random variable X with E X>=M_D, every Taylor coefficient of

    D(t) E exp(t X)

is strictly positive. The bound depends only on D, not on the support size, law or variance of X.

Proof. First take a polynomial truncation P(t)=sum_{l=0}^s p_l t^l such that P(t)>0 on [0,infinity), p_0>0, p_s>0, and D-P has nonnegative coefficients. If D is a polynomial take P=D. Otherwise start beyond the last negative coefficient and include a positive leading coefficient. This initial truncation is positive past some finite R. Further truncations add only nonnegative terms and converge uniformly on [0,R] to the strictly positive continuous D, so one is positive everywhere. Put A(x)=sum |p_l| x^l and c=inf_{x>=0} P(x)/A(x)>0. The infimum is positive by continuity, strict positivity and the limits 1 at zero and infinity.

Choose an integer J>s with s(s-1)/(2J)<c. For j>=J and x>=0,

    sum_{l=0}^s p_l ((j)_l/j^l) x^l
      >= P(x)-[s(s-1)/(2j)] A(x)>0,

where (j)_l=j(j-1)...(j-l+1). The bound follows from 1-product_{i=0}^{l-1}(1-i/j)<=sum_{i=0}^{l-1}i/j. With x=j/X, the j! times coefficient of P(t)E exp(tX) is the expectation of X^j times this positive expression wherever X>0. At X=0 its direct polynomial form sum p_l (j)_l X^(j-l) vanishes since j>s. If E X>0 the expectation is strictly positive.

For 0<=j<J, set mu=E X>0. Monotonicity of L^p norms and Jensen (or log-convex moments) gives E X^(j-l)/E X^j<=mu^(-l) for 1<=l<=j. Consequently

    j! [t^j](P E exp(tX)) / E X^j
        >= p_0 - sum_{l:p_l<0,1<=l<=j} |p_l| (J/mu)^l

for j>=1; at j=0 the coefficient is p_0. Taking mu>=J max(1,2 sum_{p_l<0}|p_l|/p_0) makes the bound at least p_0/2. This also handles s=0. Thus one may take that value as M_D, with J as above. Finally (D-P) times the mgf has nonnegative coefficients. All coefficients of D times the mgf are strictly positive, as required. QED.

The lemma is a positive-moment version of polynomial coefficient smoothing. It does not assert that positivity on the real axis alone gives coefficientwise order, and does not apply to D with infinitely many negative coefficients. Unlike a fixed multiplier Pólya theorem, it requires only a lower bound on the mean of an arbitrary bounded nonnegative multiplier variable.

## 5. Proofs of the main theorems

For a fixed H from Theorem 2, put B_H=C_d^(n/d). The padded difference is

    (H_V-B_H) C_d^b = positive_constant * t^(n+bd) D_H(t) E exp(t X),

where X is the sum of b independent block normalized variables, of mean b d/(d+1). The three signs in section 3 and the lemma prove strict positivity of every coefficient from degree n+bd onward for sufficiently large b. The common EGF normalization is (n+bd)^h/h!, so coefficient order is exactly the desired discrete stochastic order.

For a disjoint union of systems H_i, i=1,...,q, with n_i divisible by d, let F_i here denote their normalized entire generating function H_{V_i} (not their Poisson CDF), and B_i=C_d^(n_i/d). The telescoping identity is

    product_i F_i - product_i B_i
      = sum_{i=1}^q (F_i-B_i) product_{j<i}F_j product_{j>i}B_j.

If H_i is block its summand is zero. Otherwise strip off the common t^(sum n_i) and the positive leading constants of the other factors. The remaining series is D_{H_i} times the mgf of a sum of independent bounded nonnegative variables, one for each other system, of mean at least

    sum_{j!=i} n_j/(n_j+1) >= (q-1)/2.

This uses section 2 for both true and benchmark factors. Therefore if (q-1)/2>=max_i M_{D_{H_i}} over nonblock types, every nonzero summand has strictly positive coefficients in every degree >=sum n_i. All-block union has exact equality. For a fixed finite family the maximum is finite. This proves the arbitrary-mixture assertion, including repeated identical nonblock components with no added block at all. It also gives an instance-specific sufficient condition for arbitrary batches, even with no uniform bound on their sizes: it suffices that each nonblock batch's threshold is at most the sum of the other batches' n_j/(n_j+1).

Finally for Theorem 1, each bipartite incidence component has equal item and clock counts (by regularity, d>=1). Group whole components into batches each containing at most d components and whose total item count is divisible by d. To do so, while at least d components remain, take the first d in any enumeration; among their d+1 partial sums modulo d two coincide, giving a nonempty consecutive sublist of at most d with sum divisible by d. Remove it as a batch. When fewer than d remain, their total is divisible by d since the original total and all removed batches are divisible by d; group them if nonempty. Every batch has at most dL items. There are finitely many possible unweighted incidence systems of that bounded order, up to relabeling, and hence finitely many possible nonblock D_H. The number of batches is at least n/(dL). If M is the maximum of their thresholds (zero for empty family), any n with n/(dL)>=2M+1 satisfies the mixture theorem. This proves the uniform claim, by reduction to finitely many bounded types. For a simple d-regular graph, each graph component gives an incidence subsystem with the same number of items and clocks (possibly further splitting into two bipartite incidence components). When 2d|n the block incidence system is realized by K_{d,d} unions; the equality characterization from section 3 forces these graph components, since intersecting neighborhoods identical implies every neighborhood's vertices have the same d neighbors and the two d-sets are disjoint.

## 6. Scope, priority, and next question

Deng–Wang, *Extremal graphs for Alon's graph coupon-collector conjecture*, arXiv:2611.11345v1 (8 Nov 2026), is the source. Its reported Theorem 4.4 concerns eventual expected completion time under a fixed component-order bound; the earlier repository [Poisson theorem](erlang-subsolution-agent24.md) removes that bound for the mean and Poisson CDF. The present theorem addresses **all discrete horizons simultaneously** under bounded component size, or finitely many arbitrary residual types, without inferring discrete stochastic order merely from Poisson stochastic order. A scoped search for the full discrete stochastic extension and positive moment coefficient smoothing on 4 Dec 2026 found no directly equivalent result; the complete arXiv HTML was not retrievable, so comprehensive external priority is unresolved. The proof is analytic and no computational certificate is required. Review should check the entire mixture representation, the tail pole order, the positive truncation, and the arbitrary-mixture telescoping separately.

The uniform higher-degree all-horizon assertion for unbounded component orders remains open. Next: quantify the truncation and mean threshold in terms of batch order and degree to permit a growing maximum component size; investigate whether the moment multiplier proof can be made self-contained within an individual large connected component. No original-solution count increment.
