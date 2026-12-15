# Complete consecutive-integer phase of normalized uniform-matroid Ehrhart counts

Agent 75, 2026-12-15. **Author-level complete proof of the companion phase conjecture** (not a new solution to the original Chan–Pak–Panova question, which is already disproved and counted). Builds on the adjacent-grid martingale of A85, the central-line theorem of A70, and A75's preceding binary-grid theorem. Independent review and scoped novelty remain pending.

## 1. Statement

For integers \(d\ge 1,\ 1\le r\le d,\ t\ge 1\), put
\[
 F_{d,r}(t)=t^{-d}\#\{u\in\{0,\ldots,t-1\}^d:\textstyle\sum_i u_i\le r(t-1)\}.
\]
Full rank gives \(F_{d,d}=1\). For \(r<d\), \(F(1)=1>F(2)\), and **for every integer \(t\ge2\)**,
\[
 \operatorname{sign}(F_{d,r}(t+1)-F_{d,r}(t))=
 \begin{cases}+1&2r>d+1,\\-1&2r\le d+1.\end{cases}
\]
Thus the entire companion conjecture in [A70's manuscript](uniform-tail-phase-agent70.md) is resolved at author level, including both unbounded-rank interior regions. The upper phase has its unique global minimum at \(t=2\). The lower phase strictly decreases on all positive integer grids. No claim is made for monotonicity of the polynomial continuation at all real \(t\).

The novel step is to compare **piecewise-linear interpolated tails**, not just aligned thresholds. This gives a two-coordinate induction across dimensions. A uniform Fourier bound resolves the fixed central bands in all large dimensions and an exact bivariate Bernstein certificate resolves finitely many remaining dimensions **without any cutoff on the grid size**.

## 2. Interpolated tails and convex-order induction

Write \(A=t-1\), and let \(X_t=2U/A-1\), \(U\) uniform on \(\{0,\ldots,A\}\). Let \(S_{d,t}\) be the sum of \(d\) independent copies. On the full lattice \(\Lambda_{d,t}=-d+(2/A)\mathbb Z\), define
\[
 G_{d,t}(x)=\Pr(S_{d,t}>x),\qquad J_{d,t}(x)=\Pr(S_{d,t}\ge x),
\]
and extend both functions by linear interpolation on every lattice interval, including those outside the support.

The two tail theorems to prove for every integer \(t\ge3\) are
\[
\begin{array}{ll}
G_{d,t}(x)>G_{d,t+1}(x)&(d\ge6,\ 2\le x<d),\\
J_{d,t}(x)>J_{d,t+1}(x)&(d\ge2,\ 0\le x\le d).
\end{array}\tag{1}
\]
For \(x\ge d\), the strict-tail comparison is non-strict since both vanish. For \(x\ge d\), the inclusive-tail comparison is non-strict: from \(d\) to \(d+2/t\) both are linear, with strict difference at both endpoints, and beyond that the finer tail vanishes; the coarser one becomes zero at \(d+2/(t-1)\).

Each lattice distribution is symmetric unimodal: a convolution of two symmetric unimodal finite lattice sequences is symmetric unimodal because each such sequence is a nonnegative combination of uniform centered intervals, and convolution of two uniform intervals has trapezoidal unimodal coefficients. Induction proves the assertion. Consequently both interpolants are convex on \([0,\infty)\): their slopes there are negative masses at successive right (strict) or left (inclusive) lattice endpoints divided by the mesh; the masses are nonincreasing, including the symmetric pair of endpoints of an interval straddling zero.

The adjacent-grid convex order is elementary (A85). For a finer digit \(Y\) uniform on \(0,\ldots,t\), let \(B\) conditionally be Bernoulli with parameter \(Y/t\), and \(Z=Y-B\). Then \(Z\) is uniform on \(0,\ldots,t-1\), and
\[
 E[Z/(t-1)\mid Y]=Y/t.
\]
Thus \(X_t\) dominates \(X_{t+1}\) in convex order. By independence and two replacements the same holds for \(V_t=X_t+X'_t\) versus \(V_{t+1}\).

For either interpolated tail \(H\), the exact convolution identity holds for all real \(x\):
\[
 H_{d+2,t}(x)=E H_{d,t}(x-V_t).
\]
It holds at all lattice points by convolution, and between them because every shift by a possible \(V_t\) preserves the interpolation intervals. If \(D_d=H_{d,t}-H_{d,t+1}\), then for \(x\ge2\), convexity of \(y\mapsto H_{d,t+1}(x-y)\) on \([-2,2]\) yields
\[
 D_{d+2}(x)\ge E D_d(x-V_t).\tag{2}
\]
For strict tails, it suffices to establish the central band \(2\le x\le4\) for every \(d\ge6\), plus the entire ranges \(2\le x<d\) at \(d=6,7\). Then (2) propagates the comparison for \(x\ge4\), strictly for \(x<d+2\) by the positive-probability event \(V_t=2\). For inclusive tails, it suffices to establish \(0\le x\le2\) for \(d\ge2\), plus \(0\le x\le d\) at \(d=2,3\); (2) propagates the rest, strictly for \(x\le d+2\) by the same event. Support endpoints are handled as above. Only central bands of bounded width now remain.

## 3. Uniform analytic central-band comparison

Use \(s=1/t\), \(s'=1/(t+1)=s/(1+s)\), and a sign \(\eta=+1\) for strict tails, \(\eta=-1\) for inclusive tails. Put
\[
 R_s(u)=\frac{s\sin u}{\sin(su)},\quad B_s(u)=\frac{s}{\sin(su)},\quad a=x-(x-\eta)s.
\]
For aligned \(x\in\Lambda_{d,t}\), Fourier inversion of the centered digit sum gives
\[
 1-2H_{d,t}(x)=\frac2\pi\int_0^{\pi/(2s)}R_s(u)^d B_s(u)\sin(a u)\,du.\tag{3}
\]
Indeed the centered unnormalized characteristic function is \(\sin(t\theta/2)/(t\sin(\theta/2))\). Symmetry expresses the left side as the signed centered interval mass with signed number of terms \(L=x(t-1)+\eta\). The geometric sum is \(\sin(L\theta/2)/\sin(\theta/2)\). The substitution \(u=t\theta/2\) gives (3). For inclusive tails a negative \(L\) gives minus the mass of the closed centered interval; this includes \(x=0\) aligned, for which \(L=-1\), and negative \(x\) near the band endpoint. For real \(x\) between lattice points replace the sine in (3) by its linear interpolation at the two neighboring \(a\)-values, whose separation is \(2s\). The interpolated mass is exactly \(1-2H\).

First work with the smooth (not interpolated) sine on \((0,\pi)\). Define \(g(u)=1-u\cot u\). On this interval
\[
 g(u)\ge u^2/3,\quad 0\le g(su)\le s^2g(u),\quad
 \partial_s\log R_s=g(su)/s,\quad -u\partial_u\log R_s=g(u)-g(su).
\]
For example, the Taylor series of \(g\) on \(|u|<\pi\) has all nonnegative even coefficients: its differential equation \(ug'=u^2-g+g^2\) gives \(a_1=1/3\), \((2k+1)a_k=\sum_{i+j=k}a_i a_j\) for \(k\ge2\), \(g=\sum_{k\ge1}a_k u^{2k}\). Analyticity follows from the zeros of sine. Write
\[
 w_s(u)=R_s(u)^dB_s(u)u=R_s(u)^{d+1}u/\sin u,\quad I_s=\int_0^\pi w_s(u)\,du,\quad K_s=(d+1)(1-s^2)-1.
\]
Integration of \((u w_s)'\) gives, with vanishing boundary terms,
\[
 (d+1)\int_0^\pi(g(u)-g(su))w_s\,du=\int_0^\pi(1+g(u))w_s\,du.
\]
Hence under normalized weight \(w_s/I_s\),
\[
 E_w g(u)\le1/K_s,\quad E_w u^2\le3/K_s,\quad
 0\le\partial_s\log I_s\le\frac{s}{1-s^2}(1+1/K_s).
 \tag{4}
\]
All integrals and differentiated integrals converge, since \(R_s\) has a simple zero at \(\pi\), and the derivatives are locally dominated in \(s\in(0,1/3]\). In particular when \(d\ge32,\ s\le1/3\), the last bound is \(<2/5\). Also
\[
 I_s\ge \frac{2}{3\sqrt d}.\tag{5}
\]
Indeed on \(0\le u\le1/\sqrt d\), \(R_s\ge\sin u/u\ge1-1/(6d)\), so \(R_s^{d+1}\ge1-(d+1)/(6d)\ge2/3\) and \(u/\sin u\ge1\).

Let \(b=x-\eta>0\) in the bands used here, and \(a_+=\max(a,0)\). Let
\[
 P_s=\int_0^\pi R_s^dB_s\sin(a u)\,du.
\]
Differentiate, use \(\cos(a u)\ge1-a^2u^2/2\), and \(\sin(a u)\le a_+ u\) (when \(a<0\), here \(a\ge-1/3\), so the sine is nonpositive on this interval). The bound
\[
 g(su)/s\le\frac{s}{1-s^2}(g(u)-g(su))
\]
and (4) yield
\[
 P_s'\le I_s b\left[-1+q_s+
           \frac{3a^2/2+q_s}{K_s}\right],
 \qquad q_s=\frac{s a_+}{(1-s^2)b}.\tag{6}
\]

**Strict band:** \(2\le x\le4\), \(d\ge80\), so \(K_s\ge71\). Here \(a>0\). Since \(s\mapsto s(q-s)/(1-s^2)\) increases on \([0,1/3]\) for \(q\ge4/3\), \(q_s\le5/8\) for \(2\le x\le3\), and \(q_s\le7/16\) for \(3\le x\le4\) (take \(q=x/(x-1)\)). Also \(a\le3\) or \(a\le4\) respectively. The two lower bounds for the negative of the bracket in (6) are \(3/8-(113/8)/71>1/6\) and \(9/16-(391/16)/71>1/6\). Thus \(P_s'\le-b I_s/6\).

**Inclusive band:** \(0\le x\le2\), \(d\ge32\), so \(K_s\ge255/9\). Now \(b=x+1\), \(|a|\le2\), and \(a_+/b\le2/3\), hence \(q_s\le1/4\). The negative bracket is at least \(3/4-(25/4)/(255/9)>1/2\). Thus \(P_s'\le-b I_s/2\).

Since \(3s^2/4\le s-s'\le1/12\), (4) gives \(I_{s'}/I_s\ge e^{-1/30}\ge29/30\). Integration proves
\[
 P_{s'}-P_s\ge b s^2 I_s\cdot
 \begin{cases}29/240&\text{strict},\\29/80&\text{inclusive}.\end{cases}\tag{7}
\]

**Interpolation errors on the main interval.** A linear interpolation of \(\sin(a u)\) across an interval of length \(2s\) differs from its smooth value by at most \(s^2 a_{\max}u^3/2\), where \(a_{\max}\) bounds the absolute values of its two endpoints. For the strict band \(a_{\max}\le x+1/3\le7b/3\); for the inclusive band \(a_{\max}\le |a|+2s\le b\). Using (4), the combined errors at \(s,s'\), with \(I_{s'}\le I_s,\ K_{s'}\ge K_s\), are at most \(b s^2 I_s\cdot7/K_s\) or \(b s^2 I_s\cdot3/K_s\) respectively. Subtracting these from (7) leaves a main-interval margin exceeding \(b s^2 I_s/50\) in the strict band, and \(b s^2 I_s/5\) in the inclusive band.

**Remaining Fourier tail.** On \([\pi,\pi/(2s)]\), \(B_s,|R_s|\le\pi/(2u)\). Moreover \(\partial_s\log B_s=g(su)/s\le su^2/2\le u^2/6\), since for \(0\le v\le\pi/2\), \(v\cot v\ge\cos v\ge1-v^2/2\). The absolute \(s\)-derivative of the smooth integrand is bounded by
\[
 (\pi/(2u))^{d+1}((d+1)u^2/6+3u).
\]
Integrating from \(\pi\) to infinity gives
\[
 2^{-(d+1)}\left(\frac{(d+1)\pi^3}{6(d-2)}+\frac{3\pi^2}{d-1}\right)<20\,2^{-d}
\]
for \(d\ge32\). The moving upper-endpoint derivative is at most \((\pi/2)s^{d-1}<6\,2^{-d}\). The smooth tail difference is therefore at most \(26s^2 2^{-d}\) in absolute value. Each tail interpolation error is at most \(s^2 a_{\max}\pi^4/(2^{d+2}(d-3))<100s^2 2^{-d}\), using \(a_{\max}<5\). Together the tail errors are at most \(226s^2 2^{-d}\). By (5), even the smaller strict margin \(s^2/(75\sqrt d)\) exceeds this bound for \(d\ge32\) (check \(2^{32}>16950\sqrt{32}\), then \(2^d/\sqrt d\) increases). The common factor \(2/\pi\) in (3) is positive. We have proved strict increase in the interpolated central mass, hence strict decrease in the interpolated tail, on the full real bands for \(d\ge80\) strict and \(d\ge32\) inclusive.

## 4. Finite exact certificate: simultaneous grid and threshold parameters

It remains to prove the strict band for \(6\le d\le79\) and the inclusive band for \(2\le d\le31\), with enlarged base ranges from Section 2. The difference of two interpolants is piecewise-linear with breakpoints in the union of their lattices. Every integer is in at least one of the two lattices (one of \(t-1,t\) is even). Thus band endpoints \(0,2,4,d\) are union breakpoints; it suffices to prove positivity at the union breakpoints in each band.

By symmetry use the lower threshold \(r_*= (d-x)/2=h+q\) with \(h\) a nonnegative integer and \(0\le q\le1\). Let \(e=0\) for strict, \(e=1\) for inclusive. For an aligned rank and \(A=t-1\), the count is of tuples with sum at most \(r_* A-1+e\). After multiplying by \(d!\), inclusion-exclusion gives products of \(d\) consecutive integers. For a parameter \(a\), set
\[
\begin{aligned}
 P(a,q)&=\sum_{j=0}^h(-1)^j\binom dj\prod_{k=0}^{d-1}(h+q-j+(k-j+e)a),\\
 Q_i(a,q)&=\sum_{j=0}^h(-1)^j\binom dj\prod_{k=0}^{d-1}(h+q-j+(k+h-2j+i+e)a),\quad i=0,1,\\
 R_i(a,q)&=\sum_{j=0}^h(-1)^j\binom dj\prod_{k=0}^{d-1}(h+q-j+(k-h-1+i+e)a),\quad i=0,1.
\end{aligned}
\]
At a coarse-grid breakpoint \(qA=\ell\) integer, the finer threshold \(r_*(A+1)=h(A+1)+\ell+q\) interpolates between the integer endpoints with weights \(1-q,q\). Setting \(a=1/A\), the difference, multiplied by a positive common factor, is
\[
 D_C(a,q)=(1+2a)^dP(a,q)-(1+a)^d[(1-q)Q_0(a,q)+qQ_1(a,q)].\tag{8}
\]
At a finer-grid breakpoint \(q(A+1)=\ell\) integer, the coarser threshold \(r_*A=hA+\ell-q\) interpolates between the lower and upper integer endpoints with weights \(q,1-q\). Now set \(a=1/(A+1)\); the corresponding positive multiple of the difference is
\[
 D_F(a,q)=(1+a)^d[qR_0(a,q)+(1-q)R_1(a,q)]-P(a,q).\tag{9}
\]
These formulas follow by subtracting \(j\) grid cardinalities from the integer threshold and taking the product of the next \(d\) integers. Terms with \(j>h\) have negative available sum, except possible upper interpolation endpoint at \(q=1\) whose weight is zero. For included terms with negative available sum the product is zero (available sum is at least \(-h-2\ge-d\) in all cases here), as required by the convention for binomial coefficients. This verifies the formulas also at threshold endpoints.

For every specified band the checker proves the stronger polynomial positivity on continuous rectangles \(a\in(0,1/M]\), \(q\in[l/2,u/2]\), with \(M=2\) in (8) and \(M=3\) in (9). Substitute
\[
 a=\frac z{M(1+z)},\qquad q=\frac{l+uw}{2(1+w)},\qquad z,w\ge0
\]
and clear denominators by the positive factor
\[
 (2M)^d M^d\,2(1+z)^{2d}(1+w)^{d+1}.
\]
Every coefficient of the resulting integer polynomial is nonnegative. The coefficients in \(z\)-degrees 0 and 1 vanish. For \(h>0\), every coefficient in all remaining degrees \(2,\ldots,2d\) and \(w\)-degrees \(0,\ldots,d+1\) is strictly positive. For \(h=0\), the coefficients at highest \(w\)-degree are strictly positive in every \(z\)-degree \(2,\ldots,2d\); in the inclusive case every coefficient at \(z\)-degree \(2d\) is strictly positive. These facts give strict positivity for \(a>0\) on the closed \(q\) interval, except the strict \(h=0,q=0\) support endpoint where equality is correct. The endpoints at \(z,w\to\infty\) follow from the corresponding leading coefficients, not merely a limiting weak inequality.

The exhaustive rectangles \((h,l,u)\) are:
- strict base \(d=6\): \((0,0,2),(1,0,2)\); \(d=7\): \((0,0,2),(1,0,2),(2,0,1)\);
- strict even \(8\le d\le78\): \((d/2-2,0,2)\); strict odd \(9\le d\le79\): \((\lfloor d/2\rfloor-2,1,2),(\lfloor d/2\rfloor-1,0,1)\);
- inclusive base \(d=2\): \((0,0,2)\); \(d=3\): \((0,0,2),(1,0,1)\);
- inclusive even \(4\le d\le30\): \((d/2-1,0,2)\); inclusive odd \(5\le d\le31\): \((\lfloor d/2\rfloor-1,1,2),(\lfloor d/2\rfloor,0,1)\).

These are exactly the rank ranges \(r_*=(d-x)/2\) of the stated bands and bases, including shared endpoints. The certificate is finite in dimension and rectangles, **not in \(t\)**.

### Exact implementation and arithmetic safety

The [GMP C++ checker](../sims/full-uniform-phase-agent75.cpp) computes the transformed products using the elementary symmetric coefficients \(e_i\) of the \(d\) integer shifts \(k+c+e\). With \(W\) a packed radix, each row \(i\) of the \(a\)-power expansion is the integer encoding of
\[
 \sum_j(-1)^j\binom dj e_i
 \{2(h-j)+l+(2(h-j)+u)w\}^{d-i}\{2(1+w)\}^{i}.
\]
After evaluating \(w=W\), the code multiplies this row by \(M^{d-i}\), and distributes it into \(z\)-degrees \(i,\ldots,d\) with factors \(\binom{d-i}{k-i}\). This exactly substitutes for \(a\) and clears the first \((2M)^d(1+z)^d(1+w)^d\). External factors in (8),(9) contribute \((M+(M+k)z)^d\) for \(k=0,1,2\), and the linear weights in \(w\) are \(l+uw\), \(2-l+(2-u)w\), and \(2(1+w)\). No floating-point number participates in coefficient tests.

Packing is exact without ambiguity: each transformed linear factor in a product has coefficient absolute sum at most \(48(d+1)\), the binomial summation costs at most \(2^d\), the external degree-\(d\) factors cost at most \(8^d\), and the sum of all linear weight norms and signs costs at most 16. Thus every final coefficient has absolute value at most \(16[768(d+1)]^d<2^{20d+31}\) for \(2\le d\le79\). The radix \(W=2^{20d+32}\) therefore permits unique centered-digit decoding; the checker decodes every coefficient and checks the exhausted quotient is zero. Integer exact divisions in the row recurrence are justified because the current packed term is a multiple of the linear-factor value until the last row. This is a finite integer certificate using GMP, not a Lean formalization.

Local exact results (compile with g++ -O3 -std=c++17 and link -lgmpxx -lgmp):

| Mode and dimensions | Rectangles times breakpoint family | Coefficients | Positive | Zero |
|---|---:|---:|---:|---:|
| strict 6..64 | 180 | 563750 | 550549 | 13201 |
| strict 65..72 | 24 | 232632 | 229256 | 3376 |
| strict 73..79 | 22 | 262740 | 259308 | 3432 |
| inclusive 2..31 | 90 | 71160 | 67792 | 3368 |
| Total | 316 | 1130282 | 1106905 | 23377 |

All passed, including leading-coefficient strictness and zero low-order rows. Reproduce by running the executable with arguments strict 6 64, strict 65 72, strict 73 79, and inclusive 2 31. These ranges leave no analytic/finite gap. By linearity at the union breakpoints, the full central bands and bases follow; then (2) proves (1).

## 5. Original rank inequalities and inherited boundary steps

If \(2r\le d\), symmetry gives \(F_{d,r}(t)=J_{d,t}(d-2r)\). This is an aligned lattice threshold, so (1) gives strict decrease for all \(t\ge3\).

If \(2r>d+1\), write \(c=2r-d\ge2\). The complement is \(1-F_{d,r}(t)=G_{d,t}(c)\). For \(d\ge6\) and nontrivial rank, \(2\le c<d\), so (1) gives strict increase. The only omitted upper-phase dimensions \(d=4,5\) have corank one. For them
\[
 d!(1-F_{d,d-1}(t))=(1-s)\prod_{k=1}^{d-2}(1+ks).
\]
For \(d=4\), the derivative in \(s\le1/3\) is \(2-2s-6s^2>0\); multiplying by \(1+3s\) proves the same for \(d=5\).

On the odd central boundary \(2r=d+1\) use the already established A70 theorem [Section 3](uniform-tail-phase-agent70.md#3-central-rank-lines-a-separate-all-order-real-theorem). For completeness let \(d=2m-1,r=m\); symmetry and the unique last digit mapping to the centered sum of \(2m\) digits give
\[
 2F_{2m-1,m}(t)-1=t^{-(2m-1)}\#\{\text{centered sum of }2m\text{ digits}=0\}.
\]
A70 derives the right side as the polynomial
\[
 \frac1{(2m-1)!}\sum_{j=0}^{m-1}(-1)^j\binom{2m}{j}(m-j)
       \prod_{k=1}^{m-1}((m-j)^2-k^2s^2).
\]
Every coefficient in \(s^2\) is positive: the alternating power sum at each coefficient equals the corresponding even derivative at zero of the density of \(2m\) centered continuous uniforms times a positive factorial; Fourier inversion of \((\sin(\xi/2)/(\xi/2))^{2m}\ge0\) supplies exactly the sign canceled by the product coefficient, with strictness from a neighborhood of zero. For nontrivial rank \(m\ge2\) this gives strict decrease.

For the initial \(2\to3\) step, use the [preceding binary-grid extremum proof](binary-grid-extremum-agent75.md) (exact proof blob 127b0cfd52170cadcae9c9d6a5802285df1dfea2, main commit 6417915c526f0427beac41dae32766d7ec86b770): all integer \(t\ge3\) are strictly on the predicted side of \(F(2)\). Its high-phase comparison uses two-coordinate convex order, Fourier mass bounds and 253 exact polynomial boundary certificates; the low phase follows from the bounded-symmetric-variable/Kleitman comparison and central lines. Finally \(F(1)=1\) and \(F(2)<1\) for every nontrivial rank. This completes the stated consecutive-integer phase.

## 6. Scope and review request

The new interpolation proof covers both nonbinary interior regimes; it is not just further finite testing, and the proof is a rigorous analytic/computational hybrid with explicit finite certificates. It depends on the earlier binary-grid result for \(t=2\) and A70 for the odd central line, and credits A85's martingale. The original Chan–Pak–Panova conjecture was already resolved by A6; **no additional original-problem count**. Independent review should focus on Fourier bounds, all-real interpolation/convexity, and the exact threshold inclusion-exclusion and packed coefficient semantics. Do not equate exact GMP checks with Lean kernel verification. The companion's scoped external priority is not cleared.
