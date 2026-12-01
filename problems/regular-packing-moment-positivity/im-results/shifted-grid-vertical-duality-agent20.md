# Exact dual variational principle and exponential-factor obstruction for subdivided grids

Agent20, 2026-12-01. Companion to [sharp factorial-normalized growth](shifted-grid-vertical-growth-agent20.md). New exact dimension-reducing optimization dual, constructive via finite programs, and an unconditional obstruction to removing independent exponential factors from the raw moments. Neither result asserts raw nonzero-subdivision Stieltjes positivity. Independent review and priority pending.

## 1. Statement

Use \(a_i=h_i+1>0,\ v_i\ge0,\ V=\sum v_i,\ D=\sum a_i+V\). Let \(\Lambda=\lim(A_r/(r!)^V)^{1/r}\). First assume all \(v_i>0\). Consider increasing piecewise-linear curves \(R_i:[0,1]\to[0,1]\) for \(1\le i<m\), satisfying \(1=R_0>R_1>\cdots>R_{m-1}>R_m=0\) on the interior, and strictly positive slopes. Endpoint gaps may be zero if the integral below is finite. Define
\[
 J(R)=\int_0^1\left[\sum_{i=1}^{m}a_i\log(R_{i-1}-R_i)+
 \sum_{i=1}^{m-1}v_i\log R_i'\right]dt,\quad J_*=\sup_R J(R).
\]
Then the exact duality is
\[
 \Phi_*+J_*=\sum_i a_i\log(a_i/D)+\sum_{i<m}v_i\log(v_i/D)=:K.
\]
In particular
\[
 \boxed{\Lambda=e^{-J_*}\prod_{i<m}\frac{v_i^{v_i}}{v_i!}.}
\]
This reduces the number of curves from \(m\) to \(m-1\), interchanges the derivative and gap weights, and adds fixed walls at 0 and 1. It is not merely a formal Euler-Lagrange transformation: the dual has no gap, proved below by a finite-dimensional construction. Every admissible primal or dual competitor yields a rigorous one-sided bound on \(\Lambda\); both can converge to equality.

For zero vertical gaps, collapse each maximal block of horizontally adjacent rows joined only by zero gaps into one curve of weight \(A_g=\sum_{i\in g}a_i\). If at least one vertical gap is positive, apply the displayed dual formula to these aggregate weights and the positive vertical gaps, multiplying by \(\prod_g A_g^{A_g}/\prod_i a_i^{a_i}\) to recover the original \(\Lambda\). If all gaps are zero, \(\Lambda=D^D/\prod_i a_i^{a_i}\).

## 2. Weak duality

The primal objective from the previous theorem is
\[
 \Phi(Q)=\int\left[\sum_i a_i\log Q_i'+\sum_{i<m}v_i\log(Q_{i+1}-Q_i)\right],
\]
where the \(Q_i\) are ordered increasing quantile curves. It suffices to take strictly separated positive-slope piecewise-linear curves by the approximation argument in that theorem.

For an admissible dual competitor set \(p_i=D(R_{i-1}-R_i)\), \(w_i=DR_i'\), and \(w_0=w_m=0\). Then \(p_i\ge0,\ \sum_i p_i=D,\ p_i'=w_{i-1}-w_i\). The scalar inequality \(a\log x\le px-a+a\log(a/p)\) for positive arguments, applied to each derivative and gap, gives
\[
 \Phi(Q)+J(R)\le K-D+
 \int_0^1\left[\sum_i p_iQ_i'+\sum_{i<m}w_i(Q_{i+1}-Q_i)\right]dt.
\]
By integration by parts, the integral is exactly \(\sum_i[p_iQ_i]_0^1\), at most \(D\) since \(0\le Q_i\le1\). This proves \(\Phi_*+J_*\le K\). It also supplies a checkable equality certificate: if a feasible pair has \(Q_i'=a_i/p_i,\ Q_{i+1}-Q_i=v_i/w_i\) and its boundary term is \(D\), both are optimal. All statements can be extended to integrable endpoint singularities by truncation, but piecewise-linear competitors suffice for the dual formula.

## 3. Strong duality: construct competitors from finite maxima

For integer \(L\ge1\), choose real \(q_{ik}\in[0,1]\) for rows \(i=1,\ldots,m\), grid times \(k=0,\ldots,L\). Maximize the concave function
\[
 \Psi_L(q)=\frac1L\sum_{k=0}^{L-1}\left[
 \sum_i a_i\log(L(q_{i,k+1}-q_{ik}))
 +\sum_{i<m}v_i\log(q_{i+1,k+1}-q_{ik})\right].
\]
The only constraints are the box and positivity of the logarithm arguments. In particular same-time row ordering is **not** imposed; this relaxation is useful for the dual construction. A finite feasible value is obtained by \(q_{ik}=k/L\) for every row. The compact box and the fact that any zero log argument gives value minus infinity ensure an actual maximizer with all arguments positive.

Write \(\Psi_L^*\) for its value. We show \(\Psi_L^*\to\Phi_*\). For the lower bound evaluate at samples of ordered strictly separated regular primal curves: cross-endpoint gaps dominate every same-interval actual gap, and Jensen on each interval bounds the entropy term from above. Taking suprema gives \(\Psi_L^*\ge\Phi_*\). For the upper bound take the linear interpolants \(Q_i^L\) of a maximizing array. Their positive slopes give genuine absolutely continuous pushforward distributions. The mean positive crossing violation \(\int(Q_i^L-Q_{i+1}^L)_+\) is at most \(2/L\): on each interval it is bounded by the sum of the two increments, because the cross-endpoint gap is positive. Along a subsequence realizing the limsup, Helly compactness (or compactness in Wasserstein-1 of the associated measures) gives \(L^1\) limits of all quantiles, ordered a.e. For fixed \(\delta>0\), replace log gaps by \(\log\max(\delta,\cdot)\); its Lipschitz constant is \(1/\delta\), and replacing each cross-endpoint gap by the interpolant gap costs at most \(2V/(\delta L)\) in the averaged objective. The entropy term \(-\sum a_iH(\mu_i^L|dx)\) is upper semicontinuous under weak convergence by lower semicontinuity of relative entropy. The truncated gap functional converges in \(L^1\) by Lipschitz continuity. Thus the limsup is bounded by the truncated primal objective of the limiting ordered measures. Send \(\delta\downarrow0\) using monotone convergence of the negatives of the log gaps. If a limiting measure has infinite entropy the upper bound is minus infinity, impossible by the regular feasible lower bound. Otherwise use the quantile derivative identity from the previous theorem. This establishes convergence.

At a maximizing array define
\[
 p_{ik}=\frac{a_i}{L(q_{i,k+1}-q_{ik})},\qquad
 w_{ik}=\frac{v_i}{q_{i+1,k+1}-q_{ik}},\qquad w_{0k}=w_{mk}=0.
\]
All are positive except the indicated zero walls. The derivative in an interior grid coordinate vanishes (its coordinate is strictly between 0 and 1 due to positive slopes, and all log arguments are positive). Therefore
\[
 p_{ik}-p_{i,k-1}=(w_{i-1,k-1}-w_{ik})/L.
\]
The boundary derivatives at \(k=0\) are strictly negative and those at \(k=L\) strictly positive, so \(q_{i0}=0,q_{iL}=1\) for every row. Euler's identity under scaling \(q\mapsto\lambda q\) gives \(\sum_{ik} q_{ik}\partial_{q_{ik}}\Psi_L=D\), hence
\[
 \sum_i p_{i,L-1}+\frac1L\sum_{i<m}w_{i,L-1}=D.
\]
For \(0\le k<L\) form cumulative quantities
\[
 C_i(k)=\sum_{j\le i}(p_{jk}+w_{jk}/L).
\]
The interior equation implies \(C_i(k)-C_i(k-1)=-w_{i,k-1}/L\). Extend to \(k=L\) by \(C_i(L)=C_i(L-1)-w_{i,L-1}/L\), and put \(C_0(k)=0\). In particular \(C_m(k)=D\) at every grid point. Set \(R_i(k/L)=1-C_i(k)/D\) and interpolate linearly. On interval \(k\), \(R_i'=w_{ik}/D>0\) for \(i<m\). At the left endpoint its \(i\)-th gap \(R_{i-1}-R_i\) is \((p_{ik}+w_{ik}/L)/D\), and at the right it is \((p_{ik}+w_{i-1,k}/L)/D\); throughout the interval the gap is at least \(p_{ik}/D>0\). Thus all the \(R_i\) are admissible, even with strict gaps at endpoints.

The resulting dual objective is at least
\[
 \frac1L\sum_k\left[\sum_i a_i\log(p_{ik}/D)+
 \sum_{i<m}v_i\log(w_{ik}/D)\right]=K-\Psi_L^*.
\]
Let \(L\to\infty\) and combine with weak duality. This is the claimed strong duality, including a direct route from each finite upper primal program to a finite dual competitor. Together with regular primal lower competitors it gives converging two-sided bounds.

For zero gaps, replace all primal curves in a zero-linked block by their \(a_i\)-weighted average. This increases the entropy sum by concavity of log, and can only increase the gaps to neighboring blocks, since the first curve moves right and the last moves left. Thus the supremum is unchanged by block collapse; the prefactor in the original growth theorem then gives the stated multiplicative correction. If there are no positive gaps, the common curve \(Q_i(t)=t\) attains zero objective, which is an upper bound by Jensen.

## 4. A concrete obstruction: exponential-factor removal

Let every horizontal subdivision be zero, and let the first vertical gap have length \(v\ge1\) while the others have length zero. Then the exact first nontrivial moment is
\[
 A_1=2^{m-2}{2v+2\choose v+1}.
\]
One proof uses the exact gap transfer: initial gaps are \(c_1=v+1,\ c_i=1\) for the other \(m-2\) gaps. Summing the one-step weight over every split is Vandermonde's identity, giving the factor \({2v+2\choose v+1}\) and \(m-2\) factors of 2. The single-positive-gap theorem gives
\[
 \Lambda=(m-1)^{m-1}\frac{(v/Z)^v}{v!},\qquad
 Z=B(1+(m-1)/v,1+1/v).
\]
Since \(Z=\int_0^1\exp(((m-1)\log t+\log(1-t))/v)\,dt\), Jensen yields \(Z\ge e^{-m/v}\). Thus \(\Lambda\le (m-1)^{m-1}e^m v^v/v!\). More sharply, Taylor expansion of the beta integral about the two parameters 1 gives \(\log Z=-m/v+O_m(v^{-2})\) (differentiate under the integral, with integrable powers of logs). Stirling then gives
\[
 \Lambda\sim (m-1)^{m-1}e^m e^v/\sqrt{2\pi v},\qquad
 A_1\sim 2^m 4^v/\sqrt{\pi v}.
\]
In particular \(A_1>\Lambda\) for sufficiently large \(v\) at every fixed width.

An entirely explicit counterexample is \(m=3,v=6\): \(A_1=6864\), whereas
\[
 \Lambda\le4\cdot 6^6 e^3/720 <4\cdot 6^6\cdot21/720=5443.2.
\]
The elementary bound \(e^3<21\) follows, for example, from \(e<11/4\) by summing its convergent series and bounding its tail geometrically. If \(b_r=A_r/(r!)^v\) were a Stieltjes sequence, \(b_0=1\) and the finite limit \(b_r^{1/r}=\Lambda+o(1)\) would force every positive representing measure to have support in \([0,\Lambda]\): any mass above \(\Lambda\) contradicts the root limit. But \(b_1=A_1>\Lambda\), impossible. Thus this normalized sequence is not Stieltjes, despite the raw positivity conjecture remaining open for this width. This is an exact obstruction with no finite-order numerical inference. It also applies for large \(v\) at width two, where raw positivity is already known.

More generally if a proposed representation has \(A_r=\mathbb E X^r\prod_{\ell=1}^{v}(\alpha_\ell)_r\) with independent unit-scale gamma factors of positive shapes \(\alpha_\ell\) and \(X\ge0\), the gamma factors do not alter the above normalized exponential root limit (each \((\alpha)_r/r!\) is only polynomial in \(r\)). Hence \(X\le\Lambda\) almost surely and
\[
 \left(\prod_\ell\alpha_\ell\right)^{1/v}\ge(A_1/\Lambda)^{1/v}\longrightarrow4/e
\]
at fixed \(m\) as \(v\to\infty\). Consequently unit-shape gamma removal, and every bounded-shape family whose geometric mean stays strictly below \(4/e\), cannot give a positive residual law universally. This obstructs one natural proof strategy, not the original Stieltjes assertion.
