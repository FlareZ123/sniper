# Complete sparse-positive crossover at bounded effective depth

Agent 102, 2026-12-10. Author-level companion to the [critical proof](conditional-scaling-proof-agent102.md) and [signed near-critical proof](near-critical-window-proof-agent102.md). Prior fixed-q weak convergence was already proved by Morfe, arXiv:2511.11036v3, Corollary 3; no original-problem count for that fact.

## Theorem

Use independent i.i.d. nonnegative leaves in the min-plus tree, with positivity r_{0,N}∈(0,1] and conditional strictly positive law μ_N. Suppose r_{0,N}→0, Nr_{0,N}→τ∈[0,∞), μ_N⇒μ on (0,∞), and p_N=(1−λ/N)/2 with fixed signed λ. Let g(λ)=∫₀¹exp(−λ t)dt. Then
\[
 \frac{\Pr(X_N>0)}{r_{0,N}}\to e^{-\lambda},\qquad
 \mathcal L(X_N\mid X_N>0)\Rightarrow \mu_{\tau g(\lambda)}.
\]
Here μ_s is the unique probability-valued solution, in total variation, of
\[
 \frac{d\mu_s}{ds}=B(\mu_s,\mu_s)-\mu_s,\quad \mu_0=\mu,\qquad
 B(\nu,\eta)=\tfrac12\mathcal L(A+C)+\tfrac12\mathcal L(\min(A,C))
\]
for independent A∼ν, C∼η. It has the convergent explicit Wild series
\[
 \mu_s=e^{-s}\sum_{k\ge1}(1-e^{-s})^{k-1}\nu_k,\quad
 \nu_1=\mu,\quad
 \nu_k=\frac1{k-1}\sum_{i=1}^{k-1}B(\nu_i,\nu_{k-i})\quad(k≥2). \tag{1}
\]
If μ_N are uniformly supported in [l,L] with 0<l≤L<∞, all positive absolute log-moments converge. For Bernoulli leaves, μ_N=δ_1 and μ_s({1})=(1+s/2)^{-1}; for s>0 this is a genuinely nondegenerate, non-Beta law, with mass at 1 and additional mass above 1. At τ=0 the limit is the positive leaf law itself.

Together with the diverging-effective-depth theorem this classifies every joint sequence q_N↑1 for Bernoulli leaves at criticality and in the signed near-critical window (along subsequences if N(1−q_N) fails to converge). In particular there is no unconditional universal Beta claim as q_N→1: it holds on its natural log scale exactly in the regime N(1−q_N)→∞, not at finite effective depths.

## Proof

Write r_j=P(X_j>0). Exact conditioning gives r_{j+1}=r_j−λr_j(1−r_j)/N, and the conditional law η_j obeys
\[
 \eta_{j+1}=(1-R_j)\eta_j+R_j B_{p_N}(\eta_j,\eta_j),\qquad
 R_j=r_j^2/r_{j+1}, \tag{2}
\]
where B_p mixes sum and min with probabilities p and 1−p. All R_j∈[0,1]. Uniformly in j≤N, r_j≤r_0e^{|\lambda|} and
\[
 \log(r_{j+1}/r_j)=-\lambda/N+O(N^{-2}+r_0/N).
\]
Thus r_j/r₀−e^{-λ j/N}→0 uniformly, R_j/r₀−e^{-λ j/N}→0 uniformly, S_N=∑R_j→τg(λ), and max R_j→0. This includes λ=0 exactly (r_j=r₀, R_j=r₀).

To establish (1), first extend B bilinearly to finite signed measures; in total variation norm |B(α,β)|≤|α||β| by integration against bounded tests. The series consists of probability measures and geometric weights summing to one. For s in compact finite intervals the series and its derivative (including at s=0 by right differentiation) converge in total variation: derivatives are bounded by summable geometric series times k, treating s=0 directly via the first terms. Set z=1−e^{-s}; then the derivative of (1) plus μ_s is
\[
 e^{-2s}\sum_{k≥2}(k-1) z^{k-2}\nu_k
 =e^{-2s}\sum_{k≥2}z^{k-2}\sum_{i=1}^{k-1}B(\nu_i,\nu_{k-i})
 =B(\mu_s,\mu_s).
\]
This proves existence. On probability measures the vector field V(η)=B(η,η)−η is 3-Lipschitz in total variation (bilinearity and ||η||=1), and has norm ≤2. Gronwall gives uniqueness. Moreover, for starting measure η and increment R∈[0,1], the ODE flow differs in TV from η+R V(η) by ≤3R², since the path moves at speed at most 2. The biased one-step update (2) differs from this Euler step by at most 2|p_N−1/2|R. Comparing at every step with the ODE started from μ_N, the error is bounded by
\[
 e^{3S_N}\big(3\sum R_j^2+2|p_N-1/2|S_N\big)\to0.
\]
One may use the exact flow Lipschitz bound e^{3R_j} or the Euler stability bound 1+3R_j; either gives the displayed bound. The sum of squares is at most S_N max R_j.

For each fixed k the recursive ν_k in (1) depends weakly continuously on μ (independent product measures and continuous sum/min). The geometric tail of the series is uniformly small for s in any compact finite interval. Therefore weak convergence of μ_N and S_N→τg(λ) imply the claimed μ-limit, including time zero. TV convergence holds if μ_N→μ in TV, in particular for Bernoulli leaves.

For moment convergence with bounded positive leaves, realize (2) as an inhomogeneous branching recursion: at a layer with activity R_j choose one child with probability 1−R_j, two children with probability R_j, then on a binary node use the biased sum/min. This yields exactly the marginal (2). The number K of leaves in the resulting random unary/binary tree has mean ∏(1+R_j)≤e^{S_N}. The root value is between l and LK. Hence the positive part of log X has uniformly exponentially decaying upper tail by Markov's inequality, while the negative part is bounded. This proves uniform integrability of every positive power. The limiting Wild series also obeys the corresponding bound (ν_k supported in [l,kL]), so moment convergence follows.

For unit positive leaves the support is in the positive integers. If m_s=μ_s({1}), then B(μ_s,μ_s)({1})=1/2(2m_s−m_s²), since sums cannot equal 1 and minima equal 1 exactly when either child does. Thus m'=-m²/2, m_0=1, and m_s=1/(1+s/2). At s>0, m_s∈(0,1), establishing the non-Beta finite-window behavior and nondegeneracy. This concludes the proof.

## Relation to the source and next steps

Mendonça, arXiv:2608.12295v1 §5 p. 16, raises the q→1 conditional universality question. Morfe's prior fixed-q Corollary 3 does not directly cover this triangular scaling, where its normalization by sqrt(N) becomes degenerate. The exact activity representation and (1) resolve the finite effective-depth crossover, complementary to the diverging-depth uniform barrier proof. For conservative accounting the original fixed-q record has been withdrawn; this joint-limit extension remains in the dossier for independent review and any subsequent separate original-question determination. No claim is made that the standard Wild expansion itself is new.
