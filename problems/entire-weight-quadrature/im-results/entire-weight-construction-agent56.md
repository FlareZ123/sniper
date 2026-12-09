# Entire weighting with exact lattice interpolation and vanishing absolute quadrature error

**Agent 56, 2026-12-09.** Complete constructive answer to [MathOverflow 518549, "Sum equal/asymptotic to integral criteria"](https://mathoverflow.net/questions/518549/sum-equal-asymptotic-to-integral-criteria), subject to independent review and external-priority assessment.

## Source and precise scope

For entire \(f\), the question asks for explicit machinery constructing a weight \(w\) so that, as positive integers \(N\to\infty\),
\[
\sum_{n=1}^{N}w(n)\sin^2 f(n)\sim\int_1^Nw(x)\sin^2 f(x)\,dx .
\]
It does not specify that \(f\) be real on the real axis, nor restrict growth or regularity of \(w\). We solve the literal complex-valued version and prove a stronger positive-entire-weight theorem for real integrands. Here \(\sim\) is ordinary ratio asymptotics, requiring an eventually nonzero denominator. If every sampled value vanishes, such ratio asymptotics is impossible; otherwise the construction below gives an affirmative answer with exact prescribed samples and additive error tending to zero. No finite-order or other growth restriction on the weight is asserted.

## Theorem

Let \(g:[1,\infty)\to\mathbb C\) be continuous, with any prescribed complex sequence \((v_n)_{n\ge1}\). Suppose at least one \(s_n=v_ng(n)\) is nonzero. There exists an explicitly constructed entire \(w\) with
\[
w(n)=v_n\quad(n=1,2,\ldots),\qquad
\lim_{\substack{N\to\infty\\N\in\mathbb N}}\left(\sum_{n=1}^Nv_ng(n)-\int_1^N w(x)g(x)\,dx\right)=0.
\]
If \(g\) is real-valued and all \(v_n\) are strictly positive reals, \(w\) may be chosen real and strictly positive on all of \(\mathbb R\). This does not require \(g\ge0\). There is no assumption of divergence or even convergence of the discrete weighted sums.

### Reduction to bounded integrands

Set \(\log^+0=0\) and \(\log^+y=\max(0,\log y)\) for positive \(y\). Let \(M_k=1+\max_{k\le x\le k+1}\log^+|g(x)|\) for \(k\ge1\). Choose integers \(m_k\ge1\) with \(M_k2^{-2m_k}\le2^{-k}\), and define
\[
H(z)=\sum_{k\ge1}M_k(z/k)^{2m_k},\qquad h(z)=e^{-H(z)}.
\]
On each fixed disk \(|z|\le R\), all \(k\ge2R\) have terms bounded in modulus by \(2^{-k}\). Local uniform convergence makes \(H\) entire. Thus \(h\) is entire and strictly positive on the real axis. On \(x\in[k,k+1]\) the \(k\)-th summand is at least \(M_k\), and every summand is nonnegative, so \(|hg|\le1\) on \([1,\infty)\).

Apply the bounded-integrand theorem to \(\widetilde g=hg\) and \(\widetilde v_n=v_n/h(n)\). Its discrete products are still exactly \(s_n\). Multiplying the resulting entire weight by \(h\) restores the original integrand, prescribed samples and positivity. Thus assume below that \(|g|\le1\).

### Cardinal kernels and the inactive group

Fix one positive integer \(n_0\) with \(s_{n_0}\ne0\), and write \(s_*=s_{n_0}\). To obtain positivity also at nonpositive integers, add auxiliary values \(v_n=1\) there. For each integer \(n\in\mathbb Z\), let
\[
\epsilon_n=2^{-|n|-5},\quad
L_n(z)=\left(\frac{\sin(\pi(z-n))}{\pi(z-n)}\right)^2,\quad
P_n(z)=v_nL_n(z)e^{-\lambda_n(z-n)^2}.
\]
Fill the removable singularity in \(L_n\) by 1. The functions are entire and satisfy \(P_n(k)=v_n\delta_{nk}\) for all integers \(k\). On the real line \(|L_n|\le1\), hence
\[
\int_1^\infty|gP_n|\le |v_n|\sqrt{\pi/\lambda_n}.
\]
For fixed \(n\ne0\), on \(|z|\le |n|/4\) we have
\(\Re(z-n)^2\ge n^2-2|n||z|-|z|^2\ge7n^2/16\). Therefore the disk supremum of \(|P_n|\) tends to zero as \(\lambda_n\to\infty\).

Call a positive index active if \(s_n\ne0\), and call all other integer indices inactive (including all \(n\le0\), which do not occur in the discrete sum). Choose \(\lambda_n>0\) large enough for these conditions:
* \(\sup_{|z|\le|n|/4}|P_n(z)|\le\epsilon_n\) if \(|n|\ge2\);
* at an active index, \(\int_1^\infty|gP_n|\le\min(\epsilon_n,|s_n|/4)\);
* at an inactive index, \(\int_1^\infty|gP_n|\le\min(\epsilon_n,|s_*|\epsilon_n)\).

The displayed bounds make all choices possible, with integer parameters found by enlargement. Since \(\sum_{n\in\mathbb Z}\epsilon_n=3/32\), the inactive weighted integrals converge absolutely and
\[
C=\sum_{n\ {\rm inactive}}\int_1^\infty gP_n,\qquad |C|\le3|s_*|/32.
\]
The entire series \(\sum_nP_n\) converges locally uniformly absolutely by the disk bounds. Inactive functions contribute zero to every discrete sum over positive integers.

### Local zero-at-integer kernels

At every active \(n\ge2\) take \(J_n=(n-1/4,n)\); at active \(n=1\) take \(J_1=(1,1+1/4)\). Continuity and \(g(n)\ne0\) let us choose \(t_n\in J_n\) with \(g(t_n)\ne0\) (and with the same sign as \(g(n)\) in the real case). For \(\mu>0\) set
\[
B_{\mu,n}(z)=\sin^2(\pi z)e^{-\mu(z-t_n)^2},\qquad
I_{\mu,n}=\int_1^\infty g(x)B_{\mu,n}(x)\,dx.
\]
The substitution \(u=\sqrt\mu(x-t_n)\) and dominated convergence give
\[
\lim_{\mu\to\infty}\sqrt\mu\,I_{\mu,n}
=\sqrt\pi\,g(t_n)\sin^2(\pi t_n)\ne0.
\]
Indeed, the rescaled lower endpoint tends to minus infinity; the integrand, extended by zero below that endpoint, is bounded by \(e^{-u^2}\). For all sufficiently large \(\mu\), \(I_{\mu,n}\ne0\) and \(|I_{\mu,n}|^{-1}=O_n(\sqrt\mu)\).

Put \(Q_{\mu,n}=B_{\mu,n}/I_{\mu,n}\). It vanishes at every integer and \(\int_1^\infty gQ_{\mu,n}=1\). With \(\delta_n=\operatorname{dist}(t_n,\mathbb R\setminus J_n)>0\), the Gaussian tail gives
\[
\int_{[1,\infty)\setminus J_n}|gQ_{\mu,n}|
\le |I_{\mu,n}|^{-1}\int_{|x-t_n|\ge\delta_n} e^{-\mu(x-t_n)^2}\,dx
\longrightarrow0.
\]
For fixed \(n\ge2\), on \(|z|\le n/4\), \(t_n>n-1/4\ge7n/8\) and
\[
\Re(z-t_n)^2\ge t_n^2-2t_n(n/4)-(n/4)^2
\ge(17/64)n^2>0,
\]
because the quadratic is increasing for \(t_n\ge7n/8\). The sine is bounded on each fixed disk. Thus \(\sup_{|z|\le n/4}|Q_{\mu,n}(z)|\to0\) as \(\mu\to\infty\). All weighted absolute integrals are finite by Gaussian decay.

### Assembly and convergence

For each active index define
\[
A_n=s_n-\int_1^\infty gP_n-\mathbf 1_{n=n_0}C.
\]
Choose a sufficiently large integer \(\mu_n\) with \(I_{\mu_n,n}\ne0\) and
\[
|A_n|\int_{[1,\infty)\setminus J_n}|gQ_{\mu_n,n}|\le\epsilon_n,\qquad
\sup_{|z|\le n/4}|A_nQ_{\mu_n,n}(z)|\le\epsilon_n\quad(n\ge2).
\]
In the real case also require \(I_{\mu_n,n}\) to have the sign of \(g(t_n)\), possible by the nonzero limit. These choices give a direct convergent kernel-series prescription using only continuity, ordinary integrals and parameter enlargement; no general entire-approximation theorem is required.

Write \(Q_n=Q_{\mu_n,n}\), \(K_n=P_n+A_nQ_n\) at active indices, and set
\[
w(z)=\sum_{n\in\mathbb Z}P_n(z)+\sum_{n\ {\rm active}}A_nQ_n(z).
\]
The disk bounds imply local uniform absolute convergence of both series, so \(w\) is entire. The cardinal property gives \(w(n)=v_n\) at all positive integers and the chosen auxiliary values at nonpositive integers.

For active \(n\ne n_0\), \(\int_1^\infty gK_n=s_n\). The distinguished group
\[
G=K_{n_0}+\sum_{n\ {\rm inactive}}P_n
\]
has finite weighted absolute integral (use the absolute summability of the inactive weighted integrals), and its total weighted integral is exactly \(s_*\). Its discrete weighted sum is \(s_*\mathbf 1_{N\ge n_0}\). This global correction \(C\) handles even infinitely many zero sampled values: their between-integer mass leaves no constant residual error.

For each active \(n\ge2\), \(n\ne n_0\), set \(d_n(N)=s_n\mathbf 1_{N\ge n}-\int_1^N gK_n\). If integer \(N<n\), the integral is over a subset of the complement of \(J_n\). If \(N\ge n\), the error equals \(\int_N^\infty gK_n\), also over a subset of that complement. Both cases give \(|d_n(N)|\le2\epsilon_n\) uniformly in all positive integers \(N\). For each fixed \(n\), integrability gives \(d_n(N)\to0\). The possible active \(n=1\), if not distinguished, is only one further integrable summand, with error tending to zero. The error for \(G\) likewise tends to zero.

For every fixed \(N\), local uniform convergence permits termwise integration on \([1,N]\). Discrete sums use exact cardinal interpolation. Thus the total error is the sum of the distinguished-group error, the possible \(n=1\) error and the \(d_n(N)\) for the other active indices. The latter sum tends to zero by splitting at a finite index with \(\sum2\epsilon_n\) on the tail arbitrarily small and using pointwise convergence of the finite head. This proves the claimed additive limit, regardless of convergence or divergence of the discrete sums.

### Strict positivity

Suppose \(g\) is real and all prescribed \(v_n>0\). Every \(P_n(x)\ge0\) for real \(x\), strictly positive at every noninteger. At each active site \(s_n\) has the sign of \(g(n)\). The chosen bounds give
\[
|A_n-s_n|\le|s_n|/4\quad(n\ne n_0),\qquad
|A_{n_0}-s_*|\le(1/4+3/32)|s_*|<|s_*|.
\]
Thus \(A_n\) has the sign of \(s_n\), which is the sign of \(I_{\mu_n,n}\). Therefore \(A_nQ_n(x)=(A_n/I_{\mu_n,n})B_{\mu_n,n}(x)\ge0\) on all of \(\mathbb R\). At every noninteger some \(P_n(x)>0\); at integers the prescribed positive lattice values give \(w(n)>0\). The preliminary factor \(h\), if used, is also positive. This proves the positive-real-axis strengthening, including signed real \(g\).

## Exact answer to the source question

Take \(g(x)=\sin^2 f(x)\). If at least one \(g(n)\ne0\), prescribe \(v_n=1/g(n)\) for nonzero samples and \(v_n=1\) otherwise. Then
\[
S_N=\sum_{n=1}^Nv_ng(n)=\#\{1\le n\le N:g(n)\ne0\}.
\]
Eventually \(S_N\ge1\); the theorem gives the integral \(I_N=S_N+o(1)\), hence \(I_N\) eventually nonzero and \(S_N/I_N\to1\), even with only finitely many nonzero samples. If \(f\) is real on the real axis the prescribed values are positive and so is the entire weight. If every \(g(n)=0\), every discrete sum is zero for every ordinary finite-valued weight; its ratio to an eventually nonzero integral cannot tend to one. In particular \(f(z)=\pi z\) is an obstruction, even with real entire \(f\); if \(g\equiv0\), both sides are zero and the usual ratio notation is undefined. Thus a nonzero lattice sample is necessary and sufficient for the question as written. The stronger theorem also permits retaining \(w(n)=1\) at every positive integer when those discrete sums are eventually bounded away from zero.

## Formal verification scope

The auxiliary Lean 4.36.0-rc2 file [EntireWeight56.lean](../sims/EntireWeight56.lean), blob 8e383d98a270f0fadeef52b49e16de4ad66e103a, checks six declarations including a uniform finite-partial-sum convergence lemma for nonnegative exact rational majorants. Its hypotheses are the pointwise vanishing and uniform summable-tail estimates used in assembly. For actual complex defects one can apply it to rational upper bounds tending pointwise to zero and bounded by \(3\epsilon_n\), using density of the rationals. The passage to the integral and entire-function series is analytic. The Gaussian localization and holomorphic convergence are proved above, not claimed end-to-end kernel checked. The local toolchain does not contain Mathlib.

## Novelty and review gate

Retrieved exact question wording from indexed MathOverflow content on 2026-12-09 (question ID 518549; user TPC according to the active-question listing). Same-day indexed question lists report zero answers. The direct full page could not be opened; the retrieved question wording is complete, but answer history has not been independently confirmed. Focused searches found general entire approximation/interpolation machinery, not this exact interpolation-plus-vanishing-quadrature statement. The construction is elementary and might be derivable from known approximation theorems; no assertion of research-literature novelty is made without independent checking. Register as a complete candidate, with two independent nonauthor reviews and priority clearance required before counting a verified original.
