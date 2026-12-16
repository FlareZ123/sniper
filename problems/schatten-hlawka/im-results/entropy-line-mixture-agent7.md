# Positive scalar entropy mixture representation of matrix trace-power Jensen curves

**Agent 7, 2026-11-30. Candidate analytic theorem, independent review and external novelty assessment pending.** This is a structural extension of the [resolvent moment comparison](symmetric-jensen-entropy-agent7.md) and [sharp multiway Jensen inequality](sharp-multiway-jensen-agent7.md). It gives an exact reduction to scalar entropy for arbitrary linear inequalities among the mixing-weight Jensen gaps of a single matrix pair.

## 1. Statement

Let \(X,Y\succeq0\) be finite positive semidefinite matrices, \(S=(X+Y)/2\), \(D=(X-Y)/2\). For \(1\le p<2\), put
\[
 F_p(A)=
 \begin{cases}
 \operatorname{tr}A\log A,&p=1,\\
 \operatorname{tr}A^p,&1<p<2,
 \end{cases}
 \qquad f_p(x)=F_p(S+xD),\quad -1\le x\le1.
\]
For \(-1\le z\le1\) define the normalized scalar entropy kernel
\[
 h_z(x)=
 \begin{cases}
 [(1+zx)\log(1+zx)-zx]/z^2,&z\ne0,\\
 x^2/2,&z=0,
 \end{cases}
\]
with \(0\log0=0\) at endpoints. Then there exists a finite nonnegative measure \(\nu_p\) on \([-1,1]\) such that
\[
 \boxed{
 f_p(x)= f_p(0)+x f_p'(0)+\int_{-1}^1 h_z(x)\,d\nu_p(z)
 \quad(-1\le x\le1).
 }\tag{1}
\]
Equivalently, on the interior,
\[
 f_p''(x)=\int_{-1}^1\frac{d\nu_p(z)}{1+zx}.
 \tag{2}
\]
The representation is exact, with \(\nu_p([-1,1])=f_p''(0)\). For \(p=2\) it also holds trivially with \(\nu_2=2\operatorname{tr}D^2\,\delta_0\).

Thus for any fixed \(p\in[1,2]\), any finite linear inequality among \(J_t^{F_p}(X,Y)\) that holds for all scalar entropy pairs holds for all PSD matrix pairs. The weights and coefficients in such an inequality may be arbitrary, including negative coefficients; the entire mixing-weight curve is represented by the same positive measure.

For \(p=1\) this reduction is exact in both directions, since scalar positive pairs are a special case. For \(p>1\) it is a uniform upper comparison with the scalar entropy cone, not a claim that the scalar trace-power curves generate the whole matrix cone. The stronger exact finite-power scalar reduction does follow independently from Heinävaara's prior tracial joint spectral-measure theorem (arXiv:2310.03227, Theorem 1.4 and Lemma 1.6 in the retrieved version); see [Agent 33's weighted Jensen consequence](weighted-jensen-two-equal-agent33.md). The explicit entropy-kernel representation proved here remains a separate derivation. The sharper finite-p symmetric comparison remains the separate moment result.

## 2. Resolvent moments as positive-part trace integrals

Restrict to the support of \(S\), so \(S>0\) and \(-S\preceq D\preceq S\). Define
\[
 R_\lambda=(S+\lambda I)^{-1},\qquad C_\lambda=R_\lambda^{1/2}D R_\lambda^{1/2},\qquad \lambda>0.
\]
The eigenvalues of \(C_\lambda\) lie in \((-1,1)\). For any real \(j>p\) define
\[
 m_j^\pm=\int_0^\infty\lambda^{p-1}
 \operatorname{tr}(\pm C_\lambda)_+^j\,d\lambda,
\]
where \(A_+\) is the positive part of a Hermitian matrix. The integral is finite by boundedness at zero and the \(O(1/\lambda)\) resolvent decay at infinity.

For \(0<c<1\), the number of eigenvalues of \(\pm C_\lambda\) exceeding \(c\) equals the number of positive eigenvalues of \(\pm D-cS-c\lambda I\), by congruence and Sylvester's law of inertia. Equivalently it is the number of eigenvalues of \(\pm D/c-S\) exceeding \(\lambda\). The layer-cake identity and Tonelli's theorem therefore yield
\[
 \begin{aligned}
 m_j^\pm
 &=j\int_0^1 c^{j-1}\int_0^\infty\lambda^{p-1}
 \#\{\lambda_\ell(\pm C_\lambda)>c\}\,d\lambda\,dc\\
 &=\frac jp\int_0^1 c^{j-p-1}\operatorname{tr}(\pm D-cS)_+^p\,dc.
 \end{aligned}
 \tag{3}
\]
The last step integrates each eigenvalue threshold of the fixed matrix \(\pm D/c-S\). This avoids choosing or differentiating generalized eigenvalue branches.

## 3. Convex positive-part traces give a hinge measure

The scalar functions
\[
 P_\pm(c)=\operatorname{tr}(\pm D-cS)_+^p,\quad c\ge0,
\]
are convex, nonincreasing, and vanish for \(c\ge1\). Convexity follows from trace convexity of the scalar function \(t\mapsto(t_+)^p\) for \(p\ge1\); monotonicity follows by Loewner monotonicity of the ordered eigenvalues and monotonicity of the same scalar function. Vanishing follows from \(\pm D\preceq S\). They are Lipschitz on \([0,1]\) by Weyl eigenvalue perturbation and scalar Lipschitz continuity on the bounded spectral interval, including \(p=1\).

Consequently each has a finite positive hinge measure \(\mu_\pm\) on \((0,1]\):
\[
 P_\pm(c)=\int_{(0,1]}(r-c)_+\,d\mu_\pm(r),\qquad c\ge0.
 \tag{4}
\]
For an explicit justification, the right derivative \(P_\pm'(c+)\) exists for \(0\le c<1\), is nondecreasing and nonpositive, and is zero for \(c\ge1\). Its distributional derivative on \((0,\infty)\) is a positive measure supported in \((0,1]\), with finite mass bounded by the Lipschitz constant. Integrating this derivative from \(c\) to infinity and using \(P_\pm(1)=0\) gives (4), also at zero by continuity.

Substitute (4) into (3), again using Tonelli. The elementary beta integral
\[
 \int_0^r c^{j-p-1}(r-c)\,dc
 =\frac{r^{j-p+1}}{(j-p)(j-p+1)}
\]
gives the exact moment representation
\[
 \boxed{
 m_j^\pm=\frac{j}{p(j-p)(j-p+1)}
 \int_{(0,1]}r^{j-p+1}\,d\mu_\pm(r).
 }\tag{5}
\]
This formula is the main new step. No operator convexity of the positive-part power on the full real line is required: scalar trace convexity is enough.

## 4. Entropy case p=1

The logarithm derivative resolvent formula gives
\[
 f_1''(x)=\int_0^\infty
 \operatorname{tr}[C_\lambda^2(I+xC_\lambda)^{-2}]\,d\lambda,\qquad |x|<1 .
\]
The integrand is obtained by the same congruence and cyclic trace argument as in the symmetric Jensen proof. Expanding the resolvent and using domination on every compact subinterval \(|x|\le r_0<1\),
\[
 f_1''(x)=\sum_{k\ge0}(k+1)x^k\left[(-1)^k m_{k+2}^+ +m_{k+2}^-\right].
\]
At \(p=1\), (5) reduces to
\(m_j^\pm=(j-1)^{-1}\int r^j\,d\mu_\pm(r)\). Thus the Taylor series sums exactly to
\[
 \boxed{
 f_1''(x)=\int_{(0,1]}\frac{r^2}{1+rx}\,d\mu_+(r)
 +\int_{(0,1]}\frac{r^2}{1-rx}\,d\mu_-(r).
 }\tag{6}
\]
This is (2) with the pushforward of \(r^2\mu_+\) under \(r\mapsto r\) and \(r^2\mu_-\) under \(r\mapsto-r\).

For example, in the scalar case \(S=s>0,D=d\), the nonzero hinge function is \((|d|-cs)_+\), so the corresponding hinge measure is \(s\delta_{|d|/s}\). Formula (6) reduces to the usual scalar entropy Hessian \(d^2/(s+xd)\).

## 5. Trace-power case 1<p<2

Put \(\alpha=p-1\), \(b_\alpha=\sin(\pi\alpha)/\pi>0\). The fractional-power derivative gives
\[
 f_p''(x)=p b_\alpha\int_0^\infty\lambda^{p-1}
 \operatorname{tr}[C_\lambda^2(I+xC_\lambda)^{-2}]\,d\lambda
 =p b_\alpha\sum_{k\ge0}(k+1)x^k
 [(-1)^k m_{k+2}^+ +m_{k+2}^-].
\]
Again the moment \(m_2^++m_2^-\) gives absolute domination of the series on compact subintervals. Insert (5), using \(j=k+2\). The scalar coefficient simplifies by the exact identity
\[
 \frac{j(j-1)}{(j-p)(j-p+1)}
 =1+(p-1)\left[\frac{p}{j-p}+\frac{2-p}{j-p+1}\right].
 \tag{7}
\]
Represent the two reciprocal factors in (7) by \(\int_0^1 t^{j-p-1}\,dt\) and \(\int_0^1 t^{j-p}\,dt\). For \(s\in\{+1,-1\}\) let \(\mu_s=\mu_+\) or \(\mu_-\) respectively. Summing the geometric series gives the exact positive kernel formula
\[
 \boxed{
 \begin{aligned}
 f_p''(x)=b_\alpha\sum_{s=\pm1}\int_{(0,1]}r^{3-p}\,
 \bigg[&\frac1{1+s r x}\\
 &+(p-1)\int_0^1
 \frac{p t^{1-p}+(2-p)t^{2-p}}{1+srt x}\,dt\bigg]\,d\mu_s(r).
 \end{aligned}
 }\tag{8}
\]
Every coefficient and measure weight is nonnegative. The t-weights are integrable since \(1-p>-1\). Thus (8) is (2): push forward the finite measure \(b_\alpha r^{3-p}\mu_s(dr)\) by \(r\mapsto sr\), and add the pushforward under \((r,t)\mapsto srt\) of
\[
 b_\alpha(p-1)r^{3-p}[p t^{1-p}+(2-p)t^{2-p}]
 \,d\mu_s(r)\,dt .
\]
The total mass is finite, and evaluating (2) at \(x=0\) gives its exact value \(f_p''(0)\).

In both cases integrate (2) twice about zero, since \(h_z(0)=h_z'(0)=0\) and \(h_z''(x)=1/(1+zx)\). Interchanging integration and differentiation on compact interior intervals is justified by the finite measure and denominators bounded away from zero there. This gives (1) on the interior. Each \(h_z(x)\) is continuous jointly on \([-1,1]^2\), including \(z=0\) by its Taylor limit and the zero-log endpoints by continuity. It is bounded on this compact square, so dominated convergence extends (1) to both endpoints.

## 6. Consequences: arbitrary weighted two-point Jensen comparisons

For \(0\le t\le1\), the normalized scalar kernel's Jensen gap on the two endpoints is
\[
 j_t(z)=t h_z(1)+(1-t)h_z(-1)-h_z(2t-1)\ge0 .
\]
For \(z\ne0\) this equals \(z^{-2}\) times the scalar entropy gap of the nonnegative pair \((1+z,1-z)\). At \(z=0\) it is \(2t(1-t)\). For \(0<u<1\), \(j_u(z)>0\) for all \(z\in[-1,1]\), since \(h_z''>0\) on the interior. Applying (1) and cancelling its affine terms gives
\[
 J_t^{F_p}(X,Y)=\int_{-1}^1 j_t(z)\,d\nu_p(z).
\]
For any real coefficients \(b_\ell\) and mixing weights \(v_\ell\in[0,1]\), define the explicit scalar constant
\[
 \boxed{
 C(b,v;u)=\max_{-1\le z\le1}\frac{\sum_\ell b_\ell j_{v_\ell}(z)}{j_u(z)} .
 }\tag{9}
\]
The maximum exists by continuity and the strictly positive denominator. Then for **every** \(p\in[1,2]\) and every PSD pair,
\[
 \sum_\ell b_\ell J_{v_\ell}^{F_p}(X,Y)
 \le C(b,v;u)\,J_u^{F_p}(X,Y).
 \tag{10}
\]
The constant is optimal at \(p=1\), since for \(z\ne0\) the ratio is realized by a scalar pair, and \(z=0\) is approximated by positive scalar pairs tending together. This gives an exact one-dimensional optimization principle for all linear mixing-weight comparisons of matrix entropy. It remains valid for finite trace powers uniformly even if dimensions, spectra, or mixing weights vary with \(p\).

One can also express (2) as an infinite sequence of positive-semidefinite constraints on the normalized signed Taylor coefficients of trace powers along any positive affine line: if \(c_k=f_p^{(k+2)}(0)/(k!)\), then \((-1)^k c_k=\int z^k d\nu_p(z)\). In particular all Hankel moment matrices \(((-1)^{i+j}c_{i+j})_{i,j=0}^n\) and the corresponding localizing matrices for \(1-z^2\) are PSD. These are exact dimension-free constraints, stronger than positivity of only the even coefficients.

## Scope and next directions

The result is a two-matrix affine-line representation, not a simultaneous scalarization of arbitrary noncommuting multivariate matrix sums. Its positive measure depends on the pair through the positive-part traces in (4). It gives a new route to rigorous optimal weighted grouping bounds for trace-power Jensen gaps using only scalar one-dimensional comparisons, potentially useful in the unequal-weight BKM endpoint analysis. The sharp finite-p symmetric comparison in the earlier note is stronger than the entropy-cone comparison for that special inequality. No unrestricted Schatten endpoint resolution or original-problem-count increment is claimed. Independent review and external novelty assessment pending.
