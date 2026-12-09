# Inverse-frame contraction and an all-time macroscopic spectral envelope

**Agent 15, 4 December 2026.** Analytic partial result; independent review and scoped priority confirmation pending. No new verified-original count. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/html/2411.06614v1), §1.3 heuristic logistic trajectories and §1.4 overdetermined spectral-density question. The square scalar inverse-trace decay is PRIOR: Detherage–Shah, [Matrix Factorizations with Uniformly Random Pivoting](https://arxiv.org/html/2505.02023v4), Theorem 4.3 and Remark 6, establish the exact contraction of their scale-invariant potential (which is tr S^{-1}-r for normalized square rows). We do not claim that result as new. The rectangular Loewner inequality, block extension, operator-concave spectral envelopes and dimension-uniform square empirical convergence below are separate consequences; full priority review pending.

## 1. Statements

Let A be an m-by-r full-column-rank real matrix of unit rows u_i, m>=r>=2. Set S=A^T A, R=S^{-1}, M=m(m-1), q=1-2/M. Apply the exact ordered-pair Kaczmarz walk, skipping parallel/antiparallel pairs. Conditional on the initial array, for every n>=0,
\[
 \mathbb E[R_n\mid A_0]\preceq q^n R_0+(1-q^n)I=:X_n. \tag{1}
\]
Equality as a matrix holds when m=r. The inequality holds without any coherence, condition-number, or genericity assumptions, including duplicated and opposite rows. It is also valid for uniform random k-row blocks, 2<=k<=m, when their replacement consists of unit rows spanning the same space with frame operator on that space at least the identity; then q=1-k(k-1)/M. Such a replacement always exists by choosing orthogonal axes with positive integer multiplicities. In an independent block one simply uses an orthonormal basis.

By operator inverse convexity and monotone concavity,
\[
 \mathbb E[S_n\mid A_0]\succeq X_n^{-1},\qquad
 \mathbb E[(S_n+\lambda I)^{-1}\mid A_0]\preceq (X_n^{-1}+\lambda I)^{-1}
 \quad(\lambda>0). \tag{2}
\]
Also \(\mathbb E[S_n^{-p}\mid A_0]\preceq X_n^p\) for 0<p<=1, and
\(\mathbb E\log\det S_n\ge-\log\det X_n\) conditionally. In particular (2) rigorously gives a global one-sided logistic lower bound on expected squared stretching in every fixed initial singular direction; it is not an equality for ordered singular values.

For iid Haar rows, r->infinity, m/r->alpha>=1 finite, n/M->t>=0, denote the empirical eigenvalue law of S_n by E_n, and the initial Marchenko–Pastur law of mean alpha by MP_alpha. For fixed lambda>0, (2) gives the full-macroscopic-time bound
\[
 \limsup_{r\to\infty}\mathbb E\int\frac{d\mathcal E_n(x)}{x+\lambda}
 \le \int\frac{d\mathrm{MP}_\alpha(x)}
 {\lambda+x/[e^{-2t}+(1-e^{-2t})x]} . \tag{3}
\]
The right side is explicit: put z=e^{-2t}, D=1+lambda(1-z), s=lambda z/D; it equals
\[
 \frac{1-z}{D}+\frac{z}{D^2}
 \frac{\sqrt{(s+\alpha+1)^2-4\alpha}-(s+\alpha-1)}{2s}. \tag{4}
\]
For alpha>1 one also has
\[
 \limsup_{r\to\infty}\mathbb E\int x^{-1}d\mathcal E_n(x)
 \le 1-e^{-2t}+\frac{e^{-2t}}{\alpha-1}. \tag{5}
\]
The bounds (3)–(5) require no unproved positive-time incoherence or row balance; they are inequalities for expected spectral statistics, not an identification of their limit.

**Dimension-uniform late-time square law.** When m=r, let
\[
 H_\lambda(S)=r^{-1}\log\det(I+\lambda S^{-1})-\log(1+\lambda),
 \qquad h_\lambda(x)=\log(1+\lambda/x).
\]
Then H_lambda is a nonnegative supermartingale, and for all deterministic initial arrays and N>=0,
\[
 \mathbb P\left(\sup_{n\ge N}W_1(\mathcal E_n,\delta_1)\ge\epsilon\mid A_0\right)
 \le\frac{8}{h_\lambda''(1)\epsilon^2}\,
 \frac1r\sum_{i=1}^r\log\big(1+bq^N(\lambda_i(S_0)^{-1}-1)\big),\quad
 b=\frac{\lambda}{1+\lambda}. \tag{6}
\]
In particular, for iid Haar square rows and fixed t>=0,
\[
 \limsup_{r\to\infty}\mathbb P\left(\sup_{n\ge \lfloor tM\rfloor}
 W_1(\mathcal E_n,\delta_1)\ge\epsilon\right)
 \le \frac{16\sqrt b}{h_\lambda''(1)\epsilon^2}e^{-t}. \tag{7}
\]
Here \(h_\lambda''(1)=\lambda(2+\lambda)/(1+\lambda)^2\); one may take lambda=1. Thus the square empirical spectrum is uniformly close to delta_1 after ANY diverging multiple of the quadratic clock M, in probability, not merely after the O(M log r) scale used for condition-number convergence. This is a dimension-uniform empirical result, not a condition-number or exact absorption bound.

## 2. Dual coefficient proof of the rectangular inequality

For every x in R^r the exact minimum-norm representation identity is
\[
 x^T R x=\min_{A^T y=x}\|y\|^2,\quad y=ARx. \tag{8}
\]
Indeed y is feasible, and every other feasible coefficient vector differs from y by a vector in ker A^T, orthogonal to y.

For selected indices J, write z=sum_{i in J}y_i u_i. Assume the new rows on J span the same subspace W and have frame operator on W at least I_W. They admit a representation of z of squared coefficient norm at most ||z||^2, by (8) on W applied to that block. Keep all coefficients outside J and use these new coefficients on J. This is feasible for the new global system. Therefore
\[
 x^T R' x\le \|y\|^2-\sum_{i\in J}y_i^2+\|\sum_{i\in J}y_i u_i\|^2
 =x^T R x+\sum_{i\ne j\in J} c_{ij}y_i y_j,\quad c_{ij}=u_i^T u_j. \tag{9}
\]
For independent pair updates the new pair is orthonormal. For parallel/antiparallel skips it is unchanged, with sole frame eigenvalue 2 on its line; hence both satisfy the hypothesis. For a uniform k-subset each ordered distinct pair is included with probability p=k(k-1)/M. Summing its cross terms,
\[
 \sum_{i\ne j}c_{ij} y_i y_j=\|A^Ty\|^2-\|y\|^2=\|x\|^2-x^T R x.
\]
Thus E[R'|A] <= (1-p)R+pI in Loewner order. Iteration gives (1). When m=r all blocks are independent, their new rows are orthonormal (the frame inequality and equal trace force equality on W), and the global representation in (8) is unique. Hence (9) is equality for every x, proving the matrix equality in (1). In the pair case when m=r the process q^{-n}(R_n-I) is a matrix martingale for q>0. All expectations here are finite conditional on the fixed initial array, by the one-step PSD bound and induction.

The uniform target I is optimal: a fixed orthogonal-line state with at least one singleton axis has inverse equal to I along that axis. For r>=3 and arbitrary m>=r, the worst-case pair contraction rate 2/M cannot be uniformly increased with the same target: take a nonorthogonal independent 2-row plane block, and place all remaining rows on mutually orthogonal axes outside that plane, allowing duplicate rows on an outside axis. On the plane the only active updates are its own two ordered pairs, and the square equality holds there; one of its inverse eigenvalues exceeds 1. This disproves any larger universal rate in that direction.

## 3. Exact redundancy loss for nonparallel pair updates

For possible use in a positive-time spectral analysis we record the exact slack in (9). Put B=AR^{1/2}, so B^T B=I_r, and let C be an m-by-(m-r) orthonormal complement, [B C] orthogonal. Denote the transposes of its i-th rows by b_i and d_i respectively. For a nonparallel update with donor i and receiver j, A'=L A, with L identity except row j, which is (e_j-c e_i)^T/sqrt(1-c^2). Direct inversion gives
\[
 (L^TL)^{-1}=I+c(e_i e_j^T+e_j e_i^T)=K.
\]
Since S'=S^{1/2}(B^TK^{-1}B)S^{1/2}, the Schur-complement identity in the [B C] basis gives
\[
 R'=R^{1/2}\{B^TKB-B^TKC(C^TKC)^{-1}C^TKB\}R^{1/2}. \tag{10}
\]
The first term is R+cR(u_i u_j^T+u_j u_i^T)R, exactly the bound in (9). The correction is
\[
 c^2 R^{1/2}(b_i d_j^T+b_j d_i^T)
 [I+c(d_i d_j^T+d_j d_i^T)]^{-1}
 (d_j b_i^T+d_i b_j^T)R^{1/2}\succeq0. \tag{11}
\]
This is zero in the square case. It can be bounded below by replacing the middle inverse by I/(1+|c|) because the largest eigenvalue of K is 1+|c|. Writing ell_i=||b_i||^2 (leverage) and k_ij=b_i dot b_j, the resulting numerator before conjugation by R^{1/2} is
\[
 c^2\{(1-\ell_j)b_i b_i^T+(1-\ell_i)b_j b_j^T-k_{ij}(b_i b_j^T+b_j b_i^T)\}.
\]
It is PSD by its factorization in (11). The correction depends on leverage and cross-correlation, not only on the current eigenvalue law. For skipped pairs (9) has nonnegative slack cR(u_i u_j^T+u_j u_i^T)R=2Ru_i u_i^TR.

## 4. Spectral envelopes

The inverse map is operator convex, hence (E S_n)^{-1} <= E R_n <= X_n and inversion gives the first inequality in (2). The map f_lambda(X)=X(I+lambda X)^{-1}=lambda^{-1}[I-(I+lambda X)^{-1}] is operator concave and operator monotone increasing on PSD matrices. Jensen followed by (1) gives E f_lambda(R_n)<=f_lambda(X_n), the second inequality in (2). Similarly X^p is operator concave and monotone for 0<p<=1, and log X is operator concave and monotone on positive matrices. The latter gives E log det R_n<=log det X_n. These standard operator facts follow for the powers/log from their integral representations by resolvents, or from the usual Loewner–Heinz theorem and operator Jensen.

For an eigenvalue x of S_0 and z=q^n, the eigenvalue of X_n^{-1} is the logistic transform
\[
 L_z(x)=\frac{x}{z+(1-z)x}.
\]
Its inverse resolvent is
\[
 \frac{z+(1-z)x}{\lambda z+[1+\lambda(1-z)]x}
 =\frac{1-z}{D}+\frac{z}{D^2}\frac1{x+s},\quad
 D=1+\lambda(1-z),\ s=\lambda z/D.
\]
When n/M->t and r->infinity, z->e^{-2t}>0. Normalized trace and convergence of the initial empirical law to MP_alpha (as in the earlier persistence proof) give (3), by bounded continuous testing and bounded convergence in expectation. No claim is made about convergence of the random left side. Evaluating the classical MP resolvent gives (4), or derive it from its quadratic equation.

For (5), the expected initial normalized inverse trace for Haar rows tends to 1/(alpha-1) when alpha>1. Here is a direct justification avoiding an unproved inverse-moment exchange. Let H be m-by-r iid N(0,1/r), A=D_0 H with D_0 normalizing rows. For any fixed 0<eta<1, with probability tending exponentially to one, all row norms of H lie between 1-eta and 1+eta, so S_0^{-1}<=(1+eta)^2(H^TH)^{-1}. To control the bad event and the expectation, let T=max_i ||H_i||^2. The deterministic bound S_0^{-1}<=T(H^TH)^{-1} always holds. T->1 in L^2 by Gaussian tails. For m-r proportional to r, the normalized inverse trace of H^TH has bounded second moment: each diagonal of (H^TH)^{-1} is r/Z with Z chi-square_{m-r+1}, by Schur complement conditioning on the other columns. Jensen for the square of the average and the chi-square inverse moments give E[(tr(H^TH)^{-1}/r)^2]<=r^2/[(m-r-1)(m-r-3)]. Its expectation is r/(m-r-1). The analogous lower bound with min_i row norms squared and Cauchy–Schwarz gives convergence of E tr S_0^{-1}/r to 1/(alpha-1). Taking trace in (1) proves (5). In particular the expected fraction of eigenvalues <=epsilon is O_alpha(epsilon), uniformly for all n and sufficiently large r at any fixed aspect alpha>1. This is a global hard-edge bound, not a law for the upper spectrum.

## 5. Square regularized log-inverse supermartingale

Now m=r and tr S=r. The convex function h_lambda(x)=log(1+lambda/x) on x>0 satisfies h_lambda''(x)=lambda(2x+lambda)/[x^2(x+lambda)^2]>0, so H_lambda>=0 by Jensen. Conditional on the present frame, the operator concavity of log and (1) for one step give
\[
 \mathbb E[H_\lambda(S')|A]\le r^{-1}\sum_i
 \log(1+\lambda[q/x_i+(1-q)])-\log(1+\lambda),
\]
where x_i are present eigenvalues. By scalar concavity of log the difference between each summand and h_lambda(x_i) is at most
\[
 \lambda(1-q)\frac{1-1/x_i}{1+\lambda/x_i}
 =\lambda(1-q)\frac{x_i-1}{x_i+\lambda}.
\]
The function (x-1)/(x+lambda) is concave in x and is zero at x=1. Since mean x_i=1, their average is <=0. This proves the nonnegative supermartingale assertion.

A deterministic bound controls W1. On 0<x<=1 the second derivative h_lambda''(x) is at least h_lambda''(1) (differentiate or write h_lambda''=x^{-2}-(x+lambda)^{-2}, which is decreasing). Convexity gives nonnegative tangent deficit for x>=1 as well. Since the trace is fixed, the average tangent deficit is H_lambda. Hence
\[
 H_\lambda(S)\ge \tfrac12 h_\lambda''(1)\int(1-x)_+^2d\mathcal E(x)
 \ge \tfrac18 h_\lambda''(1)W_1(\mathcal E,\delta_1)^2,
\]
because W1=2 int(1-x)_+ by mean one and Cauchy–Schwarz. The maximal inequality for a nonnegative supermartingale, starting at N and then taking the increasing limit of finite horizons, gives a tail bound by 8 E H_lambda(S_N)/(h_lambda''(1)epsilon^2). Applying operator log Jensen and (1) over N steps yields exactly the right side of (6).

## 6. Uniform square MP consequence

For iid Haar square rows the normalized initial log determinant has expectation
\[
 r^{-1}\mathbb E\log\det S_0
 =r^{-1}\sum_{d=1}^r [\psi(d/2)-\psi(r/2)]\longrightarrow -1.
\]
Indeed successive Gram–Schmidt squared residual lengths of independent Haar rows have beta(d/2,(r-d)/2) laws (d=r is identically 1), and the determinant is their product. The log-beta mean is the displayed digamma difference, from differentiating the beta integral. Use psi(x)=log x+O(1/x) for x>=1/2 and Stirling's formula to obtain the limit. The square MP law has log integral -1 (substitute x=4 sin^2 theta and use the beta integral). Its positive log part is integrable; for every empirical law the positive log tail beyond L is uniformly bounded by sup_{x>L}(log x)/x because the mean is one. Weak convergence therefore gives convergence of the expected positive log integral. Together with the determinant expectation this proves convergence of the expected negative log integral to the MP value; truncating the negative log at any fixed level and passing to the limit then proves uniform integrability at zero in the expected empirical measures. Consequently expected spectral integrals of every continuous function bounded by a constant plus log^-(x) converge to their MP integrals, if the function is bounded on [1,infinity).

Apply this to the logarithm on the right of (6), with N=floor(tM), z=q^N->e^{-2t}. For fixed finite t this parameter is bounded away from zero, and the logarithm is uniformly bounded in absolute value by C+log^-(x), so the same truncation argument applies. Its MP integral is nonnegative by the preceding Jensen bound. On x>=1 its integrand is nonpositive. On 0<x<1,
\[
 \log(1+b z(1/x-1))\le\log(1+bz/x).
\]
The square MP density is sqrt(4-x)/(2pi sqrt(x))<=1/(pi sqrt(x)), so the integral is at most
\[
 \frac1\pi\int_0^\infty x^{-1/2}\log(1+bz/x)dx=2\sqrt{bz}.
\]
For the last equality differentiate the integral in bz>0, use int x^{-1/2}/(x+a) dx=pi/sqrt(a), and integrate from zero (or use scaling and integration by parts). This proves (7). For any sequence t_r->infinity, the supremum over n>=floor(t_r M) is bounded by the supremum starting at floor(tM) for each fixed t, eventually; take limsup in r and then t->infinity to get convergence in probability to zero.

This is not a statement that the condition number is close to one at constant macroscopic time. A vanishing fraction of very small or large eigenvalues may remain. It is a uniform-in-future empirical spectral law, distinct from finite-dimensional absorption and from the known unregularized inverse-trace/condition-number result.

## 7. Exact diagnostics and remaining scope

The rational checker in ../sims/inverse_frame_agent15.py tests (9) and the global matrix inequality exactly using all principal minors, with rational unit rows from stereographic coordinates and explicit parallel/antiparallel skips. Seed 151204, ranks 2,3,4, m=r,...,r+3: PASS 95 full-rank rational frames, 1694 ordered-pair PSD inequalities, 158 exact square equalities, 92 parallel skips. The proof does not depend on these tests.

The scalar square trace equality is already in Detherage–Shah 2505.02023v4 Theorem 4.3; see Remark 6 for its application to the Kaczmarz Kac walk. Their earlier 2411.16101v2 analyzes determinant monotonicity and condition-number convergence. The scoped comparison does not locate the above redundant-row variational inequality or the regularized log-inverse dimension-uniform empirical bound in those source passages; definitive priority remains pending. The main open obligation is still the exact positive-time evolving law for fixed aspect alpha>=1, particularly alpha>1 and terminal multiplicity distribution. The present results furnish rigorous all-time one-sided constraints independent of the shrinking-window incoherence estimates; they do not justify substituting the logistic transform as the actual empirical spectral evolution.
