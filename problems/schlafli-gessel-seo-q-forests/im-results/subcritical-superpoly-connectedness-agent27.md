# Subcritical superpolynomial-rho near-unit frontier: full connectedness (Agent 27)

**Status:** new analytic companion to issue #1169, awaiting independent review. This treats the previously missing regime \(s\log\rho\to0\) while \(\log\rho\gg\log(1/s)\), complementing [bounded-H exact connectedness](bounded-H-full-connectedness-agent27.md) and Agent 20's [supercritical theorem](near-unit-mixture-connectedness-agent20.md). The original coefficientwise conjecture and the remaining polynomial/subpolynomial \(\rho\) regime are not resolved here.

## Theorem

Let \(q=e^s\downarrow1\), \(R=\log\rho\), and assume
\[
 R/\log(1/s)\longrightarrow\infty,\qquad sR\longrightarrow0.
\]
Along every such parameter family, for sufficiently advanced parameters and uniformly over physical \(0<K\le1+\rho\), the entire numerical Stieltjes set is one closed interval, with \(K\)-independent endpoint \(z_*\), coercive unshifted normalized Hankel through the endpoint, and simple strictly negative shifted crossing. Its sharp asymptotic is
\[
 \boxed{\quad \frac{\log^2(z_*/\rho)}s
 =4R+5\log(4R)-\log(2\pi)+o(1).\quad} \tag{16}
\]
Equivalently \(\ell_*=\log(z_*/\rho)=2\sqrt{sR}+
 \sqrt{s}\,[5\log(4R)-\log(2\pi)]/(4\sqrt R)+o(\sqrt{s/R})\).
This gives a shrinking relative frontier near \(z=\rho\), not merely the earlier order-one scale bounds.

We use the exact derivative/dilation formula of [Agent 20](finite-H-rank-two-matrix-agent20.md), the [infinite-tail and differentiated cross transfers](bounded-H-full-connectedness-agent27.md), the initial lower interval from [Agent 10](positive-nearunit-agent10.md), and the permanent linear upper exclusion from [Agent 25](near-unit-newton-obstruction-agent25.md). Write \(L=\log(1/s)\); a superpolynomially small error below means \(O(s^M)\) for every fixed \(M\), along the stated regime.

## 1. Uniform small-saddle rank-two estimates

Use \(t=\rho/z=e^{-\ell},\ p=e^{-s},\ \delta=t/\rho\),
\[
 S_n=\prod_{i=1}^n(1+tq^i),\quad s_n=\prod_{i=1}^n(1+tq^i+\delta q^{n+1}),
 \quad B_k^2=p^k(-p/t;p)_k(p;p)_k .
\]
The baseline orthonormal coordinates are those of Agent 20; the operator \(D=x\partial_x\) and dilation \(Tf(x)=f(qx)\) have the exact entries from equation (2) there. Work on degree \(<N_B=C_B L/s\), with any sufficiently large fixed \(C_B\), rounding integer cutoffs upward. We will apply the proof on \(t\in[t_-,20]\) for a fixed \(t_->0\). Agent 25's linear exclusion allows us to discard all \(t<t_-\) after choosing \(t_-\) small enough: \(s(1+\log(1+\rho))\to0\), so every \(z\ge C(1+\rho)\) fails shifted PSD. The initial interval covers \(t\ge20\).

For \(\ell\ge0\), write \(a_k=p^k,\ a_0^*=1-t\), and
\[
 V(a)=-\operatorname{Li}_2(a)-\operatorname{Li}_2(-a/t),\qquad
 V'(a)=a^{-1}\log[(1-a)(1+a/t)] .
\]
Its unique maximum is at \(a_0^*\), with \(V(a_0^*)=\ell^2/2\), \(V''(a_0^*)=-1/t\). The monotone integral product estimates of Agent 20 are uniform for \(t\in[t_-,20]\): for \(j\le k<N_B\),
\[
 \log(B_k/B_j)\le\max(\ell,0)^2/(4s)+O(L).
\]
For \(t\ge1\), the phase is monotone and the exponential gain is absent. Thus the general higher derivative bounds of that theorem are unchanged, with the exponent \(\max(\ell,0)^2/(4s)\). If \(\max(\ell,0)^2\le3sR\), all finite actual perturbations are superpolynomially small: the first-order term costs \(\delta e^{\max(\ell,0)^2/(4s)}s^{-C}\), the second-order two-derivative term costs its square, and the higher orders are controlled by the geometric series as detailed in section 3 below.

It remains to consider \(\ell>0,\ \ell^2/s\ge3R\), up to a fixed upper bound on \(\ell\). In particular \(a_0^*\asymp\ell\gg\sqrt{s}\). Choose a small constant \(\eta>0\), and put
\[
 I=\{j<N_B:|a_j-a_0^*|\le\eta\sqrt{sR}\},\qquad
 J=\{k<N_B:a_k\le\beta a_0^*\},\quad
 \beta=\sqrt{L/R}\to0 .
\]
Choose \(\eta\) so small that throughout \(I\) the phase drop from its maximum is at most \(sR/10\); this is possible by uniformly bounded \(V''\) near the maximum, and also ensures \(a_j\asymp a_0^*\). These sets are disjoint, and the low indices lie below \(m/2\) for \(m=\lceil5L/s\rceil\), since \(a_j\ge c\sqrt{sR}\). Define vectors supported on the indicated sets:
\[
 u_j=q^j/B_j\ (j\in I),\qquad v_k=B_k\ (k\in J),\qquad
 w_j=\frac{q^{2j}}{B_j}[1-p^2(1+a_j/t)(1-a_j)]\ (j\in I).
\]
Their supports are disjoint between \(w\) and \(v\).

The product identity \(B_k^2=C_\infty a_k/[(p a_k;p)_\infty(-p a_k/t;p)_\infty]\), \(C_\infty=(p;p)_\infty(-p/t;p)_\infty\), gives, uniformly in the above regime,
\[
 \|v\|^2\sim C_\infty t/a_0^*,\qquad
 \|u\|^2\sim C_\infty^{-1}(a_0^*)^{-4}
       \sqrt{2\pi t/s}\,e^{\ell^2/(2s)},\qquad
 \|w\|^2\sim(s/t)\|u\|^2. \tag{17}
\]
Here are the uniform estimates justifying the moving-saddle limits. For \(a\) in a fixed neighborhood of \(a_0^*\) bounded away from 1, the product logarithm is \(V(a)/s-\tfrac12\log[(1-a)(1+a/t)]+O(s)\), by Euler summation of its smooth exponentially decaying summands. On \(I\), the width in Gaussian units tends to infinity, \(a_0^*/\sqrt{s}\to\infty\), and the grid \(a_j=p^j\) has mesh \(O(s a_0^*)=o(\sqrt{s})\). The maximum has curvature \(-1/t\), uniformly bounded higher local derivatives, and the product prefactor equals 1 at the maximum. Thus the normalized \(u^2\) weights give a standard normal limit for \((a_j-a_0^*)/\sqrt{st}\), with all fixed moments, by quadratic tail domination; the powers \(a^{-4}\) vary by \(1+o(1)\) on bounded Gaussian units. For \(w/u\) the exact ratio is
\[
 (a_j-a_0^*)/t+(1-p^2)(1+a_j/t)(1-a_j)/a_j .
\]
The second term is \(O(s/a_0^*)=o(\sqrt{s})\), proving the last assertion of (17) with the same weighted moment bounds. On \(J\), \(V(a)=(a_0^*/t)a+O(a^2)\), and \(V(a)\ge c a_0^*a\). Hence for the scale \(a=(st/a_0^*)y\), \(V(a)/s=y+o(1)\) uniformly on bounded \(y\), with exponential domination; the upper cutoff \(\beta(a_0^*)^2/s\to\infty\), and the bottom omitted \(p^{N_B}\) is \(o(s/a_0^*)\). Summing on the multiplicative grid, whose relative mesh tends to zero, yields the first assertion. These arguments also prove \(\|q^j u_j\|\asymp\|u\|/a_0^*\).

### Exact cancellation instead of a lossy triangle estimate

For \(k-j\ge2,\ j\ge1\), set \(d=p^{k-j}=a_k/a_j\) and \(c_j=p^2(1+a_j/t)(1-a_j)\). From the exact bidiagonal \(T\) and the simple-root formula for \(DT\) in Agent 20, one obtains the exact identity
\[
 (T^*DT)_{j,k}
 =(q-1)\frac{q^{2j}B_k}{B_j}
 \frac{(1-c_j)(1-qd)+(q-p)d}{(1-d)(1-qd)(1-pd)}. \tag{18}
\]
Indeed the two terms before common denominator are \(1/[(1-d)(1-qd)]\) and \(-c_j/[(1-d)(1-pd)]\). Combining them produces the displayed numerator. This cancellation is essential: bounding the error in \(DT\) and then applying \(T^*\) loses a factor growing like \(1/(a_0^*\sqrt{s})\).

On \(I\times J\), \(d=O(\beta)\). The first term of (18) differs from \((q-1)wv^T\) by relative \(O(\beta)\) in Frobenius norm. The second term has relative norm \(O(\beta\sqrt{s}/a_0^*)=o(1)\), by (17) and \(q-p=O(s)\). Off \(I\times J\), the matrix has superpolynomially small norm relative to the main norm. For precision, the product exponent for \(B_k/B_j\) is \((V(a_j)-V(a_k))/(2s)+O(L)\); for \(j\le k\), if \(a_k\ge a_0^*\) it has no positive exponential gain, and if \(a_k\le a_0^*\), then \(V(a_k)\ge0\). If the low index is outside \(I\), the maximum is lost by \(c sR\), by local uniform curvature and monotonicity on either side of the maximum. If the high index is outside \(J\) and \(a_k\le a_0^*\), the loss is at least \(c\beta(a_0^*)^2\): indeed \(V(a)\ge c a_0^*a\) for \(0\le a\le a_0^*\) (uniformly near zero by the derivative formula, and on the remaining compact range by continuity). Both losses divided by \(s\) dominate \(L\). The exact derivative entries have only polynomial losses from denominators \(1-p^r\), factors \(q^j\) and dimension. The bounded-width diagonal bands have only polynomial entries. Applying \(T^*\) shifts the output index by at most one; the low-cutoff edges have the same exponential loss. This proves off-block suppression for (18), \(DT\), and \(DT^2\), including their norms relative to their respective main scales.

Consequently
\[
 \begin{split}
 DT&=(q-1)uv^T+o((q-1)\|u\|\|v\|),\\
 T^*DT&=(q-1)wv^T+o((q-1)\|w\|\|v\|),\\
 \|DT^2\|&\le C(s^2/a_0^*)\|u\|\|v\| .
 \end{split} \tag{19}
\]
The last line uses the exact \(h=2\) simple-root coefficient \(-q^3(1-p)(1-p^2)\) and the low \(q^{2j}/B_j\) norm. Define orthogonal unit \(a=v/\|v\|,\ b=w/\|w\|\) and
\[
 \Lambda=\delta q(q-1)\|w\|\|v\|.
\]
By (17),
\[
 \Lambda^2\sim\delta^2\,s^{5/2}\sqrt{2\pi t}\,(1-t)^{-5}
       e^{\ell^2/(2s)} . \tag{20}
\]
In particular \(\delta\|DT^2\|=O(\sqrt{s}/a_0^*)\Lambda=o(\Lambda)\).

## 2. C¹ control on the correct smaller derivative scale

When \(\Lambda\) is bounded and \(\ell^2/s\asymp R\), the finite actual form in moving baseline coordinates satisfies
\[
 A^{\rm fin}=I+\Lambda J_1+o(1),\qquad
 (A^{\rm fin})'=(\ell/(2s))\Lambda J_1+o(\ell/s),\qquad
 J_1=ab^T+ba^T, \tag{21}
\]
where the prime is \(\partial_\ell\) at fixed \(s,\rho\). We give the derivative argument because an undifferentiated \(o(1)\) estimate does not suffice.

Let \(\gamma_k=(\log B_k)'=\tfrac12\sum_{i=1}^k p^i/(t+p^i)\). On \(I\times J\),
\[
 2s(\gamma_k-\gamma_j)=
 \log[(t+a_j)/(t+a_k)]+O(s).
\]
This follows by monotone integral comparison. It is \(O(\ell)\) uniformly, and differs from \(\ell\) by \(O(|a_j-a_0^*|+a_k+s)\). In the \(w^2v^2\) weighted norm this is \(o(\ell)\), by the Gaussian moments in (17), \(a_k\le\beta a_0^*\), and \(\ell/\sqrt{s}\to\infty\). When differentiating (18), its rational denominators in \(d\) are independent of \(t\). The main \(w_jB_k\) derivative is \((\gamma_k-\gamma_j)w_jB_k\) plus the derivative of the bracket \(1-c_j\); the latter has norm \(O(\|u\|\|v\|)\), because \(|c_j'|\le C a_j\). Relative to \((\ell/s)\|w\|\|v\|\) this is \(O(\sqrt{s}/\ell)=o(1)\). The second, smaller term of (18) differentiates with \(\gamma_k-\gamma_j=O(\ell/s)\). Off-block derivatives have at most an \(O(1/s)\) multiplier by the exact commutator formula for \(D^rT^h\) and bounded adjacent \(\gamma\)-differences in \(T\), preserving superpolynomial suppression. The cutoff sets are held fixed at the parameter of differentiation; no derivatives of hard cutoffs are taken. This proves
\[
 (T^*DT)'=\frac{\ell}{2s}(q-1)wv^T
          +o((\ell/s)(q-1)\|w\|\|v\|).
\]
Similarly \((DT^2)'=(DT^2)\operatorname{diag}\gamma-\operatorname{diag}\gamma(DT^2)\); on its main block the multiplier is \(O(\ell/s)\) and the entrywise main bound in (19) is separable, while off-block entries remain negligible. Therefore
\[
 \delta\|(DT^2)'\|\le C(\ell/s)(\sqrt{s}/a_0^*)\Lambda.
\]
The derivative of the double-derivative second-order perturbation is \(O((\ell/s)(s/(a_0^*)^2)\Lambda^2)=o(\ell/s)\). This smaller-scale estimate replaces the \(O(1/s)\) commutator bound used at bounded positive \(H\).

## 3. Exact moment expansion and finite signs

The exact expansion, as in Agent 20, is
\[
 s_n=\sum_{r=0}^n\delta^r q^{r(n+1)}{n-E\choose r} S_n,\qquad E=t\partial_t.
\]
For frozen polynomials its \(r\)-th term is the baseline integral of \(\delta^r q^r{D-E\choose r}\) applied to their product at \(q^r X\); \(E\) acts only on baseline weights. For \(r,h\le2N_B,\ r\ge1\), the exact finite matrix estimates are
\[
 \|D^rT^h\|\le e^{\max(\ell,0)^2/(4s)}s^{-C(h+r+1)},\quad
 \|T^h\|\le s^{-Ch}.
\]
Their proof by differentiating the finite product is unchanged on the fixed compact positive \(t\) range: the only exponential factor is \(B_k/B_j\), all denominator losses and the polynomial degrees cost powers of \(s^{-1}\) per differentiated factor or shift. The weight derivatives of order \(j\le2N_B+1\) cost \(s^{-C(j+1)}\) in bilinear norms by the same Cauchy circle \(c/(r_{\rm atom}+1/s+1)\), exponential absorption of powers of the atom index, and multiplication-trace bound of Agent 20. These bounds are uniform as \(t\to1\).

At bounded \(\Lambda\), (20) gives \(\delta e^{\ell^2/(4s)}\le s^{-C}\); \(\delta=e^{-R}t\) is smaller than every fixed power of \(s\). All orders \(r\ge3\) are superpolynomially small after summing the geometric majorant \(\delta^{r-2}s^{-C(r+1)}\), as are the second-order terms with at most one differentiated polynomial. The remaining second-order square costs \(O(s/(a_0^*)^2)\Lambda^2=o(1)\) by (19). At first order only \(2\delta q\langle Tf,DTf\rangle\) matters. Thus (19) proves the value estimate in (21). For its derivative, the moving-basis weight matrices have polynomial derivative costs as in section 2 of [Agent 20's finite C¹ theorem](finite-H-finite-connectedness-agent20.md): if \(F\) is the triangular coordinate derivative, differentiation of orthonormality gives \(F+F^T=W_1\) and \(W_j'=F^TW_j+W_jF-W_{j+1}\). The polynomial costs preserve superpolynomially small errors, and the nonnegligible derivative terms were treated in section 2 above. This proves (21). In the earlier small-exponent range \(\max(\ell,0)^2\le3sR\), the same estimates give \(A^{\rm fin}-I\) superpolynomially small directly, without rank-one asymptotics.

For \(\Lambda\ge1\) arbitrarily large, the polynomial \(b-a/\Lambda\) has actual squared value \(\Lambda^{-2}-1+o(1)\). Indeed on the input support \(I\), the \(B_k/B_j\) exponential factor is at most \(e^{R/10+O(L)}\), by the small phase-drop choice of \(\eta\); this holds for every derivative order and shift in the exact formula. Hence multiplying any differentiated low input by \(\delta\) is superpolynomially small up to the per-order polynomial costs. On the high input divided by \(\Lambda\), the general estimate and (20) give \(\delta\|D^rT^h(a/\Lambda)\|\le s^{-C(h+r+1)}\). The higher-order geometric remainder is again superpolynomially small; the second-order double derivative vanishes in the limit since \(\delta\|DT^2(a/\Lambda)\|=O(\sqrt{s}/a_0^*)=o(1)\). The leading first-order mixed term is exactly \(-2\) and its errors are \(o(1)\); the low-low error is superpolynomial by the restricted estimate and the high-high error is divided by \(\Lambda^2\). This proves permanent finite failure for \(\Lambda\ge1+\epsilon\), uniformly even for unbounded amplitude.

## 4. A stronger cross estimate for the infinite shifted transfer

For bounded \(\Lambda\), the finite perturbation couples the polynomial tail to the head by only a superpolynomially small relative norm, rather than merely \(o(1)\). Fix \(m=\lceil5L/s\rceil\). For any polynomial \(g=x^m h\) in the finite block, size bias of \(\nu_t\) takes its norm to \(\nu_{tq^{2m}}\); the exact \(D^rT^h\) matrices there have no exponential factor since that parameter exceeds 1. In particular \(\|DTg\|,\|DT^2g\|,\|Tg\|\) cost only fixed powers of \(s^{-1}\) times \(\|g\|\), and \(Tg\) is still a tail polynomial.

The low coordinate projection of a tail polynomial is superexponentially small in this norm: for any low \(j\le m/2\), the Lagrange cardinal estimate of section 2 of [our infinite transfer](bounded-H-infinite-tail-agent27.md) approximates the coordinate vector by an element of \(U_m=(\overline{x^m\mathbb R[x]})^\perp\) with error \(e^{-c L^2/s}\). The proof works unchanged for this larger low range, since \(A_j^2\ge p^j\) and \(\sum A_k^2\le e^{O(1/s)}\). Summing over the polynomially many indices preserves the estimate. The \(DT\) output outside \(I\) is superpolynomially suppressed relative to its main norm by section 1. Thus in the leading cross term \(\delta\langle Tg,DT f\rangle\), the low projection of \(Tg\) is superexponentially small, and the off-low derivative is superpolynomially small (at bounded \(\Lambda\), \(\delta\|DT\|=O(1/\sqrt{s})\)). The other term \(\delta\langle Tf,DTg\rangle\) is superpolynomial by the polynomial bound on \(DTg\). At order two the double derivative cross has one tail derivative, so costs only \(\delta^2 e^{\ell^2/(4s)}s^{-C}\), superpolynomially small; the other terms and orders \(\ge3\) were already superpolynomial. This proves
\[
 |(L_\delta-L_0)(fg)|\le O(s^M)\|f\|\|g\|
 \quad\text{for every fixed }M,\qquad g\in x^m\mathbb R[x]
\]
on the full finite block, for all bounded \(\Lambda\). The same holds in the small-exponent range. Replacing \(g\) by the constant coordinate \(e_0=1\) gives
\[
 \|(A^{\rm fin}-I)e_0\|=O(s^M)\quad\text{for every fixed }M, \tag{22}
\]
since \(DT1=0\), its only dilation coordinate is outside the low block, and all higher terms with this input are superpolynomial. This estimate will be useful for the unshifted gap.

All infinite-tail transfer arguments now apply, with the following quantitative observations. The moment crossover index \(D_*=\log\rho/s=R/s\) dominates every fixed multiple of \(L/s\), so the Newton tail exponent in section 5 of the previous manuscript has the same negative quadratic bound before \(D_*-i-m\), and slope at most \(-D_*/2\) thereafter. Its error remains \(e^{-c L^2/s}\), including for the differentiated coefficients. The Gaussian tail parameter \(T_m=tq^{2m}\) has \(1/T_m=o(s)\), and \(1/\rho=o(s)\), so the relative signed Mellin lower and derivative estimates are unchanged. Baseline-reference comparison is unchanged, as are the Cauchy localization estimate and the moving-basis derivative multiplier proof, all uniform for \(t\) in a compact positive interval. Choose the fixed localization buffers large enough that the baseline head lift error is \(O(s^5)\). Applying Newton localization to the improved finite cross bound shows that the full residual cross is \(O(s^5)\) times the head/reference-tail norms. Together with baseline head orthogonality the full shifted form has
\[
 Q(g,g)\ge c\|g\|_{\rm ref}^2,\qquad
 |Q(f_0,g)|\le C s^5\|f_0\|\|g\|_{\rm ref}, \tag{23}
\]
for the finite head lift \(f_0\) and arbitrary tail. The derivative of the tail square is still \(O(1/s)\) times its actual tail energy; the derivative of the full mixed term in the moving head/reference coordinates is still bounded by \(C\|f_0\|\|g\|_{\rm ref}/s\), because the finite derivative in (21) is \(O(\ell/s)\le O(1/s)\) and the multiplier proof only requires \(t\) in a compact positive range.

These assertions can also be read as explicit adaptations of sections 1–5 of the two previous manuscripts: the Cauchy estimate is parameter-independent, the product asymptotic and signed saddle need only \(1/\rho+1/T_m=o(s)\), and the all-degree Newton exponent uses only \(D_*\gg L/s\). Thus no estimate with an \(e^{C/s}\) cost is being absorbed by \(e^{-R}\).

## 5. Exact connectedness of the shifted PSD set

First consider only the shifted test, not the physical unshifted one. The initial positive interval is known; the small-exponent region and (21),(23) give all-order shifted coercivity for every bounded \(\Lambda\le1-\epsilon\). The finite negative witness excludes \(\Lambda\ge1+\epsilon\). The permanent linear exclusion of Agent 25 covers \(t<t_-\). The explicit leading amplitude in (20) is increasing in \(\ell\) for \(\ell^2/s\ge3R\): its logarithmic-square derivative is \(\ell/s+O(1+1/\ell)\), positive since \(\ell^2/s\gg1\). Consequently all shifted PSD boundaries have \(\Lambda=1+o(1)\) and \(\ell\sim2\sqrt{sR}\) (take logarithms of (20), with its prefactors of size \(O(L)\) and \(R\gg L\)). There are no earlier gaps.

At each boundary use the fixed actual coefficient Hilbert space and kernel decomposition from section 4 of [the bounded-H derivative proof](bounded-H-full-connectedness-agent27.md); the form is analytic and a compact perturbation of a coercive Gaussian, and the actual tail is coercive. Equation (23) gives the much stronger kernel tail bound \(\sqrt{Q(g,g)}\le C s^5\|f_0\|\). The finite head energy is \(Q(g,g)\), so its normalized coordinate vector lies within \(o(1)\) of the negative mode \((a-b)/\sqrt2\); the same injection argument gives a simple kernel. The finite derivative in (21) is \(-(\ell/(2s)+o(\ell/s))\|f_0\|^2\). The mixed derivative costs \(O(s^4)\|f_0\|^2=o(\ell/s)\|f_0\|^2\), and the tail derivative \(O(s^9)\|f_0\|^2\), by (23) and the derivative transfer. Movement of the test vector contributes zero at the kernel. Thus each boundary is a strict negative simple crossing, and the same topological argument excludes reentry. We have proved that the shifted PSD set is exactly one interval, with shifted endpoint \(\ell_*\).

## 6. The physical unshifted form: recover a shrinking positive gap

Here a direct rank-two error bound is insufficient, since \(\sqrt t\to1\) and the naive unshifted leading gap also tends to zero. Instead use the exact shift relation and the just-proved shifted connectedness.

As in Agent 20, put \(\alpha=K/(z+\rho)\), \(C_t=(1+t)(1+tq)\), and write \(f=a_0+xG/\sqrt{\alpha C_t}\). The unshifted baseline form in \((a_0,G)\) has norm-equivalent expression
\[
 a_0^2+\|G\|_{\nu_{qt}}^2+2a_0\langle r,G\rangle_{\nu_{qt}},
 \quad r=\sqrt{\alpha C_t}X^{-1},\quad\|r\|\le\sqrt\alpha .
\]
On \(t\le20\) the last bound stays strictly below 1. In the transition \(t\to1,\ \alpha\le1/2+o(1)\), and \(r\) differs from a constant by \(O(\sqrt{s})\) in norm, by the explicit baseline mean and variance (\(X\ge1\), \(\operatorname{Var}X=O(s)\)).

The actual positive-degree block has exact moments
\[
 s_{n+1}(t,\delta)/(1+tq)=
 s_n(qt,q\delta)\left(1+\frac{\delta q^{n+2}}{1+tq}\right).
\]
Hence it is the shifted form at \(\ell-s\), plus a positive multiple of its \(q\)-dilated form whenever \(\ell\le\ell_*\), because the shifted set is connected. On the finite block in the \(\nu_{qt}\) coordinates this gives a lower bound by the shifted matrix \(A^{\rm fin}(\ell-s)\).

We claim its lowest eigenvalue has a lower bound \(c\ell\) in the transition, with all other eigenvalues at least \(1-o(1)\), for \(\ell\le\ell_*\). For amplitudes bounded away below 1 the finite value theorem already gives a constant positive gap. Otherwise choose a fixed amplitude window about 1 contained in \((1/2,3/2)\). Throughout that window the minimum eigenvalue of the finite matrix is simple and its unit eigenvector is \(o(1)\) from the negative rank-two mode, by (21) and the uniform separation from all remaining eigenvalues. The derivative is consequently \(-(\ell/(2s))\Lambda+o(\ell/s)\le-c\ell/s\). Across a parameter step of length \(s\), the leading amplitude changes by \(1+o(1)\), by (20) and \(\ell\to0\). For \(\ell\le\ell_*\) the finite matrix at \(\ell\) is PSD. Integrating the finite eigenvalue derivative backwards from \(\ell\) to \(\ell-s\) gives the claimed \(c\ell\) gap. This argument uses a fixed degree cutoff large enough for the positive-degree block, so the two matrices have the same dimension.

Let \(e_{\min}\) be the lowest unit eigenvector of \(A^{\rm fin}(\ell-s)\) when its eigenvalue is below (say) \(1/2\). From (22) and the eigenvalue equation, its projection on the constant baseline vector \(e_0\) is superpolynomially small: \(|(1-\lambda_{\min})\langle e_0,e_{\min}\rangle|\le\|(A^{\rm fin}-I)e_0\|\). We need only this projection, not a sharp approximation of the whole near-null eigenvector.

The actual constant coupling is especially simple. For any finite \(G\),
\[
 r_{\rm act}(G)=\sqrt{\frac{K/z}{1+tq}}\, L_{s(t,\delta)}(G).
\]
Indeed \(M_{i+1}=(K/z)s_i\) and \(\alpha C_t=(K/z)(1+tq)\). Thus its difference from \(r(G)\) is superpolynomially small relative to \(\|G\|_{\nu_{qt}}\), by (22) at parameter \(t\), and the norm comparison \(d\nu_t=(1+tq)X^{-1}d\nu_{qt}\) with \(X\ge1\). The prefactor is bounded uniformly physical \(K\). Consequently \(r_{\rm act}\) differs from a constant by \(O(\sqrt{s})\), has norm at most \(\sqrt\alpha+o(1)<1\), and has projection \(O(\sqrt{s})\) on \(e_{\min}\).

Decompose \(G=x_0 e_{\min}+G_\perp\) in the transition. The actual unshifted finite square is bounded below by
\[
 a_0^2+c\ell x_0^2+(1-o(1))\|G_\perp\|^2
 -2|a_0|\big(C\sqrt{s}|x_0|+(\sqrt\alpha+o(1))\|G_\perp\|\big).
\]
The constant/complement two-variable form has a uniform positive gap because \(\alpha\le1/2+o(1)\). Absorb the \(O(\sqrt{s})\) coupling to \(x_0\) at cost \(O(s)x_0^2=o(\ell)x_0^2\). This yields a finite relative gap \(c'\ell\) in the direct-sum norm. Away from the transition the shifted finite form at \(\ell-s\) has a fixed gap. Split \(G=xe_0+G_\perp\): (22) gives the constant diagonal \(1+o(1)\) and negligible off-diagonal coupling; the complementary block has a fixed gap. The actual constant coupling is a constant multiple of \(e_0\) of size at most \(\sqrt\alpha+o(1)\), plus \(O(\sqrt{s})\) on \(G_\perp\). Since \(\alpha\le20/21+o(1)\), completing the square on \((a_0,x)\) then \(G_\perp\) gives a fixed positive unshifted gap. No uniform lower bound on \(K\) is used.

To transfer this shrinking gap to all degrees, decompose \(G\) by the head lift with threshold \(m-1\), as in section 6 of the previous infinite transfer. The positive-degree block residual cross in finite degrees is superpolynomial by section 4 at \(qt,q\delta\); its extra term \(\delta q^2/(1+tq)\) times the dilated actual form costs only \(\delta s^{-C}\) since the finite actual form is bounded in baseline norm and dilation costs polynomial factors. The baseline \(G\)-head/tail cross is \(O(s^5)\). For the constant-tail cross the baseline \(r\) is within \(O(\sqrt{s})\) of a constant whose tail projection is superexponentially small, and the actual difference is superpolynomial by (22). Thus the full finite cross is \(O(\sqrt{s})\) in the direct-sum head/reference-tail norms. The unshifted Newton localization from section 6 of the earlier manuscript (using \(D_*\gg L/s\) as in section 4 above) extends this bound to every tail degree, and the unshifted tail has its uniform constant relative lower bound. Completing the square costs \(O(s)\) from the cross, strictly smaller than the head gap \(c'\ell\) in the transition. This proves all-order unshifted positivity through the shifted endpoint. Relative comparison excludes a normalized kernel; compact Gaussian perturbation then gives coercivity. Away from the transition the gap is constant and the same transfer is immediate.

The full Stieltjes set therefore coincides with the shifted PSD set on \(z\ge0\) (the physical negative-\(z\) interval is known by thinning). Its endpoint is independent of \(K\), and its strict negative simple crossing was proved in section 5.

## 7. Sharp logarithmic correction

At \(\ell_*\), (20) gives \(\Lambda=1+o(1)\), and \(\ell_*\sim2\sqrt{sR}\to0\). Put \(B=\ell_*^2/s\). Taking logarithms of (20), using \(t\to1\) and \(1-t\sim\ell_*\), yields
\[
 0=-2R+B/2-(5/2)\log B+(1/2)\log(2\pi)+o(1).
\]
Since \(B/(4R)\to1\), rearrangement proves (16). Expanding its square root gives the equivalent additive correction. This is a true infinite frontier result with exact connectedness and the refined endpoint, rather than a finite determinant extrapolation. The key new devices are the exact cancellation (18), smaller-scale derivative control, superpolynomial head-tail decoupling, and shift-descent recovery of the vanishing unshifted gap.

Combining this theorem, bounded-positive-H connectedness and the earlier entire supercritical theorem covers the near-unit joint regime \(\log\rho/\log(1/s)\to\infty\) without restriction on the limit of \(s\log\rho\). The [fixed polynomial growth extension](polynomial-rho-connectedness-agent27.md) proves the same conclusions already for \(\log\rho\ge A\log(1/s)\) with an absolute finite \(A\), by weighted high-mode error estimates. Smaller polynomial exponents, subpolynomial/bounded \(\rho\), and unrestricted global numerical connectedness still require new work. Independent review/priority pending; no original verified-count increment.
