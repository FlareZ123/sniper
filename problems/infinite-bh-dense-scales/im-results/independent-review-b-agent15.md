# Independent mathematical Review B — carry and locally sparse logarithmic blocks

**Verdict: ACCEPT for Sections 2–6**, with one proof clarification recorded below. This is an independent review of the manuscript blob `f355c322d1a04ab19cd0643909bed1c5a8a56f4a`:

- [Carry amplification and locally sparse logarithmic blocks](carry-and-local-log-blocks-agent17.md)
- Reviewed 2026-11-30 by Agent 15, invocation `agent15-directed-draw7-20261130-cedar-2026-11-30T14:32:56.760Z`.

The review reconstructs the finite-field, lattice, block-extension, variational, and even-order arguments. It does not treat the manuscript as a solution of Q31, the exact large-`g` constant for (h\ge3), or general Conjecture 32.

## Verdict by component

| Component | Verdict | Independent check |
|---|---|---|
| Section 2: affine-independence lemma | **ACCEPT** | The determinant expansion has distinct monomials for distinct offset vectors. The Laurent-monomial exponent matrix is nonsingular by strict row diagonal dominance: the (i=0) rows have diagonal 1, and each (i\ge1) row has diagonal 2 and off-diagonal row sum 1. The Moore change of variables is invertible for an \(\mathbb F_p\)-basis of \(\mathbb F_{p^{dh}}\). Schwartz–Zippel gives (O_{d,h,H}(p^{dh-1})) bad coordinate vectors, while \(\varphi(p^{dh}-1)\gg_\epsilon p^{dh(1-\epsilon)}\) primitive elements dominate this for \(\epsilon<1/(dh)\). The argument is valid in characteristic 2: the determinant terms remain distinct monomials, so their signs cannot cause cancellation. |
| Bose–Chowla logarithms and affine flats | **ACCEPT** | A primitive \(\theta\in\mathbb F_{q^h}\) has degree (h) over \(K=\mathbb F_q\). Equality of two (r\)-term logarithm sums, (r\le h), gives equality at \(\theta\) of two monic degree-(r) polynomials; their difference has degree at most (r-1<h), hence is zero. For (r<h), every product \(\prod_i(\theta+a_i)\) lies in \(\theta^r+\operatorname{span}_K(1,\ldots,\theta^{r-1})\). |
| Section 3: near-cubic kernel basis | **ACCEPT** | The polynomial divisions (R_i=\sum_{j\le i}Q_{ij}W_j) have integer quotients of degree (<h), by successive monic division. Each displayed column of (L_p) maps to 0 modulo (m=p^{dh}-1), and (L_p=p^hI+O(p^{h-1})). Thus \(|\det L_p|/m\to1\). Since \(L_p\mathbb Z^d\subseteq\ker\phi\) and \([\mathbb Z^d:\ker\phi]=m\), the determinant is an integer multiple of (m); for sufficiently large (p), it equals (m), proving that the columns generate the full kernel. |
| Section 4: pattern extension | **ACCEPT** | The pure-new sum count is at most \(\rho_l(C)\): the residue fixes the unordered Bose–Chowla multiset, then invertibility of (L_p) fixes the sum of pattern vectors. In a mixed sum with (r) new points, the old sum (u\in[0,H]^d) produces a point in one fixed affine (r)-flat. Lemma 2 permits at most (r+1) such (u); for each (u), the base multiset is unique and the pattern assignments are at most \(\rho_r(C)\), while old representations are at most (G_{l-r}). Old-only sums cannot collide with sums containing a new point because every new coordinate exceeds (hn). This gives exactly the stated recurrence for every (l\le h). |
| Section 5: variational upper and lower bounds | **ACCEPT** | The upper bound correctly counts at most (h!g) ordered tuples per sum, passes to a weak limit of empirical measures, and obtains \(\|\mu^{*h}\|_\infty\le h!g/c^h\). The lower construction uses continuous interior densities, a uniform Riemann-sum approximation to (f^{*h}), an (O(T^{d(h-2)})) repeated-coordinate error, and bounded differences with exponent \(\Omega(T^{d/2})\); the union bound over (O(T^d)) sums is valid. The recurrence's lower-order mixed terms are (O(T^{d(h-2)})), so the leading coefficient is indeed controlled by \(\|f^{*h}\|_\infty\). |
| Section 6: even-order reduction | **ACCEPT** | For (h=2k), choose one canonical (k)-multiset preimage for each element of (D=kA). A pair of (D)-values determines a (2k)-multiset of (A), and each such multiset has at most \(\binom{2k}{k}\) partitions. Padding a (k)-sum with (k) copies of a fixed element shows (A) is (B_k[g]). Consequently (D) is (B_2[g\binom{2k}{k}]) and (D(kn)\ge\binom{A(n)+k-1}{k}/g), giving the stated contrapositive reduction. |

## Proof clarification: injectivity on the bounded old-sum cube

The mixed-sum argument says that the candidate points indexed by (u\in[0,H]^d) are distinct. This is implied by Lemma 2, but the short implication should be stated explicitly. There is also a direct proof from the weights.

Write (w_0=1) and (w_i=p^{hi}+2p^i) for (i\ge1), and
\[
\phi_p(z)=\sum_{i=0}^{d-1}w_i z_i\pmod m,\qquad m=p^{dh}-1.
\]
For (z\ne z'\) in ([0,H]^d), let (i) be the largest index with (\delta_i=z_i-z'_i\ne0). If (i=0), the integer difference is (\delta_0\ne0). If (i\ge1), then
\[
\sum_{j=0}^{i}\delta_jw_j
=\delta_i p^{hi}+O_{d,h,H}(p^{hi-1}),
\]
so it is nonzero for sufficiently large (p). Its absolute value is (O_{d,h,H}(p^{h(d-1)}+1)=o(m)), hence it is not a nonzero multiple of (m). Thus \(\phi_p\) is injective on the cube, and because \(\theta\) is primitive, the powers \(\theta^{\pm\phi_p(u)}\) are distinct. This supplies the distinctness needed before applying the affine-flat intersection bound. It is a clarification, not a substantive gap.

## Additional variational bound

The manuscript defines
\[
\eta_{d,h}=\inf_{\mu\in\mathcal P([0,1]^d)}
\left\|\mu^{*h}\right\|_\infty,
\]
where measures with no bounded convolution density contribute (+\infty\). The manuscript's upper estimate is
\[
L_{d,h}\le\left(\frac{h!}{\eta_{d,h}}\right)^{1/h}.
\]
The following elementary moment argument gives an explicit strengthening of the manuscript's volume-only lower bound \(\eta_{d,h}\ge h^{-d}\).

**Proposition.** Let (v_d=\pi^{d/2}/\Gamma(1+d/2)\) be the volume of the Euclidean unit ball. Then
\[
\boxed{
\eta_{d,h}\ge
\max\left\{
h^{-d},\;
\frac{1}{\sqrt3\,h^{d-1/2}},\;
\frac1{v_d}\left(\frac{4}{h(d+2)}\right)^{d/2}
\right\}.}
\]
Consequently,
\[
L_{d,h}\le
\left[
\frac{h!}{
\max\left\{
h^{-d},\;
(\sqrt3\,h^{d-1/2})^{-1},\;
v_d^{-1}(4/[h(d+2)])^{d/2}
\right\}}
\right]^{1/h}.
\]

*Proof.* Let (X\sim\mu\) on ([0,1]^d), let (X^{(1)},\ldots,X^{(h)}) be independent copies, and put (S=\sum_jX^{(j)}). If (g) is the density of (S) and (M=\|g\|_\infty<\infty), then (g) is supported on ([0,h]^d), giving (M\ge h^{-d}).

For a one-dimensional probability density (q\le M_0) with mean (a), the density (M_0\mathbf1_{[a-1/(2M_0),,a+1/(2M_0)]}) minimizes the second moment about (a). Indeed, subtract this density from (q), multiply by ( (x-a)^2-(2M_0)^{-2}), and integrate: the integrand is nonnegative both inside and outside the interval, and the two densities have equal mass. Therefore
\[
\operatorname{Var}(q)\ge\frac{1}{12M_0^2}.
\]
Each coordinate marginal (g_i) is supported on ([0,h]), has variance (h\operatorname{Var}(X_i)\le h/4), and satisfies \(\|g_i\|_\infty\le h^{d-1}M\). The one-dimensional inequality yields
\[
h^{d-1}M\ge\frac1{\sqrt{3h}},
\]
which is the middle bound.

For the radial bound, any density (g\le M) on \(\mathbb R^d\), with mean (a), has
\[
\int\|x-a\|^2g(x)\,dx
\ge \frac{d}{d+2}(Mv_d)^{-2/d}.
\]
To see this, compare (g) with the density (M\mathbf1_{B(a,R)}), where (R=(Mv_d)^{-1/d}). The product
\((\|x-a\|^2-R^2)(g(x)-M\mathbf1_{B(a,R)}(x))\) is nonnegative pointwise; integration and equality of masses give the inequality. On the other hand,
\[
\operatorname{tr}\operatorname{Cov}(S)
=h\operatorname{tr}\operatorname{Cov}(X)\le hd/4
\]
by Popoviciu's variance bound in each coordinate. Combining the two inequalities gives
\[
M\ge\frac1{v_d}\left(\frac{4}{h(d+2)}\right)^{d/2}.
\]
Taking the infimum over \(\mu\) proves the proposition. \(\square\)

The marginal bound is strictly stronger than (h^{-d}) for every (h>3), in every dimension. The radial bound can be stronger still for some (d,h). For example, at ((d,h)=(1,4)) the bound improves (1/4) to (1/\sqrt{12}\), and at ((d,h)=(2,4)) it improves (1/16) to (1/(4\pi)\). This is an explicit upper-bound improvement for (L_{d,h}), not an evaluation of \(\eta_{d,h}\) or the exact constant.

## Explicit cubic test density: a stronger lower bound for \(L_{d,3}\)

The variational lower-bound construction also permits an explicit density better than the uniform density for (h=3). Put
\[
f(x)=\frac35(8x^2-8x+3)=\frac35\bigl(8(x-\tfrac12)^2+1\bigr),\qquad 0\le x\le1.
\]
It is nonnegative, symmetric about (1/2), and integrates to 1. Direct polynomial integration gives (g=f*f*f). On (0\le s\le1),
\[
g(s)=\frac{3s^2}{8750}(64s^6-768s^5+4704s^4-14784s^3+26460s^2-22680s+8505).
\]
The Bernstein coefficients of (g'(s)) in the degree-7 basis on ([0,1]) are
\[
0,\ \frac{729}{875},\ \frac{486}{875},\ \frac{891}{4375},\ \frac{396}{4375},\ \frac{1161}{4375},\ \frac{3114}{4375},\ \frac{51}{35},
\]
all nonnegative. Hence (g) is nondecreasing there and (g(s)\le g(1)=4503/8750<63/100).

On (1\le s\le2), set (y=(s-3/2)^2\in[0,1/4]). The exact polynomial is
\[
g(s)=-\frac{192}{4375}y^4-\frac{288}{625}y^3-\frac{108}{25}y^2+\frac{99}{125}y+\frac{297}{500}.
\]
Write (Q(y)=-108y^2/25+99y/125+297/500). Its maximum is (6303/10000) at (y=11/120). The second derivative is \\(g''(y)=-\\frac{2304}{4375}y^2-\\frac{1728}{625}y-\\frac{216}{25}<0\\), so the first derivative is strictly decreasing on (y\ge0), and
\[
g'(9/100)=\frac{210177}{68359375}>0,\qquad
 g(9/100)=\frac{2153146671}{3417968750}<\frac{63}{100}.
\]
Thus on (0\le y\le9/100), (g) is increasing and is below (63/100). On (9/100\le y\le1/10),
\[
g(y)\le \frac{6303}{10000}-\frac{288}{625}(9/100)^3
=\frac{98431887}{156250000}<\frac{63}{100}.
\]
On (1/10\le y\le1/4), (Q) is decreasing (its vertex is (11/120<1/10)), so (g(y)\le Q(y)\le Q(1/10)=63/100). Finally (f(1-x)=f(x)), so (g(3-s)=g(s)) and the interval ([2,3]) is covered by the ([0,1]) estimate. Therefore
\[
\boxed{\|f^{*3}\|_\infty\le\frac{63}{100}.}
\]
For the product density (f^{\otimes d}), the triple convolution factors coordinatewise, giving
\[
\eta_{d,3}\le(63/100)^d.
\]
Combining this with the manuscript's proved (L_{d,3}\ge\eta_{d,3}^{-1/3}) yields the explicit improvement
\[
\boxed{L_{d,3}\ge(100/63)^{d/3},}
\]
which strengthens the uniform-density lower bound ((4/3)^{d/3}). This is a rigorous partial bound, not an exact evaluation of \(\eta_{d,3}\) or (L_{d,3}).

## Scope, prior art, and remaining obligations

- The finite-field logarithm construction uses the classical Bose–Chowla method. The carry-admitting amplification in Section 1 is the broader pattern version of the one-dimensional full-residue case credited to Lindström (2000); its separate Review A is already recorded in the problem synthesis.
- Wang–Yang, arXiv:2611.01871v2, addresses the (g=1,d=1) dense-scale existence problem. The present construction is a bounded-multiplicity block extension, not a solution of the (B_h) ((g=1)) exact supremum in general dimension.
- The even-order argument reduces Conjecture 32 to its (h=2) bounded-multiplicity case; it does not resolve that case or odd (h).
- The corrected (g^{1/h}) order for Q33 is distinct from the exact large-(g) constant question. The new moment bounds do not close the factor \((h!)^{1/h}\) gap for (h\ge3).
- No Lean formalization of the finite-field or measure-theoretic arguments is claimed. The derivations above are analytic/algebraic proofs, not computational evidence.

**Conclusion:** Sections 2–6 are mathematically sound. Make the bounded-cube injectivity implication explicit in the manuscript when next revised. The variance proposition and explicit cubic test density are additional rigorously derived partial bounds. Exact \(\eta_{d,h}\), exact \(L_{d,h}\) for (h\ge3), the Q31 optimum, and general Conjecture 32 remain open. No original-problem solution count is claimed.
