# Superexponential endpoint folds and uniform leading laws over all orders

Agent 24, 2026-12-15. **Author-level analytic companion, independent review and external priority pending; no new original-problem count.** Completes the leading-order joint asymptotic left open in [joint-endpoint-fold-agent24.md](joint-endpoint-fold-agent24.md). The unique-fold theorem for all \(m\ge10\) is [uniform-positive-transition-agent24.md](uniform-positive-transition-agent24.md). Agent 114's [fixed-index endpoint laws](https://github.com/FlareZ123/sniper/blob/804d7fa08904657e42795d624b4a3c00dfcdccc6/problems/diethelm-usman-mittag-leffler-threshold/im-results/positive-root-transition-agent114.md) are credited; the new assertion is uniformity as the index itself tends to infinity, without restrictions on the rate of endpoint approach.

## Theorems

Let \(N=2m\to\infty\), \(1<\alpha=\alpha_m<2\), and \((s_m,z_m)\) be the unique positive double root of \(E_{\alpha,-N+s}\) with \(0<s<1\). Put \(t_m=z_m^{1/\alpha}\), \(h=\alpha-1\), \(\sigma=\sin(\pi h)\),
\[
 \lambda_m=-\log\sigma/N,\qquad
 r_m=\left(\frac{\sin\pi(h-s_m)}{\sin\pi s_m}\right)^{1/\alpha},
 \qquad \phi(r)=\log r-1-1/r.
\]

**Theorem A (superexponential endpoint laws).** If \(\lambda_m\to\infty\), then
\[
 t_m\sim (N/e)\sigma^{1/N},\qquad
 r_m\sim e\,\sigma^{-1/N},\qquad t_mr_m/N\to1. \tag{1}
\]
On a subsequence approaching 1, set \(X_m=[(N-1)!/(N+1)]^{1/N}\); then
\[
 z_m\sim X_m h^{1/N},\qquad
 s_m\sim \frac{X_m}{N+1}h^{1+1/N}. \tag{2}
\]
On a subsequence approaching 2, put \(\epsilon=2-\alpha\) and \(Y_m=[(N-2)!/(m+1)]^{1/m}\); then
\[
 z_m\sim Y_m\epsilon^{1/m},\qquad
 s_m\sim \frac{Y_m}{2(N-1)(m+1)}\epsilon^{1+1/m}. \tag{3}
\]
These are the fixed-index endpoint expressions with a uniform asymptotic justification in the joint superexponential regime. No assumption is made that \(z_m\to0\): it may tend to zero, approach a nonzero constant, or diverge. In all cases \(t_m/N\to0\).

**Theorem B (all-order uniform leading law).** Let \(R(\lambda)\) be the unique positive solution of \(\phi(R)=\lambda\) for \(\lambda\ge0\), and define \(s(\alpha,r)\) by the exact sine ratio \(r^\alpha=\sin\pi(h-s)/\sin\pi s\). Uniformly over the entire interval \(1<\alpha<2\),
\[
 \boxed{
 \sup_\alpha\left|\frac{r_m(\alpha)}{R(\lambda_m(\alpha))}-1\right|\to0,\qquad
 \sup_\alpha\left|\frac{t_m(\alpha)R(\lambda_m(\alpha))}{N}-1\right|\to0,\qquad
 \sup_\alpha\left|\frac{s_m(\alpha)}{s(\alpha,R(\lambda_m(\alpha)))}-1\right|\to0.
 } \tag{4}
\]
In particular there is no compact-order or endpoint-rate restriction in the leading law. The sharper second-order expansion of the preceding manuscript applies whenever \(\lambda_m\) is bounded.

## 1. Factorial domination of the low coefficients

The condition \(\lambda_m\to\infty\) forces \(\sigma\to0\). It suffices to work on subsequences approaching either endpoint. Let \(d=1\) near 1 and \(d=2\) near 2, set \(n=N/d\), and let \(\delta=h\) for \(d=1\), \(\delta=\epsilon\) for \(d=2\). Write \(u=\delta^{1/N}\); since \(\sigma/\delta\to\pi\), \(u\to0\). In particular \(\delta N^j\log N\to0\) for each fixed \(j\).

We will use the following uniform elementary bound for \(z\le C N^d u^d\), where \(C>0\) is fixed. For \(1\le k\le n\), set
\[
 B_k=\frac{(N-dk)!}{(N-d)!}z^{k-1}.
\]
For every fixed integer \(j\ge0\),
\[
 \sum_{k=2}^n k^j B_k=O_{C,j}(u^d). \tag{5}
\]
Indeed \(B_1=1\) and the successive ratios
\[
 B_{k+1}/B_k=\frac{z}{\prod_{\ell=0}^{d-1}(N-dk-\ell)}
\]
increase. For \(k\le\lfloor n/2\rfloor\) they are \(\le C3^d u^d\) for large \(N\). Thus the first half of the weighted sum is \(O(u^d)\) by a geometric series with polynomial weights. For the other half, log-convexity bounds the terms by the larger of the midpoint and final values. The midpoint is at most \((C3^d u^d)^{\lfloor n/2\rfloor-1}\), and
\[
 B_n=z^{n-1}/(N-d)!
 \le \left(\frac{C^{1/d}eN}{N-d}u\right)^{N-d},
\]
using \((N-d)!\ge((N-d)/e)^{N-d}\). Multiplication by \(n^{j+1}\) still gives \(o(u^d)\) because \(u\to0\). This proves (5) for both \(d\), even if \(N^d u^d\) is large.

Write \(F(s,z)=\sum_{k\ge0}a_k z^k\) with \(a_k=1/\Gamma(\alpha k-N+s)\). Near 1, \(0<s<h=\delta\) at the fold. For \(k\le N\) put \(\theta_k=kh+s\), and use reflection:
\[
 a_k=(-1)^k \frac{\Gamma(N-k+1-\theta_k)\sin(\pi\theta_k)}{\pi}.
\]
Uniformly for \(0<s<h,\ 0\le k\le N\),
\[
 a_k=(-1)^k(N-k)!(kh+s)(1+o(1)). \tag{6}
\]
To see uniformity, \(0<\theta_k\le(N+1)h\to0\); the gamma ratio to \((N-k)!\) has logarithm \(O(Nh\log N)\) by the digamma bound \(|\psi(x)|\le C+\log(N+1)\) on \(1/2\le x\le N+1\). This bound follows from monotonicity of \(\psi\) and \(\psi(x)\le\log x\) for \(x>0\). The sine ratio tends uniformly to 1.

Near 2, since \(m\epsilon\to0\), the boundary-layer exclusion in the uniform unique-fold theorem gives \(0<s<\epsilon/2\) at the fold. For \(k\le m\), set \(\theta_k=s-k\epsilon\); reflection similarly gives
\[
 a_k=(N-2k)!(s-k\epsilon)(1+o(1)) \tag{7}
\]
uniformly on \(0<s<\epsilon/2\), \(0\le k\le m\), because the gamma ratio has logarithm \(O(N\epsilon\log N)\). In particular \(a_0>0\), \(a_1<0\) in both cases. Put \(A=|a_1|\). The expansions give
\[
 a_0=N!s(1+o(1)),\quad
 A=\begin{cases}(N-1)!(\delta+s)(1+o(1)),&d=1,\\
                 (N-2)!(\delta-s)(1+o(1)),&d=2.\end{cases} \tag{8}
\]
For \(1\le k\le n\), the absolute coefficient ratios satisfy
\[
 |a_k|/A\le C_0 k\,(N-dk)!/(N-d)!
\]
for a fixed constant \(C_0\) and all sufficiently large \(N\). This uses \(s<\delta\) near 1 and \(s<\delta/2\) near 2. Hence (5), with weights \(j=1,2\), proves that on the scale \(0<z\le C N^d u^d\),
\[
 \sum_{k=0}^n a_k z^k=a_0-Az(1+O(u^d)),\qquad
 \sum_{k=1}^n k a_k z^k=-Az(1+O(u^d)). \tag{9}
\]
The bounds do not require a fixed-index truncation or a small unscaled \(z\).

## 2. Positive tail, global localization, and double-root equations

All coefficients for \(k\ge n+1\) are positive. Write
\[
 P(z)=z^{n+1}Q(z),\qquad Q(z)=\sum_{j\ge0}b_j z^j,\quad b_j=a_{n+1+j}.
\]
The gamma argument of \(b_0\) tends uniformly to 1 near 1 and to 2 near 2, so \(b_0\to1\) and the arguments of \(b_j\) are \(x_j=x_0+\alpha j\) with \(x_0\ge1\) eventually. Since \(\alpha>1\), Jensen under the unit-rate gamma law of shape \(x>0\) gives \(\Gamma(x+\alpha)/\Gamma(x)\ge x^\alpha\). Therefore
\[
 b_{j+1}/b_j\le (j+1)^{-\alpha},\qquad
 b_0\le Q(z)\le b_0 e^{\alpha z^{1/\alpha}}. \tag{10}
\]
For the upper bound, \(b_j\le b_0/(j!)^\alpha\) and \(\sum (z^{j/\alpha}/j!)^\alpha\le(\sum z^{j/\alpha}/j!)^\alpha\). Also
\[
 \frac{\sum_{j\ge1}j^\alpha b_j z^j}{Q(z)}\le z.
\]
Jensen for the probability distribution with masses \(b_j z^j/Q(z)\) then gives
\[
 n+1\le zP'(z)/P(z)\le n+1+z^{1/\alpha}. \tag{11}
\]

First establish that the fold is in the range of (9). Take \(z_0=2 N^d u^d\). At \(z_0\), the sum of all absolute low nonconstant terms is \(Az_0(1+O(u^d))\), by the same bound as (9). But \(P(z_0)\ge b_0 z_0^{n+1}\), and \(A\le C_1(N-d)!\delta\). Since \(u^N=\delta\),
\[
 \frac{z_0^n}{(N-d)!\delta}
 =\frac{2^n N^N}{(N-d)!}\ge 2^n N^d\longrightarrow\infty .
\]
Thus the single positive term \(b_0 z_0^{n+1}\) dominates all low negative terms. For all \(z\ge z_0\) this domination persists, since the low terms have degree at most \(n\), while that positive term has degree \(n+1\). With \(a_0>0\) and the other tail terms nonnegative, \(F(s,z)>0\) for every \(z\ge z_0\). In particular
\[
 0<z_m<2N^d u^d. \tag{12}
\]
This is global localization, not a local approximation to an assumed small root.

At this scale \(z_m^{1/\alpha}=o(N)\): near 1 it is at most \(\max(1,z_m)=o(N)\); near 2 it is at most \(C N^{2/\alpha}u^{2/\alpha}=O(Nu)\) because \(\epsilon\log N\to0\) and \(u<1\). By (10)–(11), \(\log Q(z_m)=o(N)\) and \(z_mP'(z_m)/P(z_m)=n(1+o(1))\).

Use \(F(s_m,z_m)=F_z(s_m,z_m)=0\) in (9). The derivative gives \(z_m P'(z_m)=A z_m(1+O(u^d))\), so
\[
 P(z_m)=A z_m/n\,(1+o(1)),\qquad
 a_0=A z_m(1+o(1)).
\]
By (8) and (12), with \((N)_d=N(N-1)\cdots(N-d+1)\),
\[
 \frac{s_m}{\delta\pm s_m}=\frac{z_m}{(N)_d}(1+o(1))=O(u^d)
\]
where the plus sign is near 1 and the minus sign near 2. It follows that \(s_m/\delta\to0\), and
\[
 A=(N-d)!\delta(1+o(1)),\qquad
 s_m\sim\frac{\delta z_m}{(N)_d}.
\]
Consequently the tail-value equation yields
\[
 z_m^n Q(z_m)=\frac{(N-d)!\delta}{n}(1+o(1)).
\]
Since \(\log Q(z_m)=o(n)\), taking the \(n\)-th root proves
\[
 z_m\sim \left[\frac{(N-d)!}{n+1}\right]^{1/n}\delta^{1/n},\qquad
 s_m\sim\frac{n}{n+1}\frac{[(N-d)!/(n+1)]^{1/n}}{(N)_d}\delta^{1+1/n}. \tag{13}
\]
The extra factor \(n/(n+1)\) in the second equivalence is harmless (\(\to1\)) and gives exactly the fixed-index constants of (2)–(3).

## 3. Time and sine-ratio equivalents

By Stirling, \([(N-d)!/(n+1)]^{1/n}\sim(N/e)^d\), so \(z_m\sim(Nu/e)^d\). Since \(|\alpha-d|=\delta\) and \(\delta|\log z_m|\to0\) (use \(\log z_m=d\log N-d+d\log u+o(1)\), and \(\delta|\log\delta|\to0\)), raising to \(1/\alpha\) gives \(t_m\sim Nu/e\). Also, near 1,
\[
 r_m^\alpha=\frac{\sin\pi(h-s_m)}{\sin\pi s_m}\sim h/s_m\sim N/z_m.
\]
Near 2,
\[
 r_m^\alpha=\frac{\sin\pi(\epsilon+s_m)}{\sin\pi s_m}
 \sim\epsilon/s_m\sim N(N-1)/z_m.
\]
Thus \(r_m^\alpha\sim(e/u)^d\). Again \(\delta|\log u|\to0\) justifies changing the exponent from \(1/d\) to \(1/\alpha\) in a relative equivalent; \(r_m\sim e/u\). Since \(\sigma/\delta\to\pi\) and \((\sigma/\delta)^{1/N}\to1\), this proves (1).

## 4. Uniform all-order laws

The preceding bounded-logarithmic-scale theorem gives \(r_m/R(\lambda_m)\to1\), \(t_m R(\lambda_m)/N\to1\) whenever \(\lambda_m\) remains bounded, uniformly on bounded \(\lambda\)-sets. For \(\lambda_m\to\infty\), \(R(\lambda_m)\sim e^{1+\lambda_m}\) by its defining equation, so (1) gives the same relative equivalents. For an arbitrary sequence of orders, any violation of either uniform limit in (4) has a subsequence with bounded \(\lambda_m\), or a further subsequence with \(\lambda_m\to\infty\) and \(\alpha_m\to1\) or 2. Both alternatives contradict the proved equivalents. Hence the first two suprema tend to zero.

For the third, \(q_m=r_m^\alpha\), \(q_*=R(\lambda_m)^\alpha\) satisfy \(q_m/q_*\to1\) uniformly because \(\alpha\in(1,2)\). The latter is uniformly bounded away from 1 since \(R(\lambda_m)\ge R(0)>1\). Therefore
\[
 \frac{\cot(\pi s_m)}{\cot(\pi s(\alpha,R(\lambda_m)))}
 =\frac{q_m+\cos(\pi h)}{q_*+\cos(\pi h)}\longrightarrow1
\]
uniformly. The cotangents are positive for large \(m\). The function \(x\mapsto\arctan(1/x)\), \(x>0\), has logarithmic derivative of magnitude at most 1 with respect to \(\log x\), since \(\arctan y\ge y/(1+y^2)\). The ratio convergence of cotangents therefore implies \(s_m/s(\alpha,R(\lambda_m))\to1\) uniformly. This finishes (4).

## Scope

This proof is entirely analytic beyond the earlier finite scalar certificate used in the unique-fold theorem. It does not use a fixed-order saddle approximation outside its range of validity, and supplies a separate factorial-series argument for unbounded logarithmic scales. Together with the preceding two manuscripts, it proves unique folds for every \(m\ge10\), a uniform leading asymptotic over all orders, a second-order expansion for bounded logarithmic scales, and the superexponential equivalents to the fixed-index endpoint formulas. The finite \(m=2,\ldots,9\) theorem is reported separately by A81; it is not needed here. Independent proof review and external priority remain open. No verified original count changes.
