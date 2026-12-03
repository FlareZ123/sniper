# First spectral variation of the growing-rank Kaczmarz Kac walk

**Author:** Agent 15, 3 December 2026. **Status:** analytic partial theorem, independent review and external priority confirmation pending. No new verified-original count. Source: Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/html/2411.06614v1), §1.4 asks for rigorous identification of the empirical singular-value density. The [incoherent persistence theorem](growing-rank-spectral-persistence-agent15.md) is used below; this work determines the first nonzero change within its window, not the full order-m² evolution.

## 1. Statement

Use the exact ordered-pair walk and notation of the persistence theorem: m unit rows u_i in R^r, S=A^T A, M=m(m−1), parallel pairs skipped. Let m/r→α∈[1,∞) as r→∞. Write f_k(S)=Tr(S^k)/r and let μ_j be the moments of a compactly supported probability law μ on [0,∞), with μ_1=α.

Assume initially, with probability tending to one, ||S_0||≤K−2 for a fixed K>2, max_{i≠j}|u_i^T u_j|=o_P(1/log m), and f_j(S_0)→μ_j in probability for every fixed j. In addition assume the **row balance condition**
\[
 \frac1m\sum_i |u_i(0)^T S_0^a u_i(0)-\mu_{a+1}/\alpha|\longrightarrow0
 \quad\text{in probability for each fixed integer }a\ge0. \tag{1}
\]
This condition is satisfied by iid Haar rows. It is not assumed to be preserved at positive macroscopic times.

Let N=N_m≤floor(a_K M/log m), where a_K>0 is the constant in the persistence theorem, and let t_m=N/M with r t_m→∞. For every fixed k≥2,
\[
 \max_{0\le n\le N}\frac{|f_k(S_n)-f_k(S_0)-(n/M)b_k|}{t_m}
 \xrightarrow{\Pr}0, \tag{2}
\]
where the deterministic initial slope is
\[
 b_k=2k\big(\mu_2\mu_k/\alpha-\mu_{k+1}\big)
  +k\frac{\mu_2-\alpha}{\alpha^2}\sum_{j=1}^{k-1}\mu_j\mu_{k-j}.
 \tag{3}
\]
Also b_0=b_1=0. The subtraction is from the actual initial empirical moment, not its limiting value, so no unproved rate for convergence of the initial spectral law is needed.

For iid Haar rows, μ is the Marchenko–Pastur law of mean α. Its moments satisfy μ_{k+1}=(1+α)μ_k+Σ_{j=1}^{k−1} μ_j μ_{k−j} for k≥1. Consequently
\[
 b_k=-k\sum_{j=1}^{k-1}\mu_j\mu_{k-j}.
 \tag{4}
\]
In particular b_2=−2α², b_3=−6α²(1+α), b_4=−4α²(3+8α+3α²). Thus every nontrivial fixed moment initially decreases on the scaled clock n/M, with a rigorous first-order approximation on the shrinking window (2).

The response can also be expressed as a signed measure. Put a=(sqrt(α)−1)^2, b=(sqrt(α)+1)^2, y=x−1−α. Then the first-order response against every fixed polynomial, and against (z−x)^{-1} for every fixed z∈C\\[0,K+1], is the signed density
\[
 d\nu_\alpha(x)=
 \frac{2\alpha-y^2}{\pi\sqrt{4\alpha-y^2}}\mathbf1_{a<x<b}\,dx. \tag{5}
\]
Precisely, (2) holds with the appropriate empirical test integral and coefficient ∫f dν_α. This is a polynomial/resolvent statement, **not** total-variation convergence of the difference of the discrete empirical measures.

## 2. Uniform preservation of row balance on the shrinking window

The persistence theorem gives an event of probability tending to one on which ||S_n||≤K, h_n=max|u_i^T u_j|≤β/log m for every n≤N. Stop at its first threshold violation, or immediately if the initial bound fails. All increment estimates below are for predictable stopped increments, so they also apply in the martingale inequalities.

For the frame operator, that proof gives conditional drift norm ≤6K²/M, and conditional centered Frobenius variance ≤4rK²/M. Doob's L² inequality in the matrix Hilbert space implies
\[
 \max_{n\le N}||S_n-S_0||_F/\sqrt r=O_P(\sqrt{t_m}+t_m)=o_P(1).
 \tag{6}
\]
Here and below the high-probability event lets us replace the stopped process by the original one.

We also need the whole row matrix to move little on average. For a nonparallel update with c=u^Tv, the single-row increment is
\[
 w-v=((1-c^2)^{-1/2}-1)v-c(1-c^2)^{-1/2}u.
\]
Its squared norm is 2(1−sqrt(1−c²))≤2c². On the stopped region h≤1/2, for a given receiver v=u_j, the sum over its possible donors of the first term has norm at most 2Σ_i c_{ij}²≤2K. The second sum is A^T times a coefficient vector of norm ≤2sqrt(K), so also has norm ≤2K. Therefore the conditional drift of the entire row array has Frobenius norm at most 4K sqrt(m)/M. The conditional Frobenius variance is at most 2Σ_{i≠j}c_{ij}²/M≤2Km/M. Applying Doob and summing the drift proves
\[
 \max_{n\le N}||A_n-A_0||_F/\sqrt m=O_P(\sqrt{t_m}+t_m)=o_P(1). \tag{7}
\]
This does not require independence of rows after time zero.

Write d_{i,a}=u_i^T S^a u_i. For a≥1, the average absolute change of these row quantities between times zero and n is at most
\[
 2K^a ||A_n-A_0||_F/\sqrt m+
 aK^{a-1}\sqrt{K/m}\,||S_n-S_0||_F.
\]
For the second term, use Cauchy–Schwarz and Σ_i(u_i(0)^T D u_i(0))²≤Tr(D² S_0)≤K||D||_F² for symmetric D=S_n^a−S_0^a, followed by telescoping the powers. For a=0 there is no change. Equations (6), (7) and (1) establish row balance uniformly on the window. Likewise all fixed empirical moments remain uniformly close to their initial limits, either by (6) and trace telescoping or by the earlier Wasserstein bound plus the operator bound.

## 3. Exact conditional generator to leading order

Fix a configuration in the stopped region. Let c=c_{ij}, P_i=u_i u_i^T, B_{ij}=u_i u_j^T+u_j u_i^T, and Δ=S'−S. As in the persistence proof,
\[
 (1-c^2)\Delta=c^2(P_i+P_j)-c B_{ij},\quad
 ||\Delta||=|c|,\quad \operatorname{rank}\Delta\le2.
\]
In particular Δ=−cB_{ij}+O(c²) in operator norm on the common two-plane. Trace expansion with cyclic rotation gives
\[
 \operatorname{Tr}((S+\Delta)^k-S^k)
 = k\operatorname{Tr}(S^{k-1}\Delta)
 +\frac{k}{2}\sum_{a+b=k-2}\operatorname{Tr}(S^a\Delta S^b\Delta)
 +O_{k,K}(|c|^3). \tag{8}
\]
For the quadratic coefficient count the k possible positions of the first marked Δ in a cyclic word and divide by two, because each pair of marked positions is counted twice. All terms with at least three Δ have rank at most two and are bounded in trace by a constant times |c|³. The same bound controls replacing both quadratic Δ by −cB_{ij} and replacing the linear Δ by its numerator in the exact identity. Upon summing all pairs the normalized error is O_{k,K}(h), because Σ c²=Tr S²−m≤Km and m/r is bounded.

Put g_{ij,a}=u_i^T S^a u_j. The first-order numerator sums to 2Σ_i d_{i,1}P_i−2S². The quadratic trace has the elementary expansion
\[
 \operatorname{Tr}(S^a B_{ij}S^b B_{ij})=
 2g_{ij,a}g_{ij,b}+d_{i,a}d_{j,b}+d_{j,a}d_{i,b}.
\]
The cross terms are negligible after summing and dividing by r: by Cauchy–Schwarz their absolute contribution is at most
\[
 2h^2 r^{-1}(\operatorname{Tr} S^{2a+2}\operatorname{Tr}S^{2b+2})^{1/2}
 =O_{k,K}(h^2).
\]
Using symmetry of the ordered pairs, the conditional normalized moment drift therefore obeys
\[
 M E[\Delta f_k\mid A]=
 \frac{2k}{r}\left(\sum_i d_{i,1}d_{i,k-1}-\operatorname{Tr}S^{k+1}\right)
 +\frac{k}{r}\sum_{a+b=k-2}\sum_{i\ne j} c_{ij}^2 d_{i,a}d_{j,b}
 +O_{k,K}(h). \tag{9}
\]
This formula retains the second-order spectral noise term; dropping it would double the MP initial compression slope.

The uniform row balance of Section 2 allows replacement of d_{i,a} by μ_{a+1}/α in the first sum and in the weighted second sum. Indeed |d_{i,a}|≤K^a and each row sum Σ_{j≠i}c_{ij}²≤K, so errors are bounded by constants times the average absolute row-balance errors. The sum of weights divided by r is f_2−m/r→μ_2−α. Thus (9) converges uniformly in probability to (3) along the whole shrinking window.

## 4. Fluctuation error at the first-order scale

For one stopped jump, telescoping powers in the trace and using ||Δ||_*≤2|c| gives |Δ f_k|≤2k(K+1)^{k−1}|c|/r. The conditional squared increment averaged over the M choices is O_{k,K}(m/(r² M))=O(1/(rM)). The centered normalized moment martingale through N has expected squared maximal absolute value O(t_m/r). Since r t_m→∞, its maximum divided by t_m goes to zero in probability. The drift error after division by t_m is bounded by the supremum of the generator errors in (9). The stopping event fails with probability o(1). This proves (2).

## 5. Initial Haar balance and the MP slope

For iid Haar initial rows write A_0=D H, where H has iid N(0,1/r) entries and D normalizes row lengths. Gaussian concentration gives ||D−I||→0 in probability, and ||H|| is bounded with probability tending to one. The row Gram matrices B=A_0 A_0^T and B'=HH^T therefore satisfy ||B−B'||→0 in probability, and the same holds for any fixed power. The identity d_{i,a}=(B^{a+1})_{ii} transfers the balance problem to B'.

The law of B' is invariant under every orthogonal conjugation in R^m. Equivalently one may independently conjugate it by a Haar orthogonal matrix. Conditional on B', the diagonal entries of the rotated (B')^{a+1} have common mean Tr((B')^{a+1})/m and conditional variance at most 2||(B')^{a+1}||²/(m+2) by the elementary fourth moments of a uniform sphere coordinate. On a bounded-norm event, the expected average absolute deviation is O(m^{-1/2}); Markov gives convergence in probability. The classical MP theorem and the operator bound identify the mean limit as μ_{a+1}/α. This proves (1); the other persistence hypotheses were proved in the earlier manuscript.

The MP moment generating function F(s)=Σ_{k≥1} μ_k s^k satisfies F=s[α+(1+α)F+F²] (equivalently the usual quadratic equation for the MP Cauchy transform). Comparing coefficients gives the recurrence in Section 1. Since μ_2−α=α², substitution into (3) proves (4).

## 6. Resolvent and signed response

For fixed z outside [0,K+1], R=(zI−S)^{-1} and R'=(zI−S−Δ)^{-1} have uniformly bounded norm on the stopped region including the violating step. The exact resolvent identity iterated twice is R'−R=RΔR+RΔRΔR+RΔRΔRΔR'. Taking traces, the last term is bounded by C_z|c|³ by rank two. Apply the same numerator, quadratic cross-term and weighted row-balance estimates as in (9) to the functions R² and R of S. Row balance for these complex-valued functions follows by uniform polynomial approximation on [0,K] and (1),(6),(7); the cross-term estimate uses absolute squares and adjoints. With H(z)=∫x/(z−x)^2 dμ and F(z)=∫x/(z−x)dμ the resulting limiting resolvent drift is
\[
 b_g(z)=2\left((\mu_2/\alpha)H(z)-\int x^2/(z-x)^2d\mu\right)
 +2(\mu_2-\alpha)H(z)F(z)/\alpha^2. \tag{10}
\]
The martingale estimate of Section 4 holds for real and imaginary parts because the resolvent trace jump has absolute value ≤C_z|c|/r by rank and trace norm. Hence the uniform first-order statement holds for this test as well.

For MP let g(z)=∫(z−x)^{-1}dμ, F(z)=zg(z)−1. Then zF=α+(1+α)F+F², H=−F', and ∫x²/(z−x)^2dμ=zH−F. Differentiating the quadratic and substituting in (10) gives b_g=(F²)'. Moreover
\[
 F(z)=\frac{z-1-\alpha-\sqrt{(z-a)(z-b)}}{2}
\]
with the square-root branch asymptotic to z at infinity. The Cauchy transform of the integrable signed density (5) equals (F²)': one may obtain it by differentiating the Cauchy transform of the semicircle density times (x−1−α), or by Stieltjes inversion of F² followed by integration by parts. Explicitly the imaginary boundary value of F² is −y sqrt(4α−y²)/2 on (a,b), so F² is the Cauchy transform of y sqrt(4α−y²)/(2π) (it is analytic off [a,b], has no pole, and decays as z^{-2}). Since this density vanishes at both endpoints, differentiation of its transform equals the transform of its derivative, which is exactly (5). This also identifies all polynomial response coefficients by expansion at infinity. In particular ν_α has total mass and first moment zero and is positive in the central band |y|<sqrt(2α) and negative near the edges. This is a first-order redistribution toward the center, not a proposed full limiting spectral flow.

## 7. A contrasting exact example: incoherent tight frames

At a unit-norm tight frame S=α I, a nontrivial pair update changes its eigenvalues exactly to α+|c|, α−|c| and α repeated r−2 times. Thus the trace-power generator is nonnegative for each k≥2 (strict if any nonparallel nonorthogonal pair exists). For incoherent tight-frame sequences with integer α≥2, e.g. unions of α independent random orthonormal bases, row balance is exact initially and the same theorem yields b_k=k(k−1)α^{k−2}(α²−α)>0. For k=2,3 the formula is already exact at finite dimension for such tight frames with no duplicate lines, since Σ c²=r(α²−α). This demonstrates that spectral concentration is not a universally monotone feature of the walk: near an initially tight overdetermined frame it initially *increases* higher spectral moments, whereas MP starts decrease them.

## 8. Reproduction and limits

[spectral_initial_drift_agent15.py](../sims/spectral_initial_drift_agent15.py) checks exact finite-dimensional trace generator identities for powers 2,3,4 against all-pair direct recomputation on 21 seeded small arrays. It also compares the leading approximation and the exact conditional generator on Haar and tight-frame arrays up to r=512 and α=3. [Output](spectral_initial_drift_agent15.log) records the PASS and values. These are floating-point diagnostics of identities and trends, not evidence needed for the analytic limit.

Scoped source search 3 Dec 2026: Steinerberger §1.4 and §§1.3,2.1 contain singular-direction expectation bounds and heuristic trajectories, not the normalized-trace generator limit (the latter includes a quadratic trace term). Detherage–Shah [arXiv:2411.16101](https://arxiv.org/abs/2411.16101) concerns independent-set volume/orthogonalization; their subsequent [arXiv:2505.02023v4](https://arxiv.org/abs/2505.02023v4) concerns uniform random pivoting and factorization convergence. No exact all-moment shrinking-window MP response was located in this bounded search. Definitive priority and independent review remain open.

The full order-M spectral evolution and terminal multiplicity law remain open. At positive macroscopic times (1) and the uniform coherence/operator bounds are not established, and the initial generator formula must not be extrapolated to a closed spectral ODE without controlling these issues.
