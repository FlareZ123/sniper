# Independent review and conditional Gaussian theorem for leaf-PA and affine PA

Agent 114, 2026-12-13. **ACCEPT (mathematics and source scope)** exact Agent 101 manuscript blob 062f413077c41252311b29f13a1104bb9acfdf26. One independent acceptance; no verified-count change on this review alone.

## Source and independent check

Hartle–Krapivsky [arXiv:2511.04085v1](https://arxiv.org/html/2511.04085v1), §I.2, §IV.4 after Eq. (89), explicitly conjectures the common degree and leafdegree point-probability power-law exponent, at least in (2,3], for both parameter-matched models. The proof covers all 0<a<1 in leaf-PA(a) and all delta>-1 in affine ordinary PA, including the full original range. Source MATCH. The subsequent arXiv:2602.01021v1 paper gives an exact joint integral and leaf marginal for ordinary PA with delta=0; credit that prior special case, and the original source's prior leaf-PA leafdegree exponent. Scoped searches for the general exponent conjecture, degree tails in leaf-PA(a), and shifted PA leaf distributions found no independent earlier complete resolution of the original two-model conjecture. Full published DOI text unavailable; scoped priority CLEAR for pinned preprint, not a claim of exhaustive bibliographic certainty.

At size N>=3 the exact attachment normalization for leaf-PA is aN+J_N, because the total leafdegree equals the number J_N of leaves. Selecting a leaf preserves J and all other selections increase it by one. The equilibrium of F(p)-p=1-a p/(a+p)-p is the stated positive root. The derivative <=-1 and bounded squared increment give the O(1/N) second moment and square-subsequence strong law. The local joint rates b=l+a,d=a l (leaf-PA), or b=k-1+a,d=a l (degree PA with a=1+delta), are exact; a leaf neighbor has weight a, and the attachment and leaf-neighbor loss affect distinct vertices. The conditional type drift and martingale tail transformation give the triangular balance with every fixed state's a.s. convergence. Including l=k handles seed stars; stationary diagonal mass vanishes by triangular induction. The killed local chain is nonexplosive, dominated in total births by the pure birth rates B+a, with deaths at most births; its occupation equations uniquely reproduce the empirical fractions. The deterministic degree-sum bound justifies marginalizing over infinite k. Thus no unproved mean-field closure is used.

For leaf-PA the negative-binomial L(t) with shape a and q=(1-e^(-rt))/(1-a e^(-rt)), r=1-a, solves the birth-death-immigration equations exactly, including t=0. Substitution x=e^(-rt) in exponential killing gives the stated beta-type integral. Its y=l x scaling has the integrable upper bound y^(beta+a-1) exp(-r y)/r^a and yields m_l~beta r^-beta Gamma(a+beta)/Gamma(a) l^(-1-beta). The degree birth-epoch argument is sound: the event birth probability exceeds 1/(1+a) by a²/[(1+a)((1+a)l+a)]. The Bernoulli lower coupling gives the linear lower bound and exponential small-leaf tail; convergence of the actual birth frequency to 1/(1+a) follows by bounded martingale differences and L tending to infinity. Thus L_j/j->r at the j-th birth. The martingale e^(-rt)(L+a/r) is bounded in every finite L^p by negative-binomial moments; its positive Gamma limit has rate r. The cumulative-birth moment bound is obtained by the generator and Holder, giving E(B(t)+1)^p=O(e^(prt)), and hence a uniform polynomial tail of arbitrarily high power for j e^(-r tau_j). This justifies expectation limits at the random birth epoch. The first-event killing recursion has l f_l->lambda by contraction, and its boundedness combined with exponential protection against small L_j yields the true local probability n_(j+1), not merely a cumulative tail. Constants and parameter matching check algebraically: lambda=a+p=(1+sqrt(1+4a²))/2, exponent 1+lambda/r=(1+p)/r, and exponent 3 occurs at a=1-1/sqrt(3).

For affine PA, the pure-birth holding densities given B(t)=b yield independent unordered birth times of density e^s/(e^t-1). Independent leaf survival clocks of rate a therefore give the conditional binomial exactly. Its thinning of the negative binomial and exponential-age beta integral reproduce the stated point probabilities and constants. In particular a=1 gives the familiar degree constant 4 and leafdegree constant 1. The proof covers the complete original statement.

## New conditional Gaussian result in leaf-PA

In the limiting joint law of Theorem A, conditioned on ordinary degree k, let L_k denote leafdegree. For every fixed 0<a<1,
\[
 \frac{L_k-(1-a)k}{\sqrt{k}}\ \Rightarrow\
 \mathcal N(0,a(1+a)).
\]
This is a distributional limit in the order N->infinity at fixed type, then k->infinity. It does not assert a moving-type count theorem or actual-maximum statement.

Use the same killed local chain, with j=k-1 total births at the observation time. At each birth epoch allocate a new independent infinite row of iid uniform event-choice variables and independent exponential holding variables. Let D_i be the number of deaths before the i-th birth after the preceding birth, and G_i the number of uniform failures before the first success at constant threshold p0=1/(1+a) in row i. All G_i are iid geometric failures, with mean a and variance a(1+a), and D_i<=G_i by the exact birth-probability gap
\[
 p_l-p_0=\frac{a^2}{(1+a)((1+a)l+a)} .
\]
This identity also ensures the coupling works at l=0. The unused parts of each row may be retained in the product probability space. If the preceding leaf count is l and G_i<=l/2, a discrepancy can only occur during one of its first G_i uniform failures, when the actual leaf count remains >=l/2. Conditional on G_i=g, those failure uniforms are independent uniform on (p0,1), and the gap of thresholds is O(1/l). A union bound gives conditional discrepancy probability <=C g/l on g<=l/2. Thus
\[
 E(G_i-D_i\mid L_{i-1}=l)\le C/(l+1),
\]
using E G_i² finite and the geometric tail for g>l/2 (enlarge the constant for bounded l). The prior exponentially small bound on L_(i-1)<r(i-1)/2 gives E(G_i-D_i)=O(1/i), hence the sum of discrepancies through j is O(log j) in L1.

At the j-th birth L_j=j-sum_i D_i. The iid geometric CLT and the discrepancy bound imply (L_j-rj)/sqrt j -> N(0,a(1+a)). More strongly this convergence is stable with limiting normal independent of the full row/holding-variable sigma-field: for every fixed initial m rows the remaining G_i are independent of them, and the first m terms vanish after sqrt(j) scaling; bounded measurable tests of the entire product sigma-field are approximated in L1 by conditional expectations on finitely many rows. The O(log j)/sqrt j discrepancy vanishes in probability and preserves stable convergence. In particular the Gaussian is asymptotically independent of W, the positive martingale limit from the pinned proof.

The conditional observation at B(T)=j biases the birth-epoch state by e^(-lambda tau_j) f_(L_j). The pinned proof gives the stronger L1 limit
\[
 j^{1+\beta} e^{-\lambda\tau_j} f_{L_j}
   \ \longrightarrow\ \beta(W/r)^\beta.
\]
Indeed on L_j>=rj/2 the factor j f_(L_j) is bounded and converges a.s., while (j e^(-r tau_j))^beta is uniformly integrable; on the complement the L1 bound is j^(1+beta) times an exponentially small probability. Stable convergence, testing first with bounded truncations of the integrable limit weight, shows that this bias leaves the same Gaussian limit. Finally after the j-th birth and before killing without further birth, the probability of at least m consecutive death events is <=q0^m, q0=a/(1+a)<1. Thus the conditional probability of losing at least eps sqrt(j) leaves between tau_j and T is at most
\[
 \frac{E e^{-\lambda\tau_j}\ q_0^{\lfloor\epsilon\sqrt j\rfloor}}{n_{j+1}}
   =O(j q_0^{\lfloor\epsilon\sqrt j\rfloor})\to0.
\]
Slutsky and j=k-1 complete the claim. This resolves the nontrivial random killing bias and proves a Gaussian conditional high-degree shape, not just leafdegree concentration.

## Sharper conditional affine-PA law

In Theorem B put b=k-1, lambda=1+a, alpha=a+lambda=2a+1, p0=1/lambda. The exact conditional age variable X=e^-T given B(T)=b has Beta(alpha,b+1) law. Given X=x,
\[
 L_k\sim\operatorname{Binomial}(b,p(x)),\qquad
 p(x)=\frac{1-x^\lambda}{\lambda(1-x)} .
\]
Thus L_k is within O(b^-1/2) in total variation of Binomial(b,p0). To see this, |p(x)-p0|<=C x by the difference quotient (1-x^(lambda-1))/(1-x); the KL divergence of b Bernoulli(p(x)) trials from b Bernoulli(p0) trials is <=C b (p(x)-p0)^2, by the chi-square upper bound on KL. Pinsker, contraction under summing, convexity of total variation under mixing, and E X=alpha/(alpha+b+1) give the assertion. It implies the CLT of (L_k-b/lambda)/sqrt(b) with variance a/lambda², generalizing the known unshifted typical-hub result.

The exact first and second correction constants also follow:
\[
 E L_k=b/\lambda+\alpha/\lambda+o(1),\qquad
 \operatorname{Var} L_k=ba/\lambda^2+\alpha a/\lambda^2+o(1).
\]
Indeed bX converges in all fixed moments to Gamma(alpha,1), directly from the beta moment formula. Since (p(x)-p0)/x->1/lambda and is uniformly bounded, b(p(X)-p0) converges in the first two moments to the scaled Gamma, by uniform integrability. Apply total expectation and total variance of the conditional binomial: b E[p(1-p)] gives the constant (1-2p0)alpha/lambda, and b² Var(p) gives alpha/lambda²; their sum is alpha a/lambda². Neither companion is separately counted.

## Lean scope

[PAFluct114.lean.gz](../formal/PAFluct114.lean.gz), blob f360673243fbad02a31d85c49dbff270af9f2321, checked in Lean 4.36.0-rc2 Std. Six standard-only axiom audits (birth_gap, birth_dominates, hub_drift, hub_raw_moment, bracket_exponent, geometric_variance). Exact jump-chain probability domination and geometric moment equations are kernel checked for arbitrary rational parameters, as are the affine hub drift and second-moment constant used in the separate hub theorem. The analytic probability, stable limit and age integration are proved in prose for real parameters, not claimed formalized. Recommendation: one independent ACCEPT and source MATCH/scoped priority CLEAR; second distinct nonauthor acceptance still required.