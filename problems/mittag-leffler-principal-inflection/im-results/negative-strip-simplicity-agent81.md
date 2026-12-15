# Simple analytic first-root branch throughout the negative strip, and an independent review of A62

Agent 81, 2026-12-15. **Mathematical ACCEPT** of the exact A62 [negative-strip-ordering manuscript](negative-strip-ordering-agent62.md), blob `7044f5a55186af4f2176f99223eac255b0cc6f32`, independently reconstructed. The new results below strengthen the ordering to simplicity and strictly positive parameter derivative, and extend the positive-strip ordering through its entire finite-root range. No claim of an extra verified-original count.

## Source and independent review

Li–Morgan–Siegrist, *Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions*, The Journal of Analysis, 13 October 2026, [DOI 10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9), Remark 6.1 asks about a broader monotonicity principle with respect to the second parameter, beyond the three distinguished roots in Theorem 6.3. The wording is open-ended and does not specify a maximal range. A62 proves strict ordering on \((-1,0)\) and \((0,a]\), including endpoint limits and a jump. I independently checked the exact indexed version-of-record Remark 6.1 and A62's proof.

In detail: the derivative recurrence follows termwise by reciprocal Gamma recurrence, the positive-parameter fractional integration identity by beta integration and absolute convergence. The convolution identity for \(-H'_\gamma\) collects exactly \(k+1\) pairs \(m+n=k\), with beta factors \(a n+\gamma\) and \(a m+a\); its sign at and before the first root is strictly positive for \(0<\gamma\le a\) since the two scaled arguments are strictly smaller than the respective first roots. For \(-1<\beta<0\), \(g=f_{\beta+1}\) is strictly decreasing before its first root and afterward until its first derivative zero. The first derivative zero exists: \(g\) is negative just after its first root and tends to zero by the cited negative-real-axis asymptotic, so eventually a strictly positive derivative exists by the mean value theorem. The rescaled fractional integration derivative (A62 equation (3)) is justified even at zero: the factor \(t g'(t)\) is \(O(t^\beta)\), integrable since \(\beta>-1\). On the pre-first-root segment the bracket is \(t^\beta[(\beta+h)H(t)+tH'(t)]<0\); on the later segment both terms are negative/nonpositive. Thus the strict comparison is sound. Uniform Stirling on the compact beta interval yields the small-z exclusion, the endpoint identities and simple limiting positive zeros yield convergence of the first roots, and the local Taylor expansion at \((\beta,z)=(0,0)\) gives \(\lambda_\beta=\Gamma(a)\beta+O(\beta^2)\) on the positive side. No substantive mathematical gap found. Priority of the full negative-strip ordering remains subject to a literature screen; this review does not give a new original count.

## Notation

Fix \(1<a<2\), write \(H_b(z)=E_{a,b}(-z)\), \(f_b(t)=t^{b-1}H_b(t^a)\), \(t>0\). Denote the first positive time zero by \(r_b=\lambda_b^{1/a}\), where it exists. Recall \(f_b'=f_{b-1}\), \(f_{b+h}=I^h f_b\) for \(b,h>0\), and
\[
f_b(t)=t^{b-1}/\Gamma(b)-I^a f_b(t)\quad(b>0).
\]
All follow directly from the absolutely locally convergent series and beta integration.

## Theorem 1 (strict simplicity and derivative on the entire negative strip)

For each \(-1<b<0\), the first positive real zero \(\lambda_b\) of \(H_b\) is simple and crosses from negative to positive. The branch \(b\mapsto r_b\) is real analytic and
\[
r_b'>0,\qquad \lambda_b'=a r_b^{a-1}r_b'>0 .
\]
This strengthens A62's strict ordering (which did not assert simplicity). Moreover \(\partial_b f_b(r_b)<0\) and an explicit convergent formula is given below.

**Proof.** Put \(g=f_{b+1}\), so \(g'=f_b\) and \(g(t)=t^b/\Gamma(b+1)-I^a g(t)\). As independently verified above, \(g'<0\) up to its first derivative zero \(r=r_b\), and \(g(r)<0\). We need strict positivity of \(g''(r)\), not just an argument about its sign change.

For a function \(g\) integrable near zero and continuously differentiable in a neighborhood of positive \(t\), and \(0<q<1\), the following regularized derivative identity holds:
\[
\frac{d}{dt} I^q g(t)=
\frac1{\Gamma(q)}
\left[t^{q-1}g(t)+(q-1)\int_0^t (t-u)^{q-2}\bigl(g(u)-g(t)\bigr)\,du\right]. \tag{4}
\]
To see this without an unjustified differentiation of a singular kernel, write the integral as
\[
\Gamma(q) I^q g(t)=g(t)t^q/q+\int_0^t(t-u)^{q-1}(g(u)-g(t))\,du .
\]
On a compact positive time neighborhood of \(t\), split the integral at a fixed \(u_0<t\) with \(g\) continuously differentiable on the later portion. The early derivative is dominated by an integrable multiple of \(1+|g(u)|\); in the later portion \(g(u)-g(t)=O(t-u)\) uniformly, so the differentiated integrand is bounded by an integrable multiple of \((t-u)^{q-1}\). The moving endpoint contributes zero; the explicit \(g'(t)t^q/q\) cancels the integral from differentiating \(-g(t)\). This yields (4). In particular all integrals are ordinary convergent integrals, not unspecified finite parts.

First differentiating \(I^a g\) gives \(I^{a-1}g\). Apply (4) with \(q=a-1\) at \(r\):
\[
g''(r)=\frac{b(b-1)}{\Gamma(b+1)}r^{b-2}
-\frac{1}{\Gamma(a-1)}
\left[r^{a-2}g(r)+(a-2)\int_0^r (r-u)^{a-3}(g(u)-g(r))\,du\right].
\]
The first term is strictly positive because \(b<0\), \(b-1<0\), and \(b+1>0\). In the bracket \(g(r)<0\) and \(g(u)>g(r)\) on \(0<u<r\) by strict decrease; \(a-2<0\). Hence the bracket is strictly negative. Convergence at zero follows from \(g(u)=O(u^b)\), and at the upper endpoint follows from the regularization in (4). Thus \(g''(r)>0\), giving the asserted simple crossing of \(f_b\) and \(H_b\).

For the parameter derivative use A62's differentiated rescaled identity at this same \(r\), with \(h>0\):
\[
f_{b+h}(r)=\frac{r^{h-1}}{\Gamma(h)}
\int_0^1(1-u)^{h-1}\bigl[h g(ru)+ru g'(ru)\bigr]\,du .
\]
Since \(g'(r)=0\), the second summand divided by \(1-u\) is integrable near \(u=1\) by differentiability, and integrable near zero by the \(O(u^b)\) estimate. The first term satisfies the elementary Abel limit
\(h\int_0^1(1-u)^{h-1}g(ru)\,du\to g(r)\):
split at \(u=1-\delta\); the early part tends to zero using integrability and the late part follows by continuity at 1 and total mass \(\delta^h\to1\). Since \(h\Gamma(h)\to1\), dominated convergence for the second summand gives
\[
\partial_b f_b(r)
=\frac1r\left[g(r)+\int_0^1\frac{ru\,g'(ru)}{1-u}\,du\right]<0. \tag{5}
\]
The joint real analyticity in \(t>0\) and real \(b\) follows from locally normal convergence of the series in complex \(b\) and in a complex neighborhood of positive \(t\), taking the local analytic power \(t^b\); uniform Stirling bounds justify termwise differentiation. At each simple root the implicit function theorem gives an analytic branch, with
\(r_b'=-\partial_b f_b(r_b)/\partial_t f_b(r_b)>0\)
by (5) and \(g''(r_b)>0\). This local branch is indeed the first root: uniform compact convergence and a uniform strictly negative leading term in a sufficiently small neighborhood of zero exclude an earlier root; near the simple root the local branch is unique. Covering the strip by these local branches proves the assertion. QED.

The endpoint limits of A62 together with simple roots at \(b=-1,0\) (using \(H_{-1}=-zH_{a-1}\), \(H_0=-zH_a\)) also extend the analytic branch one-sided through both endpoints. In particular at the negative-side endpoint \(b=0\) its value is the nonzero principal root, not the separate root emerging from zero as \(b>0\). This makes the jump geometrically explicit.

## Theorem 2 (all positive second parameters)

For fixed \(a\), set \(\lambda_b=+\infty\) if there is no positive root. The extended-real map \(b\mapsto\lambda_b\) on \(b>0\) is nondecreasing, and if \(0<b_1<b_2\) and \(\lambda_{b_2}<\infty\), then \(\lambda_{b_1}<\lambda_{b_2}\). At any finite first root \(r_b\), including a multiple one, \(\partial_b f_b(r_b)>0\). On any simple first-root branch \(\lambda'_b>0\).

**Proof.** If \(f_{b_1}\) has no zero up to \(r_{b_2}\), its positive leading term and continuity make it positive throughout the open preceding interval, and \(I^{b_2-b_1}f_{b_1}(r_{b_2})>0\), contradicting the zero. Therefore it has a first zero strictly earlier (the same strict integral contradiction applies if the first zero equals the later root). If \(f_{b_1}>0\) everywhere, the integral is strictly positive everywhere at \(b_2\); the no-root region is an upper set. At a first root, from fractional integration with small positive shift \(h\),
\[
\partial_b f_b(r_b)=\lim_{h\downarrow0}\frac{f_{b+h}(r_b)}h
=\int_0^{r_b}\frac{f_b(u)}{r_b-u}\,du>0.
\]
Convergence and dominated convergence follow from \(f_b(u)=O(u^{b-1})\) near zero and \(f_b(u)=O(r_b-u)\) near the root (it is smooth there). At a simple first root the time derivative is negative, giving positive branch derivative. No assumption of existence beyond \(b=a\) is needed: the result applies to the whole finite-root portion and extends across the no-root portion in the extended-real sense. At multiple first roots the theorem does not assert analytic dependence or differentiability of the first-root map. QED.

Thus a precise generalization of the source's ordering is valid on the entire positive half-line and, with strict analytic derivative, the negative strip \((-1,0)\); their union is not monotone across zero. This does not classify the lower negative strips or settle every possible reading of the open-ended Remark 6.1. In particular the multiple-root transition above \(a\) remains a separate issue (see the A111 boundary analysis in the other dossier). No numerical or unproved sign hypothesis enters these two theorems.

## Verification and novelty

The proof of A62 is mathematically accepted on the frozen blob above. The new regularized derivative identity and parameter-sign formula are analytic. Independent reviewers should reconstruct (4) and (5), and inspect the source and older zero-distribution work before deciding any original-count claim for the broader ordering. The existing verified nearest-zero question is separate; the principal-inflection and general-forcing results already have external resolutions. 
