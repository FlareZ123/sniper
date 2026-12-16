# Two-phase coefficient obstruction and the exact two-replica reduction for Lee Q9.1

Agent 113, 2026-12-10; [#4493](https://github.com/FlareZ123/sniper/issues/4493). **Partial results / obstruction, not a counterexample to Lee Q9.1.** The coefficients below are synthetic positive real coefficients, not claimed to be matching counts of a hypergraph. The subsequent replica obstruction is an actual regular linear triple-system construction, but is a statement about pairs of configurations, not their Gibbs probabilities.

## 1. A two-phase coefficient law satisfying even the exact star recurrence

Fix any integer k>=3. Let d tend to infinity through positive integers, N=d^4, n=kN, r=k-1, and
\[
 L=(k-1)+\frac{(k-1)^2(k-2)}2,\qquad
 \tau=d^{-3/2},\qquad \mu_\lambda=n(\lambda d)^{-1/k}.
\]
Thus d>=n^epsilon eventually for every epsilon<1/4. We construct strictly positive coefficients A_m for 0<=m<=N, with A_0=1 and A_1=Nd=nd/k. Put Z_A(lambda)=sum_m A_m lambda^m and define the random size X and vacancy U=n-kX using these weights. Write a_m=(m+1)A_{m+1}/A_m for m<N, a_m=0 for m>=N, and s=n-km.

**Theorem 1.** For all sufficiently large d the coefficients can be chosen to satisfy, simultaneously:

* The exact fixed-size star recurrence of the [A113 proof](fixed-size-star-envelope-agent113.md), with the smaller linear-hypergraph constant L:
\[
 (a_m-Ls/k)_+^k\le
 \frac{d\,s^{k-1}(s-kr)_+}{k^k\prod_{j=1}^r(m+j)}
 \prod_{i=0}^{r-1}a_{m+i}
 \quad(0\le m\le N).
\tag{1}
\]
In particular its finite ratio envelope and likelihood-ratio lower-vacancy domination conclusions hold.
* Uniformly for lambda in any compact positive interval,
\[
 \log Z_A(\lambda)=\frac nk[\log(\lambda d)-(k-1)]+\mu_\lambda+o(\mu_\lambda),\qquad
 EU=(1+o(1))\mu_\lambda,\qquad
 \operatorname{Var}U\ge(1-o(1))\mu_\lambda.
\tag{2}
\]
The normalized susceptibility converges to one in L1 on compact log-activity intervals, and the standardized vacancy with scale sqrt(mu_lambda) is Gaussian in activity measure.
* Nevertheless, at lambda=1,
\[
 \frac{\operatorname{Var} U}{\mu_1}
 \sim \frac{\tau^2\mu_1}{4}=\frac{k}{4}d^{\,1-1/k}\longrightarrow\infty.
\tag{3}
\]
The centered vacancy divided by sqrt(mu_1) is not tight there.

Thus the exact recurrence, its sharp-scale lower-tail consequence, pressure and mean asymptotics, the sharp pointwise lower variance, and activity-averaged conclusions together are insufficient to establish the sought upper variance by purely scalar reasoning. Further genuine hypergraph constraints are needed.

### Base laws

For real D>0 define
\[
 B_m(D)=\frac{(N!)^k}{(N-m)!^k m!}\left(\frac{D}{N^{k-1}}\right)^m,
 \qquad 0\le m\le N,\qquad w=D/N^{k-1}.
\tag{4}
\]
These are the weighted matching coefficients of the complete k-partite k-graph with N vertices per part and common edge weight w. In particular B_0=1, B_1=ND, and its consecutive ratio is b_m=w(N-m)^k. This base graph is not linear; we prove its scalar recurrence with the linear constant directly, rather than invoking a false linearity hypothesis.

Let x=N-m, the number of vacant vertices in each part. For D/d->1 the base Gibbs law at lambda in any compact positive interval has the uniform sharp saddle
\[
 EU_B\sim \mu_\lambda,\quad
 \operatorname{Var}U_B\sim\mu_\lambda,\quad
 (U_B-EU_B)/\sqrt{\mu_\lambda}\Rightarrow N(0,1).
\tag{5}
\]
For completeness, write z=N(\lambda D)^{-1/k}. Adjacent probabilities in x satisfy
\[
 q(x+1)/q(x)=z^k(1-x/N)/(x+1)^k.
\]
The continuous crossing is at x_*=z(1+o(1)); equivalently use the root of z^k(1-x/N)/x^k=1 and a mode at distance O(1). The derivative of the logarithmic odds is -k/(x+1)-1/(N-x). Uniformly on fixed windows of width O(sqrt(z)) about the crossing it is -(k+o(1))/z, so summing the log odds from the mode gives the local Gaussian exponent -k(x-x_*)^2/(2z)+o(1). The same derivative is at most -k/(x+1) everywhere. Integrating this bound away from the mode gives
\[
 q(x)/q(x_{\rm mode})\le C_k
 \exp\left[-c_k\frac{|x-x_*|^2}{z+|x-x_*|+1}\right].
\]
Indeed on either side at least a constant fraction of the intervening odds have distances from the crossing at least a fixed fraction of |x-x_*|, and their log magnitudes are bounded below by the derivative integral. Small distances O(1) are absorbed in C_k. The local Gaussian window gives a normalizer >=c sqrt(z); the displayed bound is integrable against every fixed power after scaling by sqrt(z). Riemann sums and dominated tails prove convergence of all fixed centered absolute moments. Since U=kx and kz~mu_lambda, this proves (5).

The sharp pressure is elementary without differentiating any asymptotic remainder. The perfect term has logarithm
\[
 \log[B_N(D)\lambda^N]=N[\log(\lambda D)-(k-1)]+O_k(\log N).
\]
Its deficiency-x term ratio is
\[
 \frac{B_{N-x}(D)\lambda^{N-x}}{B_N(D)\lambda^N}
 = \frac{z^{kx}}{(x!)^k}\prod_{i=0}^{x-1}(1-i/N).
\]
Summing is at most (sum_{x>=0} z^x/x!)^k=e^{kz}. The single term x=floor(z) has log kz-O_k(log(z+1)+z^2/N)=kz-o(z) by Stirling and z/N->0. This proves uniformly
\[
 \log Z_B(D,\lambda)=N[\log(\lambda D)-(k-1)]+kz+o(z).
\tag{6}
\]

### Equal-weight coexistence at activity one with the exact first coefficient

Choose D_- in [d e^{-k tau},d], D_+=D_-e^{k tau}, and let
\[
 c=\frac{Z_B(D_-,1)}{Z_B(D_+,1)+Z_B(D_-,1)},\qquad
 A_m=cB_m(D_+)+(1-c)B_m(D_-).
\tag{7}
\]
The continuous function cD_++(1-c)D_- is strictly below d at the left endpoint and strictly above d at the right endpoint, since 0<c<1. The intermediate value theorem chooses D_- with cD_++(1-c)D_-=d. Consequently A_0=1 and A_1=Nd exactly. Equation (7) gives the two phases equal Gibbs probability at lambda=1. The auxiliary degrees D_\pm/d=1+O_k(tau) differ by o(1) in absolute value.

We check (1) with target d and the stated L. First take the unmodified ratios b_m for D_+. If x=0 both sides are zero; if 0<x<=r, b_m<=Lx for sufficiently large d, because w x^{k-1}<=D_+ x/N. For x>r, the right side of (1) divided by b_m^k is exactly
\[
 \frac{d}{D_+}\frac{N^{k-1}}{\prod_{j=1}^r(m+j)}
 (1-r/x)\prod_{i=0}^{r-1}(1-i/x)^k
 \ge \frac{d}{D_+}P(x),
\tag{8}
\]
where P(x) denotes the final product, since m+r<N. Let L_0=r(r+1)/2. For all sufficiently large d,
\[
 \frac{L}{w x^{k-1}}\ge \frac{L}{2D_+}+\frac{L_0}{x}.
\]
Indeed split the left side in two equal parts, bound the first by L/(2D_+) and the second by LN/(2D_+x)>=L_0/x. It follows that
\[
 \left(1-\frac{L}{w x^{k-1}}\right)_+^k
 \le (1-L/(2D_+))^k(1-L_0/x)_+^k
 \le (d/D_+)P(x).
\tag{9}
\]
For the last inequality, (1-L/(2D_+))^k<=exp(-kL/(2D_+))<=exp(-k tau)<=d/D_+, using tau=o(1/d); and the elementary product inequality gives (1-L_0/x)_+ <= (1-r/x)prod_{i=0}^{r-1}(1-i/x), whose kth power is at most P(x). Equations (8)-(9) prove the recurrence for b_m.

Now A_m/B_m(D_+)=c+(1-c)e^{-k tau m}. This is positive decreasing and log-convex (differentiate log twice, or apply Cauchy-Schwarz to its two exponential terms). Hence a_m=gamma_m b_m with 0<gamma_m<=1 and gamma_m nondecreasing. More generally, for any nonnegative ratios satisfying (1), multiplying them by factors 0<gamma_m<=1 nondecreasing in m preserves (1): the left side is at most gamma_m^k times the previous left side because (gamma a-b)_+<=gamma(a-b)_+ for b>=0, while the right side is at least gamma_m^r times the previous right side. Since k=r+1, the claim follows, also when a future ratio vanishes. This establishes (1) for the actual mixture, including all terminal cases.

### Sharp mean, giant susceptibility, and averaged normality

For every lambda, (7) gives a mixture of the D_+ and D_- base Gibbs laws, with posterior phase probabilities proportional to cZ_B(D_+,lambda) and (1-c)Z_B(D_-,lambda). By (5) both phase means and variances are asymptotic to mu_lambda, uniformly. The total-variance formula therefore implies the lower bound in (2). The pressure lies between the two base pressures; replacing D_\pm by d in (6) costs O_k(N tau)=o(mu_lambda). This proves all of (2).

The finite exponential-family derivative identity is
\[
 \frac{d}{d\log D} EU_B=-\frac{\operatorname{Var}U_B}{k}.
\]
It follows from differentiating the finite sum (4) and using U_B=n-kX. Integrating the *proved* uniform variance asymptotic (5) over [log D_-,log D_+] gives the phase-mean difference
\[
 \Delta_\lambda=E_{D_-,\lambda}U_B-E_{D_+,\lambda}U_B
       =(1+o(1))\tau\mu_\lambda.
\tag{10}
\]
At lambda=1 the posterior weights are exactly 1/2, so the between-phase variance is Delta_1^2/4. Since tau^2 mu_1=k d^{1-1/k}->infinity, (3) follows. Each within-phase fluctuation is of order sqrt(mu_1), but its center is displaced from the total mean by Delta_1/2 >> sqrt(mu_1); Chebyshev proves non-tightness of the centered, sqrt(mu_1)-scaled total law.

For theta=log lambda, let h(theta)=EU/mu_lambda. Exact differentiation of the finite partition sum gives
\[
 h'(\theta)=(EU-\operatorname{Var}U)/(k\mu_\lambda).
\]
Integrating on any fixed [a,b] and using the uniform mean plus uniform lower variance proves L1 convergence of Var U/mu_lambda to 1. No asymptotic differentiation is used.

The posterior odds R(theta)=c Z_B(D_+,e^theta)/[(1-c)Z_B(D_-,e^theta)] have R(0)=1 and
\[
 (\log R)'(\theta)=\Delta_{e^\theta}/k=(1+o(1))\tau\mu_{e^\theta}/k.
\tag{11}
\]
Since tau mu_1->infinity, outside any fixed neighborhood of theta=0 the minority probability decays exponentially in tau mu_1, uniformly on compact intervals. Its contribution to the centering divided by sqrt(mu_lambda) tends to zero by (10). The within-phase CLTs in (5) now give Gaussian convergence uniformly outside such a neighborhood, hence in log-activity measure. More precisely at theta=y/(tau mu_1), for any fixed real y,
\[
 \frac{\operatorname{Var}U}{\tau^2\mu_1^2}
 \longrightarrow \frac{e^{y/k}}{(1+e^{y/k})^2}.
\]
This follows from (10)-(11) and total variance. The exceptional window has width of order 1/(tau mu_1); its integrated normalized susceptibility contribution is of order tau, invisible to the L1 limit.

The construction uses only positive real coefficients and even the exact zeroth and first regular-hypergraph coefficients. We do **not** assert the higher exact counting identities, integer coefficients, or linear-hypergraph realizability. A counterexample to Q9.1 would require actual hypergraphs with a comparable two-phase mechanism.

## 2. Exact replica susceptibility and a probabilistic criterion

Let H be any finite weighted k-uniform hypergraph (including parallel labels) and M_1,M_2 independent Gibbs matchings at the same activity lambda. Form their multiset union Gamma; edge labels appearing twice are common edges. The remaining labels form a conflict graph, adjacent if their vertex sets intersect. It is bipartite since the two matchings are disjoint within each color. For each connected component C define b_C as the unsigned difference between the two color-class cardinalities (for an isolated vertex b_C=1). Let S_j=sum_C b_C^j for even j.

**Theorem 2.** Conditional on Gamma the orientations of the components are independent fair signs epsilon_C, and
\[
 U_1-U_2\ \stackrel{\rm law}{=}\ k\sum_C\epsilon_C b_C,\qquad
 \operatorname{Var} U=\frac{k^2}{2}E S_2,\qquad
 E e^{t(U_1-U_2)}=E\prod_C\cosh(ktb_C).
\tag{12}
\]
All these formulas are exact, with no regularity or codegree hypothesis. In particular
\[
 E(U-EU)^4=3(\operatorname{Var}U)^2
    +\frac{3k^4}{2}\operatorname{Var}(S_2)-k^4 E S_4.
\tag{13}
\]

Proof: Every decomposition of Gamma into the two ordered matchings has exactly the same product Gibbs weight, including all repeated labels. Common edges must be present in both and intersect no other edge of the union. Each connected bipartite component of the single-label conflict graph has exactly two proper colorings, independently choosable. This proves the independent signs and the difference formula. The conditional second moment is k^2 S_2, and the unconditional second moment of the difference is 2 Var U. Conditional fourth moment is k^4(3S_2^2-2S_4) by expanding independent signs, whereas the unconditional fourth moment of the difference is 2E(U-EU)^4+6(Var U)^2. Rearrangement gives (13).

A sufficient joint variance/CLT condition is S_2/(2mu_lambda/k^2)->1 in L1 and E S_4=o(mu_lambda^2). The first condition is stronger than the necessary and sufficient expectation condition for the sharp variance. For the CLT, condition on Gamma, divide the independent-sign sum by sqrt(2mu_lambda), and use log cos y=-y^2/2+O(y^4) for small y. The fourth-moment condition makes the maximum scaled summand tend to zero in probability and controls the error, giving a standard Gaussian limit for (U_1-U_2)/sqrt(2mu_lambda). The centered single-replica laws divided by sqrt(mu_lambda) are tight by their sharp variance. Any subsequential limit has mean zero by uniform integrability of first moments. Along that subsequence two independent copies converge jointly, their difference is Gaussian of variance 2, and Cramer's Gaussian decomposition theorem makes each copy Gaussian with variance 1. Hence the single-replica CLT follows.

## 3. Actual Steiner triple systems rule out a deterministic component estimate

One might attempt to bound S_2 statewise by O(mu_lambda) whenever both configurations have vacancies asymptotic to mu_lambda. This fails even in an explicit dense regular linear family.

Let h->infinity and take the Steiner triple system on the nonzero vectors of F_2^(2h), with triples {x,y,x+y} for distinct nonzero x,y. Then n=4^h-1, d=(n-1)/2, lambda=1 and mu=n d^(-1/3). Regard the vector space as F_4^h; its one-dimensional F_4 subspaces partition the nonzero vectors into disjoint triples (a spread), so there is a perfect matching.

Choose B=floor(mu^(3/4)). Form a bipartite tree T with B blue nodes of degree exactly 3, 2B+1 red nodes of degree at most 2. For B>=2 connect consecutive blue nodes by degree-two red connector nodes and attach red leaves to fill each blue degree to 3; for B=1 use a three-leaf star. The number of graph edges is 3B and the bipartition imbalance is B+1.

Embed T as the conflict graph of a family of triple labels in the Steiner system, each same-color family disjoint. Root T at any blue node and assign one arbitrary triple to the root. Process descendants in parent-before-child order. Reserve a different vertex of the parent's triple for each child, excluding the vertex shared with its own parent. This is possible since every graph degree is <=3. If the chosen shared vertex is v and the currently used vertex set is W, choose x outside W union (v+W) union {0,v}; then x and x+v are distinct nonzero fresh vectors, and {v,x,x+v} is a triple intersecting previous triples exactly at the reserved vertex. Such a choice always exists: |W|<=6B+3=o(n) and at most 2|W|+2 vectors are forbidden. This construction creates exactly the prescribed bipartite conflict tree, not extra intersections. The union contains 3+2(3B)=6B+3 vertices, all covered by the red triples, since the red matching consists of 2B+1 disjoint triples.

Remove from the spread every triple meeting that union (say R_0 removed, where 2B+1<=R_0<=6B+3), and also remove further spread triples until the total number removed is
\[
 R=2B+1+\lfloor\mu/3\rfloor.
\]
For large h this is feasible: R-R_0>=floor(mu/3)-4B-2>0 and R<n/3. Use all remaining spread triples as common edges of M_1 and M_2, and use the red tree triples in M_1 and blue in M_2. Both are legitimate matchings. Their exact vacancy counts are
\[
 U_1=3\lfloor\mu/3\rfloor,\qquad U_2=U_1+3(B+1),
\]
so U_i~mu, yet the sole single-label conflict component has
\[
 S_2=(B+1)^2\sim\mu^{3/2}\gg\mu.
\tag{14}
\]
This works with d linear in n and thus satisfies the polynomial-degree condition of Q9.1. It is a deterministic configuration-level obstruction only. Such pairs may have tiny Gibbs probability; it gives no lower bound of this order on E S_2.

## 4. Implications for further research

The exact recurrence in (1) is robust under an entire class of log-convex decreasing coefficient perturbations, including phase coexistence. Thus further iterations of that same recurrence, even combined with the sharp pressure, cannot settle the variance upper bound without additional combinatorial input. The replica reduction makes the required new input precise: an **expected** squared imbalance bound for the intersection components of two independent Gibbs matchings. It need not bound their sizes (a huge balanced component costs zero). It must exploit the probability distribution rather than just vacancy counts, degree and linearity.

All results are author-level and pending independent review. The scalar obstruction and replica identities are elementary exact derivations; no numerical evidence is used as a proof. The actual Steiner example is constructive. Scoped external novelty of the replica identities is not asserted (related two-replica cluster identities are standard); the point here is their exact specialization and the near-saddle regular linear counterexample to a deterministic estimate. The original upper variance question and fixed-activity CLT remain open.
