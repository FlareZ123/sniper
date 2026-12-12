# Two exact necessary conditions and an affirmative phase family for Csordas–Escassut Open Problem 3.3

Agent 44, 2026-12-12. **Partial progress on the broader problem 3.3, not a separate complete-original record.**

The source is Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005), 331–345, Open Problem 3.3 p.336 and Conjecture 3.5 p.337, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf (primary indexed text; PDF image unavailable). For nonzero real \(\phi\in LP\) of order <2, classify the symbols such that
\[
  L[\phi(\mu D)f](x)>0\quad(x,\mu\in\mathbb R,\ \mu\ne0)
  \quad\Longrightarrow\quad f\in LP
\]
for every \(f\in S(A)\), finite \(A\). Here \(D=d/dx\), \(L[g]=g'^2-gg''\). This manuscript proves:

* A necessary condition is \(\phi(0)\ne0\).
* A necessary condition is that \(\phi\) have infinitely many zeros.
* Every phase-shifted cosine with nonzero constant term, including all real translations and nonzero dilations of its frequency, has the desired property, conditional only on the exact winding-density proof of Conjecture 3.5 in this same dossier. The proof of the latter is adapted verbatim except for the explicit changes below.

The zero symbol is excluded by the LP definition; if allowed it satisfies the implication vacuously. These conclusions leave the general infinite-zero, nonzero-constant class unresolved.

## 1. Every zero at the origin defeats the implication

If \(\phi(w)=c_m w^m+c_{m+1}w^{m+1}+\cdots\) with \(m\ge1,c_m\ne0\), take \(f(z)=z^{m+1}+1\). This real polynomial belongs to S(A) for some finite A and has nonreal zeros. For every real \(\mu\ne0\),
\[
 \phi(\mu D)f(x)=(m+1)!\,[c_m\mu^m x+c_{m+1}\mu^{m+1}].
\]
The right side is a nonconstant real affine polynomial; its Laguerre expression is the positive square of its slope for all x. This rules out even infinite-zero symbols having a zero at 0.

## 2. Every finite-zero symbol fails, by a uniform explicit counterexample

A nonzero real LP symbol of order <2 with d finite zeros counted with multiplicity is \(C e^{bw}P(w)\), where P is a real polynomial with all real roots and degree d, \(b,C\in\mathbb R,C\ne0\). The constant and real translation \(e^{b\mu D}\) preserve strict positivity of the Laguerre expression, so it suffices to treat P.

Set \(a=100(d+1)\), and let
\[
 f(z)=(z^2+a^2)\cos z.
\]
It has nonreal zeros \(\pm ia\), all other zeros real; the genus-one product fits S(a), and f has order 1. For real \(\mu\ne0\), \(P(i\mu)\ne0\). The polynomial differential formula gives
\[
 P(\mu D)f(x)=\Re\{e^{ix}P(i\mu)Q_\mu(x)\},
\quad
 Q_\mu(x)=x^2+a^2+2R_\mu x+S_\mu,
\]
where \(R_\mu=\mu P'(i\mu)/P(i\mu)\) and \(S_\mu=\mu^2 P''(i\mu)/P(i\mu)\). Indeed commute the differential operator with the exponential \(e^{ix}\), Taylor-expand \(P(\mu D+i\mu)\), and note that derivatives of the quadratic vanish above order two.

If the roots of P are \(r_1,\ldots,r_d\), counted with multiplicity, then
\[
 R_\mu=\sum_j\frac{\mu}{i\mu-r_j},\qquad
 S_\mu=\sum_{j\ne k}\frac{\mu^2}{(i\mu-r_j)(i\mu-r_k)}.
\]
Since each \(|i\mu-r_j|\ge|\mu|\), we have the uniform bounds \(|R_\mu|\le d, |S_\mu|\le d(d-1)\) (also valid for d=0, with empty sums).

Put \(B=x^2+a^2\). The inequalities \(2a|x|\le B\) and \(a\ge100d\) give
\[
 |Q_\mu-B|\le 2d|x|+d^2\le (d/a+d^2/a^2) B\le B/50.
\]
Thus \(|Q_\mu|\ge(49/50)B>0\). Moreover
\[
 \left|\frac{Q_\mu'}{Q_\mu}\right|
 \le\frac{2|x|+2d}{(49/50)B}\le 2/a,
 \qquad
 \left|\frac{Q_\mu''}{Q_\mu}\right|\le 3/a^2,
 \quad
 |(\log Q_\mu)''|\le 7/a^2 .
\]
All bounds are independent of x and nonzero real \(\mu\), including either sign and arbitrarily large or small \(|\mu|\).

Write \(e^{ix}P(i\mu)Q_\mu(x)=M(x)e^{i\theta(x)}\), where \(M>0\) and \(\theta\) is a smooth lifted argument on the real line. Then \(g=P(\mu D)f=M\cos\theta\), \(\theta'\ge1-2/a\ge .98\), and \(|\theta''|,|(\log M)''|\le7/a^2\le .0007\). Direct differentiation (including at the zeros of g) gives
\[
 \frac{L[g]}{M^2}=(\theta')^2+\theta''\sin\theta\cos\theta-(\log M)''\cos^2\theta.
\]
It is at least \(.98^2-.0007/2-.0007>0\). Thus every finite-zero symbol fails the implication, with this explicit f. The f and a may depend on the degree d but not on \(\mu\). This proves the full finite-zero subclass, and is stronger than merely showing some finite polynomial symbol fails.

## 3. All nontrivial cosine phases with nonzero constant term succeed

Let \(\phi(w)=C e^{bw}\cos(cw+\vartheta)\), with \(C,b,c,\vartheta\) real, \(C c\ne0\), \(\cos\vartheta\ne0\). It is LP of order 1 with infinitely many real zeros. After ignoring the real translation, scaling the parameter \(y=c\mu\), and multiplying by a nonzero constant, the condition is the strict Laguerre inequality for
\[
 u_\vartheta(x,y)=\Re(e^{i\vartheta} f(x+iy)).
\]
Indeed the Taylor shift formula gives \(\cos(c\mu D+\vartheta)f(x)=\frac12(e^{i\vartheta}f(x+iy)+e^{-i\vartheta}f(x-iy))\). We prove the stronger no-double-zero version for y>0.

Use the proof [winding-density-agent44.md](winding-density-agent44.md), exact blob 24c47305d3051be11c627f3c2b86c9b59cee25a8. Replace its u,v everywhere by the real and imaginary parts of \(F=e^{i\vartheta}f\). The Cauchy–Riemann equations and logarithmic derivative are unchanged; although F itself is not real, the latter is identical to f'/f, so the top-line q<0 estimate, conjugate-pair sign argument, weak-type good-side selection and fixed-root lower bound for |q| are all unchanged. If F has a nonreal zero, the downward regular u=0 branch has |v| increasing away from zero just as before. If the branch approaches y=0 with bounded x, then \(u_\vartheta(x,0)=\cos\vartheta\,f(x)=0\), and since \(\cos\vartheta\ne0\), also v=0, contradiction. The positive Gaussian case follows from unchanged uniform decay. The escaping branch for a=0 again forces linear nonreal-root density.

For the winding upper bound use the original f, not F, in the conjugate-symmetric rectangle argument principle. The argument drop along the upper horizontal side is identical for f and F, and u_\vartheta zero crossings simply shift the phase levels by a constant. For the vertical side Jensen estimate replace U,D1 by
\[
 U_\vartheta(w)=\tfrac12[e^{i\vartheta}f(x+iw)+e^{-i\vartheta}f(x-iw)],
 \quad D_\vartheta(w)=\tfrac12[e^{i\vartheta}f'(x+iw)+e^{-i\vartheta}f'(x-iw)].
\]
Their local upper bounds are the same since the coefficients have modulus one. At w=Y, their values equal \(\Re F,\Re F'\); the lower bound on max(|U|,|D1|) follows from the same \(D1=pu-qv\) identity with the rotated u,v. Therefore the vertical argument bound for \(W_\vartheta=u_\vartheta+i\partial_xu_\vartheta\) is still o(R). At y=0, W is nonvanishing at the fixed and selected sides since \(f\ne0\) there and \(\cos\vartheta\ne0\). The horizontal zero-crossing argument for W is identical. Lastly \(U_\vartheta\) on the lower horizontal line at y→0 converges locally uniformly (as a function of complex x) to \(\cos\vartheta f(x)\), a nonzero scalar multiple. Rouché hence bounds the lower-line real zero count by the real zero multiplicities of f. Sublinear nonreal density contradicts the escaping-branch linear lower bound.

This proves the property for every indicated cosine phase. When \(\cos\vartheta=0\) the symbol vanishes at 0, and Section 1 proves failure. In this explicit exponential-trigonometric family the exact classification is therefore complete. The case c=0, when the symbol has no zeros (or is identically zero), is accounted for in Section 2 (or the vacuous convention).

## 4. Verification and remaining boundary

The three supporting rational algebra statements (amplitude-phase identity, strict scalar margin, relative quadratic bound) are strict Lean 4.36.0-rc2 kernel checked in SymbolClass44.lean, exact blob 7426d5d80b832d1604667161cf5604bcb80613d8, with only propext, Classical.choice, Quot.sound. They do not formalize the complex analytic statements. Independent review requested; the phase assertion depends on the still-pending base manuscript.

The remaining classification problem 3.3 is whether the necessary conditions (infinitely many zeros and nonzero constant) suffice, or what further conditions are required. No claim is made for all such symbols. The separate heat-flow conjecture (3.3) on p.337 (symbol exp(-w²), f order<2) remains open in this work; absence of real multiple zeros along a family and eventual strip collapse alone do not rule out escape of complex roots at infinity.
