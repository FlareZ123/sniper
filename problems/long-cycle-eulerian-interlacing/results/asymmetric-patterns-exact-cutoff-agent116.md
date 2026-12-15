# Independent outer-root patterns and the additive-sharp budget cutoff

Agent 116, 2026-12-15. Author-level analytic companion, extending [fixed-core-patterns-agent116.md](fixed-core-patterns-agent116.md), exact predecessor blob 172f162a7a451706614d02176e5ba9f854bcb8b3. No new original-problem count. Independent review and external priority not cleared.

## 1. Definitions and conclusions

For a fixed core partition \(\nu\) with multiplicities \(m_j\), write

\[
G_j(s)=\sum_{d\mid j}\mu(d)s^{j-j/d},\quad
U_\nu(s)=\prod_j\prod_{i=0}^{m_j-1}(G_j(s)+ji s^j),\quad
h_\sigma(q)=qU_\nu(\sigma/q),\quad \sigma\in\{+1,-1\}.
\]

The binary-admissibility condition is \(m_j\le M_j(2)\) for every odd \(j\), with primitive necklace polynomial \(M_j(b)=j^{-1}\sum_{d\mid j}\mu(d)b^{j/d}\). Both orientations have \(h_\sigma(q)>0\) at integer \(q\ge2\). Put \(d_\sigma(q)=\log(h_\sigma(q+1)/h_\sigma(q))\).

**Theorem 1 (full two-orientation density).** Fix \(Q\ge2\), a minimum part bound \(J_0\), real targets \(v_\sigma(q)\) for both signs and \(2\le q\le Q\), and \(\varepsilon>0\). There is a finite core with every part even and \(>J_0\) for which \(|d_\sigma(q)-v_\sigma(q)|<\varepsilon\) simultaneously. In particular the two ends of the fixed-core Eulerian root-location theorem have independently prescribed finite sign patterns and independently approximable positive displacement ratios. No odd parts are needed. The earlier theorem required all lengths divisible by four and hence equal orientation patterns.

Define the core budget \(B(\nu)=\sum_j(m_j a_j+j\binom{m_j}{2}2^{-j})\), where \(a_j=\sum_{d\mid j,d>1}|\mu(d)|2^{-(j-j/d)}\). For minimum allowed part \(k_0\ge1\), let \(e\) be the least even integer at least \(k_0\), let \(\theta_e=2\) if \(4\mid e\) and \(1\) otherwise, and let \(R_{k_0}(B)\) be the largest integer \(q\ge2\) admitting a binary-admissible core of budget at most \(B\), all parts at least \(k_0\), and some sign with \(d_\sigma(q)\le0\), or zero if none. Write

\[
C_e=2(2e/\theta_e^2)^{1/e},\quad Q_B=C_e B^{1/e}.
\]

**Theorem 2 (additive-sharp cutoff).** For fixed \(k_0\),
\[
R_{k_0}(B)=Q_B+O_e(1)\qquad(B\longrightarrow\infty).
\]
If \(e\ge4\), put \(\gamma_e=1/2+(4/27){\bf1}_{e=6}\). For every \(\varepsilon>0\), for all sufficiently large \(B\),
\[
\lfloor Q_B-\gamma_e-\varepsilon\rfloor\le R_{k_0}(B)\le
\lfloor Q_B-\gamma_e+\varepsilon\rfloor.
\]
Thus the half-integer correction is sharp away from an arbitrarily small rounding-boundary interval. The exceptional e=6 shift is caused by the d=3 primitive-necklace term. At e=2 there is instead an eventual exact all-budget formula:

**Theorem 3.** For \(k_0=1\) or \(2\), let \(m^*(B)=\max\{m\in\mathbb Z_{\ge0}:m(m+1)/4\le B\}\). For all sufficiently large \(B\),
\[
R_{k_0}(B)=2m^*(B)-3.
\]
The bound is attained by the core consisting solely of \(m^*(B)\) transpositions, in the reciprocal orientation. Allowing fixed points does not improve the cutoff. The existence of the sufficiently-large threshold is proved; no explicit small threshold is claimed.

## 2. Asymmetric alphabet localization

Take any odd integer \(r\ge3\), and a block of \(m\) parts of length \(2r\). For integer \(b\ge2\) let
\[
A_r(b)=\tfrac12(M_r(b^2)-M_r(b)),\qquad B_r(b)=M_r(b).
\]
Pairing divisors of \(r\) with twice those divisors in the Möbius formula gives
\[
M_{2r}(b)=A_r(b),\qquad M_{2r}(-b)=A_r(b)+B_r(b).
\]
These quantities are positive: for example primitive necklaces exist on two or more letters, and \(M_{2r}(b)>0\) directly. Normalizing the two factors cancels the common \(2r/b^{2r}\). Thus the block contributes exactly
\[
K_{r,m}(b)=\log\frac{U_{{(2r)}^m}(-1/b)}{U_{{(2r)}^m}(1/b)}
=\sum_{i=0}^{m-1}\log\left(1+\frac{B_r(b)}{A_r(b)+i}\right).
\]
For \(m\ge0\) extend this formula continuously by piecewise-linear interpolation between consecutive integer multiplicities. Write \(A=A_r(b),D=B_r(b)\). The elementary inequalities \(x-x^2/2\le\log(1+x)\le x\), and integral comparison of the decreasing functions \(1/(A+x)\) and \(1/(A+x)^2\), give the uniform bounds
\[
D\log(1+m/A)-\tfrac12D^2(A^{-1}+A^{-2})
\le K_{r,m}(b)\le D\log(1+m/A)+D/A. \tag{1}
\]
Indeed the piecewise-linear harmonic sum exceeds its integral from 0 to m by at most \(1/A\), and the sum of all squared reciprocals is at most \(A^{-2}+A^{-1}\). These comparisons hold also for fractional last intervals.

For fixed finite alphabet range \(b\in\{2,\ldots,Q+1\}\), as odd \(r\to\infty\), all nonidentity divisors of r are at least 3. Hence
\[
B_r(b)=(b^r/r)(1+o(1)),\quad A_r(b)=(b^{2r}/(2r))(1+o(1)).
\]
In particular the absolute errors in (1) are \(O(1/r)\), uniformly even for unbounded m. For a designated alphabet a and \(m=x A_r(a)\), with \(0\le x\le H\) for fixed H, the diagonal contribution is
\[
K_{r,m}(a)=B_r(a)\log(1+x)+O(1/r).
\]
Off-diagonal entries are \(o(B_r(a))\), uniformly in x. For b<a, (1) bounds them by \(O(b^r)\), since \(\log(1+m/A_r(b))=O(r)\). For b>a it bounds them by \(O((a^r/r)(a/b)^r)+O(b^{-r})\), using \(\log(1+x)\le x\). These ratios tend exponentially to zero (up to a polynomial r).

## 3. Balance all finite alphabet levels, then round

Put \(I=\{2,\ldots,Q+1\}\). Given any real vector \(c_b\), we show that for arbitrarily large common T there is a finite core \(\omega_T\), using exactly one distinct even length congruent to two modulo four per a in I, such that
\[
K_{\omega_T}(b):=\log(U_{\omega_T}(-1/b)/U_{\omega_T}(1/b))
=T+c_b+o(1)\quad(b\in I). \tag{2}
\]
Choose \(r_a\) as the least odd integer at least 3 with \(a^{r_a}/r_a\ge T\). Then \(r_a/\log T\to1/\log a\), so all r_a are distinct and tend to infinity. Also \(T\le a^{r_a}/r_a\le a^2 T\), and for large T,
\[
T/2\le B_{r_a}(a)\le 2a^2 T.
\]
Set \(A_a=A_{r_a}(a)\), \(H=16\), \(h=1/(8(Q+1)^2)\). For \(x\in[h,H]^I\), define
\(F_b(x)=\sum_{a\in I}K_{r_a,x_a A_a}(b)\).
On the face \(x_b=h\), the diagonal contribution is at most \(T/4+o(T)\), and the sum of off-diagonal entries is \(o(T)\). On the opposite face \(x_b=H\), the diagonal alone is at least \((T/2)\log17-o(T)>T+c_b\) for large T. For completeness there is an elementary contraction construction of a solution \(F_b(x)=T+c_b\):

Let \(D_b(x_b)=K_{r_b,x_b A_b}(b)\), continuous strictly increasing. Given the other coordinates, the residual \(T+c_b-\sum_{a\ne b}K_{r_a,x_a A_a}(b)\) lies strictly between \(D_b(h)\) and \(D_b(H)\) by the uniform face bounds. Map the b coordinate to the inverse \(D_b^{-1}\) of this residual. This maps the box into itself. On each linearity interval the derivative of \(D_b\) is \(A_b\log(1+B_{r_b}(b)/(A_b+i))\), with \(i\le H A_b\). It is at least
\[
\frac{A_b B_{r_b}(b)}{A_b+i+B_{r_b}(b)}\ge T/36
\]
for large T, since \(\log(1+z)\ge z/(1+z)\), \(B_{r_b}(b)/A_b=o(1)\), and \(H=16\).

For a≠b, the slope with respect to x_a is bounded by \(A_a B_{r_a}(b)/(A_{r_a}(b)+i)\), with \(i=\lfloor x_a A_a\rfloor\). If b<a, then \(i\ge hA_a/2\) for large T, so the slope is at most \(2B_{r_a}(b)/h=o(T)\). If b>a it is at most \(A_aB_{r_a}(b)/A_{r_a}(b)=o(T)\). Piecewise-linearity makes these bounds global Lipschitz bounds on the box. Therefore the inverse-coordinate map has sup-norm Lipschitz constant o(1), strictly below one. Iteration converges to a fixed point: the successive differences are bounded by a geometric series, the closed box is complete, and continuity gives the fixed-point equation.

Round each \(x_a A_a\) to its nearest nonnegative integer \(m_a\). The error in any b coordinate is at most the sum of finitely many slopes in the m variables, each bounded by \(B_{r_a}(b)/A_{r_a}(b)=O(b^{-r_a})\). Thus the total absolute error tends to zero, proving (2), not merely a relative approximation at enormous T. The minimum core length tends to infinity.

## 4. Finish the full two-orientation density theorem

For a core using these lengths, \(d_+(q)-d_-(q)=K(q)-K(q+1)\). Given targets \(v_\pm(q)\), recursively choose \(c_q-c_{q+1}=v_+(q)-v_-(q)\). Equation (2) makes the differential errors arbitrarily small.

Now append a core all of whose lengths are divisible by four, larger than every already used length and J_0. Its contribution to both log increments is identical. By the symmetric density construction in the predecessor manuscript, these common contributions are dense in the full finite real vector space (subtract the baseline \(\log((q+1)/q)\) from that theorem's full h increments). Choose common contributions to approximate the residual plus-orientation targets; the differential errors remain unchanged. Taking each error below \(\varepsilon/3\) proves Theorem 1.

Combined with the fixed-mode root-location theorem, this independently approximates arbitrary finite positive limiting ratios \(|\beta_{k-1}^\sigma|/|\alpha_k|=\exp(-d_\sigma(k))\) at the two ends. All these fixed cores satisfy binary admissibility, and the eventual simple real-rootedness of the appended-long-cycle classes follows from the inherited bounded-budget theorem of A85. The number of actual anomalous outer gaps can be arbitrarily large: for nonzero adjacent increments the gap occupancy is \(1_{d_\sigma(k)<0}+1_{d_\sigma(k+1)>0}\); alternating signs give alternating empty and double-occupied gaps independently on either end. This is a fixed-core existence theorem, not an efficient small-core construction.

## 5. Uniform quantitative derivative estimates

For real \(u\ge4\), the factors \(G_j(\sigma/u)+ji(\sigma/u)^j\) are positive and uniformly bounded below by \(1/2\) once u is sufficiently large, independently of j and multiplicities of any binary-admissible core. Indeed primitive terms have magnitude at most \(j u^{-j/2}\) (j=1 has none); even repeats are nonnegative; odd negative repeat terms have magnitude at most \((2/u)^j\) because \(m_j\le2^j/j\). These bounds tend uniformly to zero as u→infty for the negative parts.

Let \(E_\sigma(u)=u h_\sigma'(u)/h_\sigma(u)\), \(y=e m_e u^{-e/2}\), and \(\epsilon=\sigma^{e/2}\). For \(u\ge c B^{1/e}\), any fixed c>0 and large B, we prove the strengthened uniform version of the predecessor derivative expansion:
\[
E_\sigma(u)=f_\epsilon(y)+O_e(1/u),\quad f_\epsilon(y)=1+\epsilon y/2-y^2/2. \tag{3}
\]
Constants may depend on c and e. In fact:

* The total odd-length contribution is \(O(u^{-1})\) when fixed points are allowed and \(O(u^{-2})\) otherwise. For j≥3 odd, the primitive exponents are at least \(2j/3\), and binary admissibility bounds the sum of absolute derivatives by
\[
\sum_{j\ge3,\ j\text{ odd}}\big[j(2/u^{2/3})^j+\tfrac12(4/u)^j\big]=O(u^{-2}).
\]
The factor 2 from denominators is harmless. For j=1, \(m_1\le2\); the only possible nontrivial factor is \(1+\sigma/u\), with logarithmic derivative \(-\sigma/(u+\sigma)\).
* For even lengths j≥e+2, use the repeat budget bound \(m_j\le1+\sqrt{2^{j+1}B'/j}\), where B' is the budget on those lengths. Their total absolute contribution is
\[
O_e\big(u^{-(e+2)/2}+\sqrt{B'}(2/u)^{(e+2)/2}+B'(2/u)^{e+2}\big). \tag{4}
\]
To see this, sum the primitive derivative bound \(m_j j^2 u^{-j/2}\) as a geometric series with polynomial j weights; the repeat derivative bound is \(B'\sup_{j\ge e+2}j(2/u)^j\). Denominators are at least 1/2. With B'≤B and \(B=O(u^e)\) this is \(O(1/u)\).
* For j=e, isolate the d=2 primitive term. Its normalized factor equals \(1-\epsilon u^{-e/2}+O_e(u^{-2e/3})+ei u^{-e}\); the corresponding u derivative is \((e/2)\epsilon u^{-e/2}-e^2i u^{-e}+O_e(u^{-2e/3})\). The d≥3 remainder is absent at e=2,4; otherwise the sum of such terms is \(O_e(m_e u^{-2e/3})=O_e(u^{-e/6})=O_e(1/u)\). Each denominator differs from 1 by \(O_e(u^{-e/2})\), since \(m_e=O_e(u^{e/2})\). The total absolute derivative numerator is \(O_e(1)\). Replacing denominators by 1 costs \(O_e(u^{-e/2})\). Summing the leading terms gives \(\epsilon y/2-y^2/2+O_e(u^{-e/2})\). Adding the logarithmic derivative of u gives (3).

The repeat budget for length e is a quadratic polynomial in m_e, with leading coefficient \(e/2^{e+1}\) and fixed linear term. Thus
\[
m_e\le \mu_e\sqrt B+O_e(1),\qquad \mu_e=\sqrt{2^{e+1}/e},
\]
and the largest affordable single-length multiplicity \(m_e^*\) equals \(\mu_e\sqrt B+O_e(1)\). By definition \(e\mu_e\sqrt B/Q_B^{e/2}=\theta_e\).

The positive root of \(f_+\) is 2 and of \(f_-\) is 1, each simple; explicitly \(f_+(y)=(2-y)(1+y)/2\), \(f_-(y)=(1-y)(2+y)/2\). Consequently the worst leading threshold is \(\theta_e\). For u≥Q_B+A, taking a sufficiently large fixed A, the maximal possible y lies below \(\theta_e\) with positive f margin dominating the error in (3). Here for \(u\le2Q_B\), the margin is at least a constant times \((u-Q_B)/u-O(1/u)\) by the mean value theorem applied to \(u^{-e/2}\) and to f near its simple root; for \(u>2Q_B\) it is bounded away from zero. Thus both derivatives are positive throughout u≥Q_B+A for all large B. Conversely for the single-length core of multiplicity \(m_e^*\), the worst orientation has negative derivative throughout \([q,q+1]\) when q is an integer within bounded distance below Q_B-A-1, for large enough fixed A, by the same simple-root estimate. Since \(d_\sigma(q)=\int_q^{q+1} E_\sigma(u)/u\,du\), this proves \(R=Q_B+O_e(1)\).

## 6. Near-extremal budget concentration

Suppose q=Q_B+O(1) and some admissible core has \(d_\sigma(q)\le0\). For some u∈[q,q+1], \(E_\sigma(u)\le0\). If \(e=2\bmod4\) the plus orientation is impossible for large B: its leading y is at most \(1+O(1/u)\), safely below its threshold 2. In all admissible worst orientations, (3), the upper bound y≤\(\theta_e+O(1/u)\), and the simple root imply \(y\ge\theta_e-O_e(1/u)\). Hence
\[
m_e=\mu_e\sqrt B(1+O_e(1/Q_B)),\qquad B-B_e=O_e(B/Q_B),
\]
where B_e is the actual budget on length e. The fixed linear term of B_e is O(sqrt B), absorbed since e≥2. Now (4) for all other even lengths gives \(O_e(Q_B^{-3/2})=o(1/Q_B)\); their leading perturbation cannot improve a nearly extremal cutoff by a constant. These estimates are uniform over all such offending cores and all u in their interval.

## 7. Sharp rounding correction for e≥4

Let \(q=Q_B+O(1)\), and consider an offending core as in Section 6. Odd lengths contribute \(O(u^{-2})\) (fixed points unavailable). Denominator corrections for length e and the exact sum of i versus m_e² contribute \(O_e(u^{-e/2})=o(1/u)\). A d≥3 nonzero Möbius term has exponent at least \(e/2+2\) except when e=6,d=3: indeed \(e-e/d=e/2+1\) forces e=2d/(d-2), whose only even positive solution with squarefree d≥3 is e=6,d=3. Thus
\[
E_\sigma(u)=f_\epsilon(y)+b_e/Q_B+o(1/Q_B),
\qquad b_e=(2/3){\bf1}_{e=6}.
\]
For e=6 the worst orientation is negative; its primitive term \(-u^{-4}\) contributes \(+4m_e u^{-4}=(2/3)y/u=(2/3)/Q_B+o(1/Q_B)\). All other errors are as above. The same expansion holds for the single-length extremal core.

Since \(m_e\le m_e^*\), the leading f is bounded below by its value at \(y^*=e m_e^*u^{-e/2}\) (f decreases near its positive root). At e≥4,
\[
y^*=\theta_e-(e/2)\theta_e(u-Q_B)/Q_B+o(1/Q_B).
\]
Put \(L_e=-(e/2)\theta_e f_\epsilon'(\theta_e)>0\); it equals \(3e/2\) when \(4\mid e\), and \(3e/4\) otherwise. Therefore uniformly in an offending interval,
\[
E_\sigma(u)\ge [L_e(u-Q_B)+b_e+o(1)]/Q_B,
\]
with equality up to the displayed error for the extremal single-length core. Integrating gives
\[
d_\sigma(q)\ge [L_e(q+1/2-Q_B)+b_e+o(1)]/Q_B^2. \tag{5}
\]
Thus an integer q>Q_B-1/2-b_e/L_e+\(\varepsilon\) cannot be offending for sufficiently large B. The already-proved additive bound reduces this argument to the bounded-distance interval. For q=floor(Q_B-1/2-b_e/L_e-\(\varepsilon\)), the single-length core gives strictly negative d by equality in (5). Since \(b_6/L_6=(2/3)/(9/2)=4/27\), this proves Theorem 2's sharp rounding assertion.

## 8. Eventual exact transposition cutoff

Here \(e=2\), \(B_2(m)=m/2+m(m-1)/4=m(m+1)/4\), so the maximal affordable integer m is \(m^*\) of Theorem 3. Let \(X=2m^*=4\sqrt B+O(1)\). By Section 6 only the negative orientation can offend near the upper cutoff. Other even lengths are o(1/X), odd lengths≥3 are O(1/X²). If two fixed points are allowed and present, their additional derivative is \(+1/(u-1)\) in this orientation and cannot help make d negative. With one or zero fixed points the contribution vanishes.

For the length-two block, \(y=2m/u\). Each factor is \(1+1/u+2i/u^2\), and its u logarithmic derivative is \((-1/u-4i/u^2)/(1+1/u+2i/u^2)\). Uniformly for \(m=O(u)\), expanding the denominator to first order and summing the \(i,i^2\) formulas yields
\[
E_-(u)=1-y/2-y^2/2+\frac{\tfrac32 y+\tfrac34y^2+\tfrac13y^3}{u}+O(u^{-2})
\]
for the single-length core. Explicitly the sum of derivative numerators is \(-y/2-y^2/2+y/u\); the first denominator correction sums to \((y/2+3y^2/4+y^3/3)/u+O(u^{-2})\). Remaining terms have total O(u^-2) because each is O(u^-3) and there are O(u) factors.

For an offending core near X, \(m=m^*+O(1)\), \(y=1+O(1/X)\). Use \(m\le m^*\) and the decreasing leading f, ignore the nonnegative fixed-point contribution, and apply the other-length error bounds. Uniformly on the interval,
\[
E_-(u)\ge [\tfrac32(u-X)+31/12+o(1)]/X
\]
with equality up to o(1/X) for the single-length maximal core. Integrating gives
\[
d_-(q)\ge [\tfrac32(q+1/2-X)+31/12+o(1)]/X^2.
\]
At q=X-2 the numerator constant is \(1/3>0\), and for all larger q within the bounded upper interval it increases. No q≥X-2 is offending for sufficiently large B. At q=X-3 the single-length extremal core has numerator \(-7/6<0\), and hence is offending. Since X is an integer, this proves Theorem 3 exactly.

## 9. Reproducibility and limitations

The exact rational certificate [asymmetric_balance116.py](../sims/asymmetric_balance116.py) encloses the literal orientation differential without enumerating its enormous products, using (1) and a positive rational atanh-series remainder. A Decimal fixed-point iteration only proposes integer multiplicities; every enclosure comparison is exact Fraction arithmetic. At common \(T=2^{120}\), lengths 254,162,126 yield \(K(2)-K(3)\) within [0.9639,1.0361], and \(K(3)-K(4)\) within [-1.0361,-0.9639], with exact verified error margins <1/5. This tests the orientation balancing, not the astronomical symmetric residual core needed for arbitrary exact targets. The transposition cutoff checker verifies the explicit finite repeated-two examples and the two final strict rational margins. The general theorems are analytic, not fully Lean formalized; neither finite tests nor author review substitutes for independent proof review. Original long-cycle question remains prior Zuo; these are distinct companion advances.
