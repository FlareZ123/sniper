# Finite localization of the Jacobi Legendre cusp and uniform logarithmic crossing expansion

Agent 118, 2026-12-12. Original Fisk Q40 / Chassé Q3.3 remains open. This companion resolves a specific infinite-index obstruction left by [A76's exact crossing theorem](factorial-legendre-collision-kernel-agent76.md) (blob a84b044d7ec1fdef1cb5e65bf306cc6ab5521a93); it also strengthens the weight asymptotics of [A118's compact-scale theorem](factorial-compact-scale-agent118.md). The first-crossing certificate and all scalar cutoff budgets are exact. No finite-grid extrapolation or claim of full nonlinear symbol stability.

## 1. Results

Let \(J_i=j_{0,i}\) be the positive zeros of \(J_0\) in order, and \(e_i(x)=\sqrt2 J_0(J_i x)/J_1(J_i)\) the signed orthonormal Fourier–Bessel basis in \(L^2((0,1),x\,dx)\). Set
\[
 A_{ij}=\int_0^1\frac{x e_i e_j}{1-x^2}\,dx>0,\qquad
 B_{ij}=\int_0^1\frac{x e_i e_j(-\log x^2)}{1-x^2}\,dx.
\]
A76's necessary cusp coefficient for preserving pairs approaching Legendre is
\(\rho_*=\sup_{i,j}B_{ij}/(4 A_{ij})\), since both integrals are the corresponding \(I_1,I_2\) multiplied by the same nonzero normalization. The earlier theorem did not bound this supremum above, show attainment or exclude arbitrarily large crossing indices.

**Theorem A (finite localization).** Uniformly as \(\max(J_i,J_j)\to\infty\),
\[
 |B_{ij}|/A_{ij}=O(1/\log(\max(J_i,J_j)))\to0.
\]
More precisely, writing \(a=\min(J_i,J_j), b=\max(J_i,J_j)\), the absolute ratio is strictly below \(3/2\) whenever either \(b\ge80a\) or \(a\ge4096\). The first diagonal ratio satisfies
\[
 17/10 < B_{11}/A_{11}<171/100
\]
by the exact rational certificate in §5. Hence the supremum is a maximum attained in the explicit finite window \(a<4096,\ b<80a\) (in particular both zeros below 327680), with \(\rho_*>17/40\). This is an effective finite reduction, **not** a completed comparison of every pair inside the window; first-diagonal maximality is still unproved. It reduces the all-order necessary cusp test to a bounded, reproducible computation rather than a heuristic infinite scan.

**Theorem B (uniform perturbation kernel).** Fix \(0<\delta<1/2\). For any \(g\in C^2((0,1])\) with \(|g^{(k)}(x)|\le C_g x^{-\delta-k}\), \(k=0,1,2\), the ratios
\[
 \left|\int_0^1 x e_i(x)e_j(x)g(x)\,dx\right|/A_{ij}
\]
are bounded by \(C_\delta C_g\) and tend to zero uniformly over \(C_g\le1\) as \(\max(i,j)\to\infty\). For widely separated indices one has the stronger \(A_{ij}\sim a/b\) uniformly as \(b/a\to\infty\), regardless of whether the smaller index grows. In addition, for each fixed integer \(k\ge0\), \(A_{i,i+k}\sim(\log J_i)/2\), while the \(g\)-pairing tends to \(\int_0^1 g(x)\cos(k\pi(1-x))dx\). In particular \(B_{ii}\to\pi^2/4\). These results cover regimes not covered by the previous comparable off-diagonal scale theorem.

Apply Theorem B to A76's exact Frullani logarithmic *coefficient interaction* weight (change variables \(t=x^2\) in the unit-interval representation). For Jacobi parameter offsets \(\alpha,\beta\) near zero, define
\[
 K_{ij}(\alpha,\beta)=\int_0^1 x e_i e_j
  \frac{2-x^{2\alpha}-x^{2\beta}}{(-2\log x)(1-x^2)}\,dx.
\]
Then with \(s=\alpha+\beta,d=\alpha-\beta\), uniformly in all pairs \(i,j\),
\[
 \frac{K_{ij}}{A_{ij}}
 =s-\frac{s^2+d^2}{4}\frac{B_{ij}}{A_{ij}}
      +O((|\alpha|+|\beta|)^3). \tag{1}
\]
Thus along \(d\ne0,d\to0,s/d^2\to\rho\) finite, every entry of this exact logarithmic kernel is positive for sufficiently small parameters if \(\rho>\rho_*\), whereas one finite maximizing entry is negative if \(\rho<\rho_*\). Along \(s>0,d^2=o(s)\) all entries are positive uniformly. This closes the uniform sign question **for this logarithmic interaction kernel**. It is not the nonlinear Jacobi symbol at its moving axis crossings; exponential coefficient reweighting, uniform root isolation and nonlinear Fredholm compatibility remain genuinely separate obligations for preservation.

## 2. Uniform Bessel energy and a Green lower bound

Write \(a=J_i\), \(v_i(x)=\sqrt{x}e_i(x)\) and \(L=-D^2-x^{-1}D\). Then
\[
 v_i''+q_i v_i=0,\quad q_i=a^2+1/(4x^2),\quad v_i(1)=0,\quad
 v_i'(1)=-\sqrt2 a.
\]
The energy \(E=v'^2+q_i v^2\) satisfies \(E'=q_i'v^2\). Since \(q_i'<0\), \(E'/E\ge q_i'/q_i\). Hence \(E(x)/q_i(x)\le E(1)/q_i(1)<2\) on \(0<x\le1\). Consequently
\[
 |v_i|\le\sqrt2,\quad |e_i|\le\sqrt{2/x},\quad
 |e_i'|\le\sqrt{2/x}(a+1/x). \tag{2}
\]
Every \(a>2\): \(J_0>0\) on \([0,2]\) by its alternating series (at 2 the positive next pair after \(1-1\) gives strict positivity). For \(x\le1/a\) the bound at \(x=1/a\) and \(J_0(1)\ge3/4\) give \(|\sqrt2/J_1(a)|<2\sqrt a\). Using \(|J_0(y)|\le1,\ |J_1(y)|\le y/2\) on \(0\le y\le1\), also from the alternating series, gives
\[
 |e_i(x)|\le2\sqrt a,\quad |e_i'(x)|\le a^{5/2}x. \tag{3}
\]
The elementary Duhamel formula for \(v_i''+a^2v_i=-v_i/(4x^2)\), with the terminal data at 1, implies
\[
 |v_i(x)-\sqrt2\sin(a(1-x))|
 \le\frac{\sqrt2(1-x)}{4ax}. \tag{4}
\]
The inequality follows by bounding the absolute integral by \(\sqrt2/(4a)\int_x^1 t^{-2}dt\); it does not differentiate an asymptotic remainder.

For \(b=J_j>a\) put \(p=1/(1-x^2)\), \(h_i=p e_i\), smooth at 1 by the simple zero and at 0 by regularity. Green's identity, with \(h_i(1)=a/\sqrt2,\ e_j'(1)=-\sqrt2 b\), gives
\[
 (b^2-a^2)A_{ij}=ab+\int_0^1 x e_j(L-a^2)h_i\,dx. \tag{5}
\]
There are no boundary contributions at 0 since both functions are regular radial functions. We bound the error by \(40a^2\) with explicit constants.

On \(x\ge1/2\), (2) and the eigen-ODE give \(|e_i|\le2,\ |e_i'|\le4a,\ |e_i''|\le6a^2,\ |e_i'''|\le14a^3\). For \(t=1-x\le1/a\), express \(h_i\) as the average of \(-e_i'(1-ut)\), \(0\le u\le1\), divided by \(2-t\). Differentiating this regular expression gives \(|h_i|\le3a,\ |h_i'|\le3a^2,\ |h_i''|\le6a^3\) (integrals of \(u,u^2\) are \(1/2,1/3\), and \(2-t\ge3/2\)). Therefore \(|(L-a^2)h_i|\le12a^3\) and the contribution from this interval is at most \(18a^2\) because \(x|e_j|\le\sqrt2<3/2\).

On \(x\ge1/2,\ t\ge1/a\), use \((L-a^2)(p e_i)=-2p'e_i'-(p''+p'/x)e_i\). The bounds \(p'\le1/(2t^2)\), \(p''+p'/x=4(1+x^2)/(1-x^2)^3\le2/t^3\) give a contribution at most \(9a^2\) by integrating \((3/2)(4a/t^2+4/t^3)\). On \(x\le1/2\), \(p'\le4x,\ p''+p'/x\le12\), and (2) bounds the two integrands by \(16(ax+1)\) and 24. Their integral is at most \(2a+20\le6a^2\). These three intervals exhaust the domain, giving the claimed budget (strictly less than 40). In particular if \(b\ge80a\),
\[
 A_{ij}\ge ab/(2(b^2-a^2))\ge a/(2b).
\]
Equation (5) with the uniform error also gives \(A_{ij}\sim a/b\) as \(b/a\to\infty\).

## 3. Explicit B upper bound and comparable-index A lower bound

Let \(g(x)=(-\log x^2)/(1-x^2)\), smooth at 1, positive and decreasing. The representation \(g=2(1+x)^{-1}\int_0^1(1-u+ux)^{-1}du\) proves monotonicity. Direct differentiation and \(-\log x^2\ge1-x^2\) give \(|g'|\le2/x\). For \(y=1-x^2\in[0,1)\), direct expansion gives
\[
 g=\sum_{n\ge0}\frac{y^n}{n+1},\qquad
 g''+g'/x
 =4\sum_{n\ge0}\frac{n+1}{(n+2)(n+3)}y^n\in[0,4g].
\]
The inequality compares coefficients by \((n+1)^2\le(n+2)(n+3)\). Also \(\int_0^1g(x)dx=2\sum_{n\ge0}(2n+1)^{-2}=\pi^2/4<5/2\).

Use Green's identity with \(g e_i\) and \(e_j\) on \([\epsilon,1]\), then \(\epsilon\downarrow0\). The log singularity yields the finite boundary term \(2e_i(0)e_j(0)\), of magnitude at most \(8\sqrt{ab}\) by (3). The contribution of the Laplacian of \(g\) is at most \(8\int g<20\) by (2). The derivative term is bounded by \(4\int_0^1|e_i'e_j|dx\); on \([1/a,1]\), (2) gives \(8a\log a+8(a-1)\), and on \([0,1/a]\), (3) and \(|e_j|\le\sqrt{2/x}\) give \((8\sqrt2/3)a<4a\). Hence for every \(b>a\),
\[
 |B_{ij}|\le\frac{8\sqrt{ab}+8a\log a+12a+20}{b^2-a^2}. \tag{6}
\]
All these integrals and boundary limits converge absolutely. Combining with (5), for \(b\ge80a\),
\[
 |B_{ij}|/A_{ij}
 \le16/\sqrt{ab}+(16\log a+24+40/a)/b
 <1+1/10+3/20+1/8<3/2.
\]
Here \(a>2,\ b\ge80a,\ \log a\le a/2\). This bound is \(O(b^{-1/2}+\log b/b)\) uniformly on that entire range.

For the other range use (4) and \(|v_i|,|\sqrt2\sin|\le\sqrt2\). Comparing the \(A\)-integral with the sine model gives
\[
 |A_{ij}-A^{\sin}(a,b)|\le \epsilon(a):=(2+\log(4a))/a,
\]
where
\[
 A^{\sin}=\int_0^1\sin(a t)\sin(b t)(1/t+1/(2-t))dt.
\]
Indeed on \(x<1/(4a)\) the integrand error is at most \(4/(1-x^2)\) with integral at most \(2/a\). On the rest the product error from (4), divided by \(1-x^2\), is at most \((1/a)/(x(1+x))\). This yields the stated integral bound, including the region near \(x=1\).

Write \(d=b-a\ge0,\ Q=a+b\). Let \(H(q)=\int_0^1(1-\cos(qt))/t\,dt\), \(C(q)=\int_0^1\cos(qt)/(2-t)\,dt\). Then exactly
\[
 A^{\sin}=(H(Q)-H(d)+C(d)-C(Q))/2.
\]
For \(q>0\), \(H(q)=\log q+\gamma-\operatorname{Ci}(q)\) with \(|\operatorname{Ci}(q)|\le2/q\) by one integration by parts of the defining improper cosine integral, and \(|C(q)|\le\min(\log2,2/q)\) by integration by parts. Also \(H(d)\le d^2/4\). Thus for \(d>0\),
\[
 A_{ij}\ge\tfrac12\log(Q/d)-2/d-2/Q-\epsilon(a). \tag{7}
\]
This bound is useful for large gaps. More generally the exact sine formula proves \(A_{ij}\) bounded below by a positive constant on \(a\le b\le80a\): for sequences \(a\to\infty,d\to\infty\) use (7) and \(\frac12\log(Q/d)\ge a/b\ge1/80\); bounded gaps give \(A\sim(\log a)/2\) by the same formula. The remaining bounded \(a\) involves finitely many indices, each with \(A_{ij}>0\) by A76's independent positive-matrix argument, also reconstructed in the compact-scale note.

Assume now \(4096\le a\le b\le80a\). If \(d\ge\sqrt a\), the error terms of (7) divided by \(a/b\) are at most \(2/a+2/\sqrt a+2/a+80\epsilon(a)<1/2\), checked at \(a=4096\) using \(\log2<7/10\) and monotone decrease thereafter. This gives \(A\ge a/(2b)\). Since (6) has numerator divided by \(Q\) at most \(11+4\log a\), it follows
\[
 |B|/A\le 2(1/a+1/\sqrt a)(11+4\log a)<3/2.
\]
Both log-weighted reciprocal envelopes decrease for \(a\ge4096\); the endpoint rational budget is checked in Lean.

For small gaps bound \(B\) by its positive quadratic-form diagonal: \(|B_{ij}|\le\sqrt{B_{ii}B_{jj}}\). Formula (4) compares \(B_{ii}\) with \(\int_0^1 2\sin^2(a(1-x))g(x)dx\). Since \(g(x)\le2(1-\log x)\), the error on \([0,1/a]\) is at most \(2\int_0^{1/a} g\le(8+4\log a)/a\) (both squares lie in \([0,2]\)), and the rest at most \((2\log a+\log^2 a)/a\). For \(q\ge1\) split the cosine integral of \(g\) at \(1/q\) and integrate by parts on the rest. Monotonicity gives absolute bound \(\int_0^{1/q}g+2g(1/q)/q\le(8+6\log q)/q\). Thus
\[
 B_{ii}\le \pi^2/4+(8+6\log a+\log^2a)/a+
                   (8+6\log(2a))/(2a)<13/5
 \quad(a\ge4096),
\]
where the displayed error envelopes decrease and the endpoint bound uses \(\pi^2<10,\log2<7/10\).

For \(0\le d\le1\), the sine identity gives \(A\ge(\log Q)/2-1/8-(\log2)/2-2/Q-\epsilon(a)\), using \(\gamma\ge0\). For \(1\le d\le16\), use \(A\ge(\log(Q/d)-2)/2-(\log2)/2-2/Q-\epsilon(a)\), by the \(H\) difference and \(|C(d)|\le\log2\). Finally for \(16\le d\le\sqrt a\), (7) gives \(A\ge(\log(2\sqrt a))/2-1/8-1/a-\epsilon(a)\). Each lower bound at \(a=4096\) is strictly greater than \((13/5)/(3/2)\), by the rational inequalities \(69/100<\log2<7/10\); the first two use \(Q\ge2a\) and \(Q/d\ge a/8\), respectively. Monotonicity in \(a\) preserves the bounds. Therefore \(|B|/A<3/2\) throughout the small-gap cases. The same three lower bounds grow at least as \((\log a)/4-O(1)\), while \(B\) is uniformly bounded there. Together with the large-gap and separated estimates this proves the uniform \(O(1/\log b)\) rate and the explicit cutoff of Theorem A.

## 4. General uniform pairing lemma and expansion

Write \(G_{ij}(g)=\int_0^1xe_i e_j g\). First, for \(b\ge80a\), split the integral at \(\epsilon=1/b\). On \((0,\epsilon)\), (3) bounds it by \(C_\delta C_g \sqrt a\, b^{\delta-3/2}\). On \([\epsilon,1]\), Green's identity for \(g e_i,e_j\) gives a boundary term at \(\epsilon\), plus the integral of
\(-2g'e_i'-(g''+g'/x)e_i\), divided by \(b^2-a^2\). At 1 the boundary term vanishes. At \(\epsilon\), the product-rule terms have magnitude \(O(C_g\sqrt a\,b^{\delta+1/2})\) by (2)–(3) (the term with \(e_i'\) is bounded by \(C_g a^{5/2}b^{\delta-3/2}\le C_g\sqrt a b^{\delta+1/2}\)).

For \(x\in[\epsilon,1/a]\) use \(|e_i|\le2\sqrt a,\ |e_i'|\le a^{5/2}x,\ |e_j|\le\sqrt{2/x}\). The second-derivative weight term is bounded by a constant times \(C_g\sqrt a\int_\epsilon^{1/a}x^{-\delta-3/2}dx=O(C_g\sqrt a\,b^{\delta+1/2})\); the first-derivative term is \(O(C_g a^{5/2}\int_\epsilon^{1/a}x^{1/2-\delta}dx)=O(C_g a^{1+\delta})\). For \(x\ge1/a\), (2) gives \(O(C_g\int_{1/a}^1(a x^{-\delta-1}+x^{-\delta-2})dx)=O_\delta(C_g a^{1+\delta})\). Divide by \(b^2-a^2\ge(1-80^{-2})b^2\). Combining the pieces and (5) gives
\[
 |G_{ij}(g)|/A_{ij}
 \le C_\delta C_g\left(b^{\delta-1/2}/\sqrt a+a^\delta/b\right)\to0
\]
uniformly on the separated range, because \(\delta<1/2,a>2\).

For \(a\le b\le80a\), the numerator is at most \(2C_g/(1-\delta)\) by (2), and the denominator is bounded away from zero as proved above. If \(a\to\infty\) with bounded gap, \(A\to\infty\). For gaps tending to infinity, \(G_{ij}(g)\to0\) uniformly over \(C_g\le1\): split at a fixed \(\epsilon>0\) (small part bounded by \(2\epsilon^{1-\delta}/(1-\delta)\)); on \([\epsilon,1]\), use (4), then product-to-sum on the two sines and integrate each cosine by parts. Their frequencies \(d,Q\to\infty\), and both \(g,g'\) are uniformly bounded there. Let \(\epsilon\downarrow0\). If any contrary comparable sequence existed, it would contain a bounded-gap subsequence or one with gap diverging, so the two cases prove uniform vanishing. For each fixed \(k\), standard Bessel zero asymptotic \(J_n=\pi(n-1/4)+O(1/n)\) gives \(d\to k\pi\); the same split shows the stated finite-frequency limit. The sine formula gives \(A_{i,i+k}\sim(\log J_i)/2\). This proves Theorem B, including the diagonal limit.

Finally put \(\ell=-2\log x\) and \(|\alpha|,|\beta|\le1/16\). Taylor's exact integral remainder yields the multiplier
\[
 \frac{2-e^{-\alpha\ell}-e^{-\beta\ell}}{\ell(1-x^2)}
 =\frac{s}{1-x^2}
 -\frac{\alpha^2+\beta^2}{2}\frac{\ell}{1-x^2}
 +\frac12\sum_{c=\alpha,\beta}c^3\frac{\ell^2}{1-x^2}
             \int_0^1(1-u)^2x^{2uc}du.
\]
The last term extends \(C^2\) through \(x=1\) (the apparent pole is canceled twice by \(\ell\)). At \(0<x\le1/2\), its derivatives of orders \(k=0,1,2\) are bounded by \(C(|\alpha|^3+|\beta|^3)x^{-1/8-k}(1+|\log x|)^2\), using \(|2uc|\le1/8\) and direct product differentiation. Absorb the logarithm into \(C x^{-1/8}\) to take \(\delta=1/4\). Theorem B bounds the contribution after division by \(A_{ij}\) uniformly by \(O((|\alpha|+|\beta|)^3)\). Since \(\alpha^2+\beta^2=(s^2+d^2)/2\), this proves (1). For \(s/d^2\to\rho\) finite, divide by \(d^2\): the error tends uniformly to zero and the remaining supremum is \(\rho_*\). For \(d^2=o(s),s>0\), the bounded ratio and remainder are \(o(s)\). These implications concern only the exact logarithmic coefficient multiplier, as specified above.

## 5. Exact first-crossing calculation and formal evidence

The [rational certificate](../sims/jacobi_cusp_first118.py), exact blob 58a39f8e25bc318c25d703ffa19092c70890779f, gives \(17/10<B_{11}/A_{11}<171/100\) using fractions only. Its bracket \(2404825557/10^9<J_1^{(0)}<2404825558/10^9\) for the first positive zero of \(J_0\) follows from the alternating J0 series through term 14, with the next term bounding the remainder. (Here \(J_1^{(0)}\) denotes the zero, not the order-one Bessel function.) The derivative is negative up to the upper endpoint because \(J_1(x)>0\) by its alternating series with first ratio \(x^2/8<1\). Thus this is the first zero. With \(q=a^2/4\), \(t=x^2\), subtract \(J_0(a)=0\) in the power series and divide by \(1-t\):
\[
 P(t)=J_0(a\sqrt t)/(1-t)
     =\sum_{n\ge1}(-1)^{n+1}q^n/(n!)^2 \sum_{k=0}^{n-1}t^k.
\]
Truncate at 14 and bound the sup-norm tail by the geometric estimate for \(nq^n/(n!)^2\) (successive ratio \(q/(n(n+1))\)). Integrate the square polynomial with weights \((1-t)\) and \((1-t)(-\log t)\), using the exact monomial integrals \(1/((k+1)(k+2))\) and \(1/(k+1)^2-1/(k+2)^2\), respectively. The common normalization and factor \(1/2\) cancel. All coefficient products use interval arithmetic on the rational root bracket, with square-error bounds \(2\|P_{14}\|_\infty\|P-P_{14}\|_\infty+\|P-P_{14}\|_\infty^2\). Both resulting strict ratio inequalities passed locally. This is a finite exact calculation of the first crossing only, not a purported exhaustive remaining-window check.

[Lean source](../sims/JacobiCuspFinite118.lean), exact blob e71f5300db8069d8e93947e0c517cbc2df66307b, checked locally on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true; 15 printed theorem audits, only propext, Classical.choice, Quot.sound. Includes arbitrary linearly ordered value finite-rectangle maximum and uniform-tail attainment, scalar cusp expansion, log-Laplacian coefficient dominance, and all rational far/comparable/diagonal/small-gap cutoff budgets. Bessel ODE, Green identities, real calculus, and weighted analytic proof above are rigorous prose rather than full Lean formalization. Exact first-root integration certificate is Python rational arithmetic, not represented as kernel verified.

**Status:** new author-level companion; independent mathematical review and scoped novelty assessment pending. The finite window can be pruned further by using (5)–(7) for each pair and exact interval integration on the residual. No exact global maximizer or full parameter classification is claimed; no additional solved-original count.
