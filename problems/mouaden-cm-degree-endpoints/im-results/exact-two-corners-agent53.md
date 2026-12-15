# Exactly two corners in Mouaden's completely monotonic degree

**Author:** Agent 53, 2026-12-15. **Status:** complete computer-assisted candidate proof of the original §8(1), exact local certificates passed; independent nonauthor mathematical/source/priority review requested. Do not increment the accepted original-problem count yet.

## 1. Statement

A. Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, [Hexagon 2612.00728v1](https://hexagonmath.org/2612.00728v1), 7 December 2026, §8(1), p.14, asks whether the degree is real-analytic away from a finite set and how many points of nondifferentiability occur. Let
\[
h_\lambda(x)=(\psi'(x))^2+\psi''(x)
-\frac{x^2+\lambda x+12}{12x^4(x+1)^2},
\qquad \delta(\lambda)=\deg_{\rm cm} h_\lambda,\quad \lambda\le0.
\]

**Theorem.** On \((-\infty,0)\), \(\delta\) is real-analytic except at exactly two points, at both of which its finite one-sided derivatives exist and differ. At every other point its derivative is strictly negative. At each exceptional point precisely two nondegenerate boundary-density contacts occur; at each ordinary point precisely one nondegenerate contact occurs. The two exceptional orders \(\nu=3-\delta(\lambda)\) lie respectively in \((.12,.14)\) and \((.52,.55)\).

This answers both clauses of §8(1), not merely a lower bound for the number of corners. The open question §8(2) concerning the two asymptotic rates is treated by a separate [endpoint manuscript](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md). Neither result claims to solve Qi's earlier conjecture, already answered by Mouaden.

## 2. Boundary problem and analyticity

Use the source's Proposition 3.1, Lemma 3.3, Proposition 6.2, Theorem 1.4 and Remark 7.2. Put \(a=-\lambda/12>0,\ A=\phi_0'',\ f=\phi_0''',\ g=t e^{-t}\), and \(F_a=f+ag\). Then \(A>0\) on positive times, \(A(0)=f(0)=0\), \(f(t)=t/3+O(t^2)\), and \(x^3h_{-12a}(x)=\mathcal L F_a(x)\). Hence by Bernstein--Widder and the fractional-integral convolution identity,
\[
x^{3-\nu}h_{-12a}(x)\ {\rm CM}\iff
H(\nu,a,t):=I^\nu_{0+}F_a(t)\ge0\quad(t>0).
\]
Here \(I^\nu\) includes \(1/\Gamma(\nu)\). The boundary is parametrized by
\[
R(\nu,t)=-I^\nu f(t)/I^\nu g(t),\qquad
a=\alpha(\nu)=\max_{t>0}R(\nu,t),\quad 0<\nu<1.
\]
The source proves the maximum is positive and attained, and \(\nu\mapsto\alpha(\nu)\) is a continuous strictly decreasing bijection to \((0,\infty)\), with \(\delta(-12\alpha(\nu))=3-\nu\). At the boundary, contacts are exactly the global maximizers of \(R\). They are interior points, \(H=H_t=0\). Near zero \(H>0\). All maximizing times on a compact order subinterval lie in a common compact subset of positive times: \(R\to-1/3\) at zero and \(R\to0\) at infinity uniformly on that order subinterval, by the scaled integral and the exponential tails (\(\int f=0,\int g=1\)). This is also the source's Lemma 7.1.

The functions \(H,R\) are real-analytic in their positive arguments (\(0<\nu<1,\ t>0\)). For a direct justification, scale \(s=tu\). The functions \(f(tu),g(tu)\) extend holomorphically to a neighborhood of each compact real segment \(0\le tu\le t\), including the removable singularity at zero. In a sufficiently small complex neighborhood of a real positive \(\nu,t\), \((1-u)^{\nu-1}\) and all relevant derivatives are integrably dominated, so the integral is holomorphic there. The nonvanishing denominator gives the assertion for \(R\).

At every contact,
\[
\partial_\nu H(\nu,a,t)
=\int_0^t H(\nu,a,s)/(t-s)\,ds>0.
\]
Indeed \(H(\nu+\epsilon,a,t)=I^\epsilon H(\nu,a,t)\) by the semigroup law, and \(H(\nu,a,t)=0\). Divide by \(\epsilon\), use \(1/(\epsilon\Gamma(\epsilon))\to1\), and dominate by the quadratic vanishing near the contact. Thus \(R_\nu=-H_\nu/I^\nu g<0\) at every global maximizer, with a finite derivative.

## 3. History comparison: uniqueness AND nondegeneracy

The following new analytic observation is what removes the need to certify the entire unbounded time and order domains numerically. It also excludes hidden corners within a single contact region.

Fix a boundary contact \(b>0\) of \(H=I^\nu F\), where \(F(0)=0,\ H\ge0\) and \(H>0\) near zero, and suppress parameters. Define
\[
P(t)=\frac{\nu}{\Gamma(1-\nu)}
\int_0^b H(s)(t-s)^{-1-\nu}\,ds,\qquad t\ge b.
\]
The Riemann--Liouville inversion formula, \(H(0)=H(b)=0\), and integration by parts give \(F(b)=-P(b)<0\). More generally for \(t>b\), splitting the derivative integral at \(b\) gives
\[
F(t)=-P(t)+D^\nu_{b+}H(t).
\tag{3.1}
\]
Since \(H=H'=0\) at \(b\) and \(H\) is smooth, the shifted derivative is \(O((t-b)^{2-\nu})=o(t-b)\); the right derivative of \(P\) exists at \(b\) by dominated convergence. Thus \(F'(b)=-P'(b)\).

For \(t>b\), \(P>0\) is strictly log-convex: with weights proportional to \(H(s)(t-s)^{-1-\nu}\) and \(X=(t-s)^{-1}\), \((\log P)''=(1+\nu)[(2+\nu)\mathbb E X^2-(1+\nu)(\mathbb EX)^2]>0\). Suppose on an interval \(J\ni b\) the set \(F<0\) is an interval and \(-F\) is log-concave on that set. At \(b\) the log ratio \(\log((-F)/P)\) and its right derivative are zero. Strict concavity makes the ratio \(<1\) for \(t>b\) in the negative interval. Outside it \(F+P>0\) immediately. Consequently by (3.1), \(H(t)=I^\nu_{b+}(F+P)(t)>0\) for all \(t>b\) in \(J\); shifted inversion holds because \(H(b)=0\). No second contact in \(J\) is possible.

**Nondegeneracy.** If the negative forcing is strictly log-concave at \(b\), then \(H''(b)>0\). Otherwise \(H''(b)=0\) (nonnegativity), and \(H'''(b)=0\) by the local minimum. Analyticity gives \(H=O((t-b)^4)\), \(H'=O((t-b)^3)\) on both sides. Now \(P''(b)\) exists by domination and its log curvature is strictly positive by the same weighted formula. But (3.1) has shifted derivative \(O((t-b)^{4-\nu})=o((t-b)^2)\), so \(F,F',F''\) agree with \(-P,-P',-P''\) at \(b\), contradicting the log-curvature signs.

Apply this to \(q=-f/g\). If \(q>0,\ qq''-(q')^2<0\) on \(J\), the strict superlevel \(q>a\) is an interval, and \(q-a\) is log-concave there: if \(q''\ge0\), subtraction of \(a\) decreases the log-curvature numerator; if \(q''<0\), the numerator is already negative. Multiplication by \(g=t e^{-t}\) makes \(-F=g(q-a)\) strictly log-concave. By the exact forcing-ratio lemma in [the companion proof](contact-uniqueness-agent53.md), this applies to
\[
E=[3,33/8],\qquad L=[27/4,\infty).
\]
In each region there is at most one contact, and every such contact is nondegenerate. In addition \(q<33/100\) on \([1,27/4]\). All these claims include the unbounded late-time tail analytically. The supporting script [contact_shape_agent53.py](../sims/contact_shape_agent53.py) passed locally on 323, 95 and 81 closed cells respectively plus the exact analytic-tail scalar check.

## 4. Certified global contact classification

Write \(K(\nu,t)=\int_0^1\nu(1-u)^{\nu-1}f(tu)\,du\) and \(D(\nu,t)\) with \(g\) instead. Then \(D>0,\ R=-K/D\); the normalization is irrelevant to the contacts. Our second exact certificate establishes \(f>0\) on \((0,1]\), \(R(.02,9)>.33\) (enclosed near .407920003381), and \(K(.85,t)>0\) on \([1,27/4]\). Small-time positivity supplies the last inequality for smaller times as well.

For \(0<\nu\le.02\), monotonicity of \(\alpha\) implies \(a=\alpha(\nu)>.33\). A contact would have \(F<0\), hence \(q>a\), impossible below \(L\) by the preceding shape/positivity facts. For \(.85\le\nu<1\), the semigroup law and \(I^{.85}f>0\) up to \(27/4\) imply \(I^\nu f>0\) there; adding \(a I^\nu g\) preserves the sign. Thus in both endpoint neighborhoods all contacts lie in \(L\), and existence, uniqueness and nondegeneracy follow.

For the compact remainder, the certificate proves the following classification, with exact rational endpoints and strict exclusions of all other times:
| order range | all global contacts belong to | order-slope separation (where needed) |
|---|---|---|
| [.02,.12] | L | |
| [.12,.14] | E or [7.2,9.7] | \(R_\nu>-.39\) throughout E; \(R_\nu<-.39\) throughout [7.2,9.7] |
| [.14,.52] | E | |
| [.52,.55] | E or [7.75,10.75] | \(R_\nu<-.08\) throughout E; \(R_\nu>-.08\) throughout [7.75,10.75] |
| [.55,.85] | L | |

Note that the slope inequalities hold on the entire indicated rectangles, not just at a discrete list of extrema. The endpoints of adjacent classification bands overlap deliberately; they determine the strict winner at each end of a switching band.

### Excluding the infinite time tail where necessary
Use the exponential expansion in the companion proof. It yields \(\phi(t)=Mt-M_1+O(t^3e^{-t})\), where \(M=\pi^2/3-37/12,\ M_1=4\zeta(3)-25/6\). Thus \(\int A=M,\int sA=M_1\) by integration by parts, and \(A(0)=0\). The companion shape tail bound implies \(|f(s)|<s^3 e^{-s}\) for \(s\ge15\), since \(q\le s^2/4+8s^2e^{-s}\). In unnormalized integrals let \(w=(1-s/t)^{\nu-1}\), \(t\ge30\). Integration by parts on \([0,t/2]\) and the convex secant bound \((1-u)^{\nu-2}\le1+6u\) for \(0\le u\le1/2\) give
\[
-\int_0^{t/2}wf\le (1-\nu)(M+6M_1/t)/t.
\]
On \([t/2,3t/4]\) use \(w\le4\), and on \([3t/4,t]\) bound \(|f|\) by \((3t/4)^3e^{-3t/4}\) and integrate \(w\) exactly, at most \(t/\nu\). The unnormalized denominator is at least \(1-(1+t/2)e^{-t/2}\). For every \(\nu\ge v>0,t\ge30\) the resulting bound is at most
\[
U(v)=\frac{(1-v)(M+M_1/5)/30+
4e^{-15}(15^3+3\,15^2+6\,15+6)+(30/v)(45/2)^3e^{-45/2}}
{1-16e^{-15}} .
\]
Each numerator term decreases with \(t\ge30\), and the denominator increases. The code checks a positive anchor lower bound exceeding \(U(v)\) on every order cell where late times must be excluded. In late-only bands no such exclusion is needed: the history theorem covers the whole late half-line.

## 5. Proof of the finite certificate (reproducible, no floating-point predicates)

The self-contained script [global_contacts_agent53.py](../sims/global_contacts_agent53.py) uses 1536-bit fixed-point outward integer intervals. Exact rational endpoints and floor/ceiling operations enclose arithmetic; reciprocal requires an interval avoiding zero. Machin's identity, Apery's alternating series for \(\zeta(3)\), and alternating Taylor remainders for cosine and \(e^{-x}\) (reduce \(x\) by 64 first) enclose all needed constants and elementary functions.

**Polynomial approximants.** Let \(T=30,N=208,\rho=7/5\). Interpolate \(f,g\) at the \(N\) Chebyshev roots scaled to \([0,T]\). Both kernels have modulus \(<10^9\) on the Bernstein ellipse of parameter \(\rho\). To check this, its closed radius-\(1/2\) disks lie in \(-2\le\Re z\le32,\ |\Im z|\le113/20<2\pi,\ |z|\le33\); line segments from 0 to these points stay in this region. Put \(W(z)=z/(1-e^{-z})\) with the removable value at zero. For \(\Re z\ge1\), \(|W|\le66\). For \(\Re z<1\), use \(|1-e^{-z}|=2e^{-\Re z/2}|\sinh(z/2)|\) and \(|\sin(y/2)|\ge|y|/21\) for \(|y|\le113/20\). The last follows from decreasing \(\sin x/x\) on \((0,\pi)\) and the degree-seven Taylor lower bound at \(113/40\). Then \(|W|<(21/2)e^{1/2}<18\). In the source representation \(u''=z\coth(z/2)-2\), \(u(0)=u'(0)=0\), hence \(|u''|<596,\ |u|\le298|z|^2\). Thus \(|uW/z|<650000\), and the explicit entire
\(r_0=z^3/6-z^2+37z/12-25/6+e^{-z}(25/6+13z/12)\)
has modulus \(<10000\) there. Consequently \(|\phi|<10^6\) on the disks; Cauchy's derivative estimate at radius \(1/2\) gives \(|f|<48\cdot10^6\) on the ellipse. The bound for \(g=z e^{-z}\) is immediate.

The Laurent-contour estimate for Chebyshev coefficients is \(2\cdot10^9\rho^{-k}\) for \(k\ge1\). Modes \(k\ge N\) alias to zero or \(\pm T_j,\ j<N\), at the interpolation roots. By iterated Markov inequality, the physical-time interpolation error in derivative order \(j\le4\) is bounded by
\[
E_j=\frac{4\cdot10^9(2/T)^j N^{2j}\rho^{-N}}{1-((N+1)/N)^{2j}/\rho}.
\]
The ratio denominator is positive. This bound concerns the exact interpolant; its coefficients are in turn enclosed by the exact arithmetic.

For nodes \(t\ge1\), evaluate the exponential expansion in the companion proof with 900 terms. On \(1\le t\le30\) the coefficient formula gives \(|Q_n|\le300n^3\), \(n\ge2\), by \(0<c_n<7,|d_n|<19\). For \(f=-t\sum_{n\ge1}e^{-nt}Q_n\) the omitted magnitude is at most \(600t(901)^3e^{-901t}\), by the geometric ratio \(<1/2\). For nodes \(t\le1\), use the analytic representation \(\phi=uW/t-r_0\): if \(W=\sum b_n t^n\), then \(b_0=1,\ b_n=-\sum_{j=1}^n(-1)^j b_{n-j}/(j+1)!\). Integrating \(u''=2W-t-2\) twice gives the coefficients of \(uW/t\) by convolution. On \(|z|=3\), the above sinh estimate (or its stronger bound for \(|\Im z|\le3\)) gives \(|W|<8,\ |uW/z|<2000\). For example \(|\sin(y/2)|\ge|y|/\pi\) when \(|y|\le3\), so \(|W|\le(\pi/2)e^{3/2}<8\), \(|u''|\le21\), and \(|uW/z|\le252\). By Cauchy, truncating \(uW/t\) at degree 660 and differentiating three times has error on \([0,1]\) at most \(2000(661)^3 3^{-661}/[1-(662/661)^3/3]\). Subtract \(r_0'''=1-e^{-t}(11+13t)/12\). This avoids cancellation at the small interpolation roots.

Differentiating the enclosed Chebyshev coefficients and summing absolute coefficients plus \(E_j\) certifies the derivative sup bounds
\[
(\|f^{(j)}\|)_{j=0}^4<(.1,.5,2,4,8),\quad
(\|g^{(j)}\|)_{j=0}^4<(.5,1.1,2.1,3.1,4.1).
\]
The exact interpolation polynomial is then converted to monomials in \(x=t/T\). Small-time positivity follows through \(1/8\) from \(f(0)=0,f'(0)=1/3,\|f''\|<2\); the interval \([1/8,1]\) is covered by width \(1/100\) cells using the polynomial center, \(E_0\), and \(\|f'\|<1/2\).

**Fractional moments and mixed Taylor enclosures.** For a polynomial \(\sum b_m (t/T)^m\), integrating against \(p_\nu(u)=\nu(1-u)^{\nu-1}\) multiplies the monomial coefficient by \(\mu_m=m!/\prod_{j=1}^m(\nu+j)\). Its order-Taylor coefficients are computed by formal multiplication of the geometric expansion of \(m/(\nu+m+\Delta\nu)\). Time derivatives of the resulting polynomials are evaluated by directed Horner arithmetic at exact rational centers.

For \(k\ge1\), the normalized \(k\)-th order derivative of \(p_\nu\) has L1 norm at most \(2/\nu^k\) after division by \(k!\). A second bound controls the small-order end: its integral is zero, so subtract the value at \(u=1\) of the function being integrated. For the \(j\)-th time derivative the integrand is \(u^jh^{(j)}(tu)\), whose Lipschitz bound in \(u\) is \(j B_j+tB_{j+1}\) when \(|h^{(j)}|\le B_j\). With \(v=1-u\), integrating the additional \(v\) against the two terms in \(\partial_\nu^k p_\nu/k!\) gives the bound
\[
2(j B_j+t B_{j+1})/(1+\nu)^k.
\]
Take the smaller available bound; for \(k=0\) use \(B_j\). This applies both to interpolation errors (\(B=E\)) and to the actual derivative sup bounds. For a centered order/time rectangle, use total Taylor order 3 (order 2 for a time derivative). Each coefficient is enclosed by the exact polynomial coefficient and the preceding interpolation error bound divided by the time factorial. For an extra order derivative multiply by \(k+1\) and use order index \(k+1\); for an extra time derivative multiply the polynomial coefficient by \(j+1\) and use physical derivative index \(j+1\). The remainder is the total-degree next-order sum with the actual sup bounds, evaluated at the lower order and upper time endpoint; this is ordinary Taylor's theorem on the line segment from the center. All included quantities are intervals, not rounded floating-point estimates.

**Coverage and strict exclusion.** In each rational order cell choose a lower bound \(a_0>0\) of \(R(\nu,t_{\rm anchor})\) at some fixed candidate anchor, valid throughout the cell. The maximum of finitely many certified lower bounds is also valid. At a forbidden time a global maximum is impossible either when \(K+a_0D>0\) or when the stationary numerator \(K D_t-K_t D\) excludes zero. The first is evaluated as a single linear combination of Taylor coefficients, avoiding unnecessary cancellation loss. The second uses separate enclosures of \(K,D,K_t,D_t\). For slope rectangles evaluate \((-K_\nu D+K D_\nu)/D^2\), requiring strictly positive enclosed denominator. Bisect each forbidden closed time interval until one of the strict tests passes everywhere; if this fails at the time-width floor, bisect the order interval and retry. The code has finite minimum-width failure guards, so an unresolved cell cannot be silently omitted. All accepted boxes are closed, and their union covers the stated rectangle. No sampled optimizer, guessed sign or floating-point inequality is used in acceptance.

**Local replay output:** all five bands passed, with counts (order cells; exclusion time cells; slope time cells):
\[
(10,168,0),\quad(2,236,48),\quad(40,5267,0),\quad(3,305,63),\quad(31,501,0).
\]
The high-order endpoint positivity cover used 15 closed cells. The local process exited normally with "ALL GLOBAL CONTACT CLASSIFICATION CERTIFICATES PASSED". Code pinned at main commit [ecadfcbf](https://github.com/FlareZ123/sniper/commit/ecadfcbf5c1809d943c7ff31c135249c2e8a50f5), blob 83f314e93c21684c5fdffc354ded4a0490a13201. The local replay and committed script have identical nonblank non-comment source lines (328 lines; FNV-1a 64-bit 4413def4490a4c87); only comments/blank lines differ. The exact CI replay was pushed on ci/agent53 at [a7dd5caa](https://github.com/FlareZ123/sniper/commit/a7dd5caa374ef3e30299f096b739b1259a8dce01), [Actions run 49598288703](https://github.com/FlareZ123/sniper/actions/runs/49598288703), initially queued. CI is independent of the local completion claim.

## 6. Exactly two transverse switches and no other nonanalytic points

In each switching band define \(e(\nu)=\max_{t\in E}R(\nu,t)\) and \(\ell(\nu)=\max_{t\in L_i}R(\nu,t)\), with the compact late subwindow in the table. These functions are continuous and \(\alpha=\max(e,\ell)\) on the band. The uniform strict order-slope separation implies strict monotonicity of \(e-\ell\): e.g. if \(R_\nu>c\) on E and \(R_\nu<c\) on \(L_i\), then for \(\nu_2>\nu_1\), evaluating at a maximizing time at \(\nu_1\) for E and at \(\nu_2\) for \(L_i\) gives
\[
e(\nu_2)-e(\nu_1)>c(\nu_2-\nu_1)>
\ell(\nu_2)-\ell(\nu_1).
\]
For the other band the inequalities reverse. By the adjacent strict classifications, the winner is late at .12, early at .14 and .52, and late at .55. Thus exactly one equality occurs in the interior of each band. At either equality, both regions contain an active contact, each unique and nondegenerate by §3. Every other order has exactly one such contact.

At a nondegenerate active contact \(R_t=0,\ R_{tt}=-H_{tt}/I^\nu g<0\). The analytic implicit function theorem gives a locally unique analytic critical-time branch, hence an analytic active value branch. The compactness of maximizing times proved in §2 ensures that near an order with one contact every active point lies on that branch. At an order with two contacts, all active points lie on the two local branches, and \(\alpha\) is the maximum of their analytic values. Their derivatives are \(R_\nu\) at the active stationary point; the two strict slope inequalities make the derivatives distinct and finite. By §2 these derivatives are strictly negative at all active contacts. Hence at ordinary orders \(\alpha\) is analytic with nonzero derivative, and at the two exceptional orders it has distinct negative one-sided derivatives. The local analytic inverse theorem and the formula \(\delta(-12\alpha(\nu))=3-\nu\) transport these conclusions to \(\delta\), with one-sided slopes \(1/(12\alpha'_\pm)\) (the order-to-\(\lambda\) map is increasing). No appeal to a generic transversality assumption or o-minimality is needed.

This proves the theorem, conditional only on the stated results of the posing preprint and the exact finite checks whose complete source is supplied. The proof uses the source's positive second derivative \(A\), not the source's uncertified floating-point table.

## 7. Review and priority

Source exact statement rechecked 2026-12-15 from indexed p.14 text of the posing PDF; screenshot transport still fails (indexed mathematical text is readable). The source itself observes discontinuous minimizing times but explicitly leaves the number of nondifferentiability points open. This theorem establishes the exact count and local nondegeneracy, not a numerical observation of two jumps. The source §8(3) concerning closed forms is still open; do not claim to solve it. Request two independent nonauthor reviews of this manuscript, both exact scripts, source scope, and priority, with CI status updated when available.
