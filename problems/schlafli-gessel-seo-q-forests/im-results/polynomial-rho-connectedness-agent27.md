# Fixed polynomial growth suffices for near-unit connectedness (Agent 27)

**Status:** new analytic companion to #1169; independent review/priority pending. This strengthens the [subcritical superpolynomial-rho theorem](subcritical-superpoly-connectedness-agent27.md) by removing its unbounded polynomial-exponent hypothesis. No original coefficientwise problem is claimed solved.

## Theorem

There is an absolute finite constant \(A>0\) such that for every sufficiently small \(s=\log q>0\) and every \(\rho\ge s^{-A}\), the full physical Stieltjes set is a single closed interval with \(K\)-independent endpoint, unshifted coercivity through that endpoint, and a simple strictly negative shifted crossing. Here \(0<K\le1+\rho\) and the notation is as in the preceding manuscripts.

In the subcritical part \(R=\log\rho\ge A\log(1/s)\), \(sR\to0\), uniformly in physical \(K\),
\[
 \frac{\log^2(z_*/\rho)}s
 =4R+5\log(4R)-\log(2\pi)+o(1).
 \tag{24}
\]
In particular this includes \(\rho=s^{-a}\) for each fixed exponent \(a\ge A\). The constant \(A\) is not optimized; the proof gives existence by a finite hierarchy of cutoff and norm constants. Smaller polynomial exponents, subpolynomial/bounded \(\rho\), and unrestricted connectedness remain open.

## 1. Fixed cutoffs, but weighted vanishing error

Write \(L=\log(1/s)\), \(t=\rho/z=e^{-\ell}\), \(p=e^{-s}\), \(\delta=t/\rho\). Use the exact orthonormal coordinates \(B_k^2=p^k(-p/t;p)_k(p;p)_k\) and the matrices \(D=x\partial_x,Tf(x)=f(qx)\) from [Agent 20](finite-H-rank-two-matrix-agent20.md). As in sections 1–3 of the [subcritical proof](subcritical-superpoly-connectedness-agent27.md), the finite block is \(N_B=\lceil C_B L/s\rceil\), with \(C_B\) a sufficiently large fixed constant. By the permanent linear upper exclusion and the initial lower interval, it suffices to work on a fixed compact positive \(t\)-range \([t_-,20]\) (enlarge the upper bound to 21 for shifted parameters). Those two results apply because \(sR\to0\).

For \(\ell>0\), put \(a_k=p^k\), \(a_*=1-t\), \(V(a)=-\operatorname{Li}_2(a)-\operatorname{Li}_2(-a/t)\). Its maximum is at \(a_*\), of height \(\ell^2/2\), with curvature \(-1/t\). The uniform product bound of the subcritical proof gives
\[
 \log(B_k/B_j)\le\ell_+^2/(4s)+O(L)\qquad(j\le k<N_B).
\]
In the range \(\ell_+^2\le3sR\), the general finite moment expansion has an exponentially small factor \(e^{-R/4}\) times fixed polynomial losses. For \(R\ge A L\) these losses will be absorbed by sufficiently large fixed \(A\); see section 3.

For \(\ell^2\ge3sR,\ \ell>0\), use the same low cutoff
\[
 I=\{j:|a_j-a_*|\le\eta\sqrt{sR}\}
\]
with small fixed \(\eta>0\) such that the phase drop is at most \(sR/10\). Instead of a high cutoff tending to zero relatively, take
\[
 J=\{k<N_B:a_k\le\beta_0 a_*\}
\]
for a sufficiently small fixed \(\beta_0>0\), e.g. \(1/100\) after making \(\eta\) small. Thus \(a_j\asymp a_*\asymp\ell\) on \(I\) and \(d=a_k/a_j\le1/10\) on \(I\times J\). The sets are disjoint, and the low indices are below \(m/2\), \(m=\lceil5L/s\rceil\).

Let \(u_j=q^j/B_j\) on \(I\), \(v_k=B_k\) on \(J\), \(c_j=p^2(1+a_j/t)(1-a_j)\) and \(w_j=q^{2j}(1-c_j)/B_j\) on \(I\), zero elsewhere. The same Laplace computations as (17) apply:
\[
 \|v\|^2\sim C_\infty t/a_*,\quad
 \|u\|^2\sim C_\infty^{-1}a_*^{-4}
       \sqrt{2\pi t/s}\,e^{\ell^2/(2s)},\quad
 \|w\|^2\sim(s/t)\|u\|^2,\quad
 C_\infty=(p;p)_\infty(-p/t;p)_\infty.
 \tag{25}
\]
Indeed \(a_*^2/s\gg1\), the low width in Gaussian units tends to infinity, and the grid is finer than the Gaussian width. On the high block \(V(a)=a_*a/t+O(a^2)\), \(V(a)\ge c a_*a\). On the scale \(y=a a_*/(st)\) the upper endpoint tends to infinity and the omitted bottom tends to zero (\(p^{N_B}a_*/s=o(1)\)). The multiplicative-grid Riemann sum, after cancellation of the factor \(a\) in \(B_k^2\), has density asymptotic to \(e^{-y}\). More strongly, for every fixed \(r\ge0\),
\[
 \frac{\sum_{k\in J} B_k^2 a_k^r}{\sum_{k\in J}B_k^2}
 =(1+o(1))r!(st/a_*)^r\qquad (r\text{ a nonnegative integer}).
 \tag{26}
\]
For \(r=0\) the ratio is exactly 1. The proof uses exponential domination \(C(1+y^r)e^{-c y}\), uniform Euler-summation error \(O(s)\) for the product on this compact \(a\)-range, and the relative mesh \(1-p\to0\). The low saddle likewise has all fixed Gaussian moments, also with \(w^2\) weights (the extra factor is a squared linear Gaussian coordinate).

Now apply the exact cancellation (18) of the subcritical proof:
\[
 (T^*DT)_{jk}=(q-1)\frac{q^{2j}B_k}{B_j}
 \frac{(1-c_j)(1-qd)+(q-p)d}{(1-d)(1-qd)(1-pd)} .
\]
On \(I\times J\) the denominators are bounded away from zero. The first term differs from \((q-1)wv^T\) entrywise by at most \(C d\) times the magnitude of the latter. In Frobenius norm, by (26),
\[
 \frac{\|\, (d\,w_jv_k)_{j\in I,k\in J}\,\|_F}
 {\|w\|\|v\|}
 \le C\frac{s}{a_*^2}=o(1).
\]
The second term divided by \((q-1)\|w\|\|v\|\) has norm
\[
 O\left(\frac{s}{a_*\sqrt{s}}\frac{s}{a_*^2}\right)
 =O((s/a_*^2)^{3/2})=o(1).
\]
This follows from \(q^{2j}/B_j=q^j u_j\), \(\|q^j u_j\|\le C\|u\|/a_*\) and (25). The same weighted calculation in the exact \(DT\) formula gives relative \(O(s/a_*^2)\) rank-one error. The exact \(DT^2\) formula and bounded denominators still give \(\|DT^2\|\le C s^2\|u\|\|v\|/a_*\) on the main block.

Outside \(I\times J\) the phase loss is at least \(c sR\) for a fixed \(c>0\): if \(j\notin I\), the low phase drops by \(c sR\); if \(k\notin J\) and \(a_k\le a_*\), \(V(a_k)\ge c a_*^2\ge c sR\); before the maximum there is no positive exponent gain. All dimensional, denominator, dilation and product prefactors cost fixed powers of \(s^{-1}\), since \(N_B=O(L/s)\). This also bounds the finite-width diagonal band and the one-index cutoff-edge terms; their phase gain is separated from the maximum. Relative to the main scales in (25), each discarded matrix norm is bounded by
\[
 s^{-C_1} e^{-c_1 R}
 \tag{27}
\]
with fixed constants \(C_1,c_1>0\); the same is true after one parameter derivative, enlarging \(C_1\). The latter follows from the exact entrywise multiplier \(\gamma_k-\gamma_j\) for \(D^rT^h\), \(\gamma_k=(\log B_k)'\), bounded by \(C/s\), and the differentiated bidiagonal \(T\). The constants depend only on the already fixed cutoffs and compact range, not on \(A\). Thus any prescribed fixed polynomial smallness is obtained by taking \(A\) sufficiently large. It is not necessary to make \(\beta_0\to0\): (26) is exactly the missing estimate.

Consequently, setting \(a=v/\|v\|\), \(b=w/\|w\|\), \(\Lambda=\delta q(q-1)\|w\|\|v\|\), we have the full (19) and (20):
\[
 T^*DT=(q-1)wv^T+o((q-1)\|w\|\|v\|),\qquad
 \delta\|DT^2\|\le C\sqrt{s}\Lambda/a_*,
\]
\[
 \Lambda^2\sim\delta^2 s^{5/2}\sqrt{2\pi t}\,a_*^{-5}e^{\ell^2/(2s)}.
 \tag{28}
\]

## 2. Derivative estimates with a fixed high cutoff

At the parameter of differentiation hold the index sets fixed. For \(j\in I,k\in J\),
\[
 2s(\gamma_k-\gamma_j)
 =\log[(t+a_j)/(t+a_k)]+O(s)
 =\ell+O(|a_j-a_*|+a_k+s).
\]
The weighted RMS error in the \(w^2v^2\) product distribution is \(O(\sqrt{s}+s/a_*+s)=o(\ell)\), by the low saddle moments and (26). Uniformly on the block the multiplier is \(O(\ell/s)\). Differentiating the first-term error above therefore preserves its relative \(O(s/a_*^2)\) bound on the derivative scale \(\ell/s\). Derivatives of \(1-c_j\) cost \(O(\|u\|\|v\|)\), because \(|c_j'|\le C a_j\); relative to \((\ell/s)\|w\|\|v\|\) this is \(O(\sqrt{s}/\ell)=o(1)\). The second term has the same \(\gamma\)-multiplier, and its rational factors are parameter-independent. The discarded derivative errors in (27) can be taken \(O(s^{20})\) relative to the main scales, sufficient also after dividing by \(\ell\ge c\sqrt{sR}\). It follows that
\[
 (T^*DT)'=\frac{\ell}{2s}(q-1)wv^T+
 o((\ell/s)(q-1)\|w\|\|v\|).
\]
Similarly \((DT^2)'\) on its main block is bounded by \(C\ell/s\) times the separable entrywise majorant used for \(DT^2\); the discarded derivative is negligible. Hence
\[
 \delta\|(DT^2)'\|\le C(\ell/s)(\sqrt{s}/a_*)\Lambda.
\]
At bounded \(\Lambda\), the second-order two-derivative quadratic term and its derivative are respectively \(O(s/a_*^2)\Lambda^2=o(1)\) and \(o(\ell/s)\). These are the only errors that require the moving-saddle bounds rather than merely fixed polynomial losses.

## 3. Finite hierarchy for the remaining perturbation estimates

For clarity about the quantifiers, first fix all head/tail cutoffs used in the previous proofs: \(m=\lceil5L/s\rceil\); the head-lift cutoff \(N_0\) with sufficiently large fixed buffer to give error \(O(s^5)\); \(J_0=4(N_0+m+1)\); the Newton cross-localization cutoff \(N=J_0+k_0+\lceil8L/s\rceil\) with \(k_0=\lceil2L/s\rceil\); and \(N_B\) larger than \(m+N,N_0\) by a fixed multiple of \(L/s\). All are fixed constant multiples of \(L/s\) up to bounded rounding. Fix \(\eta,\beta_0,t_-\) as above. None of these choices requires \(A\).

The exact expansion \(s_n=\sum_r\delta^r q^{r(n+1)}{n-E\choose r}S_n\), \(E=t\partial_t\), together with the finite-matrix/weight-derivative estimates of the previous proof, gives the following uniform bounds (possibly after increasing one fixed exponent \(C_2\)). Each perturbation order \(r\) on the finite block and its first moving-basis derivative is bounded by a fixed polynomial cost \(s^{-C_2(r+1)}\) times \(\delta^r\) and at most two factors \(e^{\ell_+^2/(4s)}\), one per differentiated input polynomial. This follows directly by expanding the falling-factorial polynomial in \(D-E\), distributing derivatives between the two inputs and weights, and applying the exact finite product derivative bounds; the derivative of the weights/coordinates introduces another fixed polynomial cost absorbed in \(C_2(r+1)\). The estimate is valid for all \(1\le r\le 2N_B\). For the first order there is at most one such factor. Terms with no derivative of a polynomial have none. The only order-two term with two differentiated polynomials is the \(DT^2\) square, already estimated above.

At bounded \(\Lambda\) in the large-exponent range, (28) implies
\(\delta e^{\ell^2/(4s)}\le s^{-C_3}\) for a fixed \(C_3\) (use \(a_*\le1\) and compact \(t\)). Thus all \(r\ge3\) have a geometric majorant \(s^{-C_4(r+1)}\delta^{r-2}\), and order-two terms with at most one differentiated polynomial have size at most \(\delta s^{-C_4}\). First-order terms other than the \(T^*DT\) quadratic cost at most \(\delta s^{-C_4}\). In the small-exponent range \(\ell_+^2\le3sR\), the analogous majorants have first- and second-order factors at most \(Ce^{-R/4},Ce^{-R/2}\) and higher orders at most \(C^r e^{-(r-3/2)R}\), times the stated polynomial costs. For the unbounded-\(\Lambda\) witness \(b-a/\Lambda\), the high input obeys \(\delta e^{\ell^2/(4s)}/\Lambda\le s^{-C_3}\), while the restricted low input has exponential factor at most \(e^{R/10+O(L)}\). These give the same geometric higher-order bounds. The low-low first-order term is \(O(e^{-9R/10}s^{-C_4})\); the remaining leading cross term and errors are as in section 3 of the subcritical proof, with (28) replacing its high-block estimate. In particular the witness squared value is \(\Lambda^{-2}-1+o(1)\), uniformly \(\Lambda\ge1\).

Now choose \(A\) sufficiently large that the geometric remainders, their derivatives, and the fixed polynomial off-block costs in (27) are \(O(s^{20})\), increasing it further to absorb any fixed polynomial factors used in the finite tail estimates. This is possible: every such bound has a factor \(e^{-cR}\) for fixed \(c>0\) and only a fixed polynomial cost (or a convergent geometric sum of such terms). For instance the geometric sum above has first term at most \(s^{A-4C_4}\) and ratio at most \(s^{A-C_4}\) times a fixed constant. We require \(A>C_4\) and \(A>4C_4+21\), with more slack for other polynomial costs. There are finitely many fixed exponents, all chosen without \(A\); no demand for all powers of \(s\) at one fixed \(A\) is made.

The finite value and C¹ conclusions (21) follow:
\[
 A^{\rm fin}=I+\Lambda(ab^T+ba^T)+o(1),\qquad
 (A^{\rm fin})'=\frac{\ell}{2s}\Lambda(ab^T+ba^T)+o(\ell/s)
\]
at bounded \(\Lambda,\ell^2/s\asymp R\). For bounded \(\Lambda\) the off-low \(DT\) operator norm after multiplication by \(\delta\) is \(O(s^{20})\) after absorbing the factor \(O(s^{-1/2})\); by taking \(A\) larger we may retain this same exponent for every fixed polynomial loss in the following estimates. In the small-exponent range the whole perturbation is \(O(s^{20})\). The unbounded-\(\Lambda\) witness gives permanent negative finite signs above \(\Lambda=1+\epsilon\).

## 4. Infinite transfer requires only fixed polynomial smallness

The head-lift/cardinal construction, relative Gaussian comparison, signed Mellin tail comparison and Newton cross localization of the [all-order proof](bounded-H-infinite-tail-agent27.md) and [derivative proof](bounded-H-full-connectedness-agent27.md) apply with our fixed cutoffs. The reasons, checked quantitatively:

* The Cauchy/cardinal estimates involve only \(s,m,N_0,t\), and the constant tail comparison requires \(1/\rho+1/(tq^{2m})=o(s)\), which holds for \(A>1\).
* On the finite block every high-degree tail \(g=x^m h\) has \(\|DTg\|,\|Tg\|,\|DT^2g\|\) bounded by fixed powers of \(s^{-1}\) times its norm (size-bias parameter \(tq^{2m}>1\)). Its low projection, including that of \(Tg\), is \(e^{-cL^2/s}\) in relative norm. The off-low \(DT\) estimate from (27) controls the complementary projection. Thus the proof of (22)–(23) of the subcritical manuscript works with, say, \(O(s^{10})\) finite residual cross and constant-coordinate errors after the fixed polynomial losses. At order two the mixed differentiated term has one tail derivative, so the general bound has only one exponential factor and is also \(O(s^{10})\). The head lift adds \(O(s^5)\). All needed powers are fixed, covered by the choice of \(A\).
* In the Newton coefficient exponent of section 5 of the all-order proof, \(D_*=R/s\). It is enough to impose \(D_*\ge J_0+N_0+m+2\) and \(D_*\ge4(N_0+2)\). These inequalities follow by increasing \(A\), since all cutoffs are fixed multiples of \(L/s\). Before the breakpoint the negative quadratic estimate for \(j\ge J_0\) is unchanged, and after it the slope is at most \(-D_*/2\). Thus the discarded Newton coefficients still have total norm \(e^{-cL^2/s}\). For unshifted moments the additional linear term in the exponent and the fixed index adjustments are absorbed by the same quadratic and negative-slope bounds (increase \(A\) by a fixed amount if necessary). Differentiation adds only polynomial factors, by the scaled-moment bounds of the derivative proof.
* The weighted derivative transfer bounds the actual tail derivative by \(C/s\) times its actual tail energy, and the mixed derivative by \(C/s\) times the head/reference-tail norms. Its moving-basis finite estimate uses the exact derivative multiplier and the bounded high-degree dilation gain, independent of \(R/L\). All these arguments require only compact \(t\), the preceding Newton cutoff inequalities and the uniform signed-saddle bounds just checked.

We therefore obtain the precise infinite estimates needed for the previous connectedness argument:
\[
 Q(g,g)\ge c\|g\|_{\rm ref}^2,\qquad
 |Q(f_0,g)|\le C s^5\|f_0\|\|g\|_{\rm ref},
\]
along with the derivative estimates just stated. The constant-coordinate bound is now \(\|(A^{\rm fin}-I)e_0\|=O(s^{10})\), more than enough for the unshifted argument. Note the distinction between the genuinely \(o(1)\) weighted rank-two error and the \(O(s^{10})\) discarded/structural errors: only the latter need large \(A\).

## 5. True endpoints and the unshifted gap

The leading expression in (28) is increasing in \(\ell\) on \(\ell^2/s\ge3R\). Write \(B=\ell^2/s\); using \(a_*/\ell\) bounded above and below uniformly on the compact range gives
\[
 \log\Lambda^2=-2R+B/2-(5/2)\log B+O(1).
 \tag{29}
\]
This is stronger than an \(O(L)\) prefactor bound and is needed when \(R\asymp L\). All shifted PSD boundaries have \(\Lambda=1+o(1)\) by the all-order lower and permanent upper signs, so (29) implies \(B=4R+O(\log R)\), hence \(\ell\sim2\sqrt{sR}\to0\). The lower interval and compact exclusion are exactly as in the preceding proof.

At a shifted PSD boundary the true kernel's tail energy is \(O(s^{10})\) times the squared finite head norm. The finite head vector is \(o(1)\) from the negative rank-two mode, so the kernel is simple and the derivative is
\[
 -(\ell/(2s)+o(\ell/s))\|f_0\|^2
 +O(s^4+s^9)\|f_0\|^2<0.
\]
The derivative error follows from section 4; movement of the test vector contributes zero at the kernel. Every boundary crosses strictly downward, ruling out reentry. This proves shifted exact connectedness.

For the physical unshifted form use the exact positive-degree block
\[
 s_{n+1}(t,\delta)/(1+tq)
 =s_n(qt,q\delta)\left(1+\frac{\delta q^{n+2}}{1+tq}\right).
\]
It dominates the shifted form at \(\ell-s\) throughout the shifted interval. In the near-transition amplitude window the finite smallest eigenvalue derivative is \(\le-c\ell/s\); integrating back one step from the PSD point at \(\ell\) yields a gap \(c\ell\) at \(\ell-s\), with the complementary eigenvalues \(1-o(1)\). Its small eigenvector has constant-coordinate projection \(O(s^{10})\), by the constant-column bound above and its eigenvalue equation. In the physical direct-sum coordinates \(f=a_0+xG/\sqrt{\alpha C_t}\) of the earlier proof, \(\alpha=K/(z+\rho)\), \(C_t=(1+t)(1+tq)\), the actual constant coupling differs from the baseline \(r=\sqrt{\alpha C_t}X^{-1}\) by \(O(s^{10})\). Indeed it is the shifted \(L_{s(t,\delta)}(G)\) times \(\sqrt{(K/z)/(1+tq)}\), uniformly bounded; the baseline norm comparison under size bias gives the stated error. Now \(r\) is \(O(\sqrt{s})\) from a constant, with norm at most \(\sqrt\alpha\), and its projection on the small eigenvector is \(O(\sqrt{s})\). The constant/complement block has fixed positive gap since \(\alpha\le1/2+o(1)\) in transition. Absorbing the small-eigenvector coupling costs only \(O(s)=o(\ell)\), leaving finite unshifted gap \(c'\ell\).

Away from transition the shifted finite form at \(\ell-s\) has a fixed gap. To avoid using that gap alone for the constant coupling, split \(G=x e_0+G_\perp\). The constant-column estimate gives \(1+O(s^{10})\) on \(e_0\) and \(O(s^{10})\) coupling to \(G_\perp\), whose block has a fixed gap. The actual unshifted constant coupling is a constant multiple of \(e_0\) of magnitude at most \(\sqrt\alpha+o(1)\), plus \(O(\sqrt{s})\) on \(G_\perp\), with \(\alpha\le20/21+o(1)\). Completing the square first on \((a_0,x)\) and then on \(G_\perp\) gives a fixed positive unshifted gap. This supplies the explicit away-from-transition argument also in the previous manuscript.

The infinite unshifted transfer has finite and hence all-degree cross bound \(O(\sqrt{s})\) from the baseline constant-tail coupling plus \(O(s^5)\) and the \(O(s^{10})\) residuals. The additional dilated positive-degree block term costs only \(\delta\) times fixed polynomial dilation factors and is included in the choice of \(A\). Its infinite tail has a fixed relative gap. Completing the square costs \(O(s)\), smaller than the finite head gap, which is \(c'\ell\) at transition and fixed away from it. Both normalized positivity and coercivity follow by the same compact Gaussian perturbation argument. The full physical endpoint is therefore the shifted endpoint, uniformly all \(K\).

At the endpoint \(t\to1\), so the \(O(1)\) in (29) sharpens to \(\tfrac12\log(2\pi)+o(1)\). Solving with \(B\sim4R\) yields (24).

## 6. Uniform near-unit statement

For any putative counterexample sequence \(s\to0,\ R\ge A L\), pass to a subsequence on which \(sR\to0\), \(sR\to H_0\in(0,\infty)\), or \(sR\to\infty\). The first case is excluded by the present proof, the second by the [bounded-H exact theorem](bounded-H-full-connectedness-agent27.md), and the third by [Agent 20's full supercritical theorem](near-unit-mixture-connectedness-agent20.md). This proves existence of one sufficiently small upper bound on \(s\) for all \(\rho\ge s^{-A}\). The same subsequence argument gives uniform validity in physical \(K\). The subcritical expansion (24) is uniform along all \(R\ge A L,\ sR\to0\).

Thus the remaining near-unit regime is at most a fixed power of \(1/s\), rather than all polynomial growth. The quantitative restriction is presently the fixed polynomial losses in the finite expansion and the cross-localization cutoff, not a failure of the saddle asymptotics. Removing those losses is a concrete route to smaller exponents.
