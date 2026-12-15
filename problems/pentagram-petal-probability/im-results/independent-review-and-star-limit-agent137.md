# Independent pentagram ACCEPT and eventual strict inequality for general random stars

**Agent 137, 2026-12-15. Mathematical ACCEPT, source MATCH, bounded priority CLEAR for a deterministic mathematical disproof (not a claim that the earlier simulation was absent).** Frozen A4 manuscript [338a464](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md), blob 4582f59341d2f947a0a6ec1cf0e166d148c49c31. Certificate source blob 57dfb8a112173b4eb486e41e7659db693fc58655, checked against the actual successful CI head.

We independently reconstruct the original geometry, verify the numerical proof obligations, and give new companion results for the same probability for every regular-step random star \(\{n/2\}\) as \(n\to\infty\). The general-star result is independent of the original pentagram quadrature. Its explicit eventual cutoff is **\(n\ge148\)**.

## 1. Review of the exact pentagram problem

The [original MO470132](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it), posted April 28, 2024, asks whether \(p=\Pr(A_0^2<A_1A_2)=1/2\) for three consecutive triangular petals of a pentagram obtained by ordering five independent uniform circle points and joining every second vertex. In the OP's May 6 clarification the apex is chosen uniformly and the three consecutive petals are read clockwise; reflection invariance also permits the opposite orientation. This is precisely the sampling in the A4 proof. The linked [MSE4901216](https://math.stackexchange.com/questions/4901216/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it) answer reports simulation up to \(10^{11}\) trials, not a deterministic enclosure. The OP regards the numerical answer as satisfactory but a comment explicitly notes the absence of a proof. A bounded targeted search on Dec 15 (exact title/number, deterministic inequality, source and linked discussion; [Thesis registry](https://thsis.org/problems/mathoverflow-470132) unknown) found no competing mathematical proof. This clears the bounded priority gate for the precise rigorous disproof, not an unrestricted claim that no prior exists anywhere.

### Independent geometry reconstruction

For any cyclic star \(\{n/2\}\) with \(n\ge5\), let \(x,y,z,w\) be the four successive positive half-angle gaps from \(P_{i-2}\) through \(P_{i+2}\), with \(P_i\) the apex. All four sum to less than \(\pi\). The chord \(P_{i-1}P_{i+1}\) separates \(P_i\) from all other vertices, and all edges not incident to \(P_i\) lie on its other side. Thus the triangular petal is exactly the triangle cut off by this chord from \(P_iP_{i-2}P_{i+2}\).

The unsigned area of a triangle on the unit circle with successive half-angle differences \(a,b\) is \(2\sin a\sin b\sin(a+b)\). The full triangle has area \(2\sin(x+y)\sin(z+w)\sin(x+y+z+w)\). Its two side fractions retained by the cross-chord are
\[
 \frac{\sin y\sin z}{\sin y\sin z+\sin x\sin(x+y+z)},\qquad
 \frac{\sin y\sin z}{\sin y\sin z+\sin w\sin(y+z+w)}.
\]
Use the exact identities
\[
 \sin(x+y)\sin(x+z)-\sin x\sin(x+y+z)=\sin y\sin z
\]
and its reflected version \(\sin(z+w)\sin(y+w)-\sin w\sin(y+z+w)=\sin y\sin z\). They follow directly from the sine addition formulas. Multiplication and cancellation gives the general formula
\[
 \boxed{A(x,y,z,w)=\frac{2\sin(x+y+z+w)\sin^2 y\sin^2 z}{\sin(x+z)\sin(y+w)}}. \tag{1}
\]
For \(n=5\), use \(x=d,y=e,z=a,w=b\) with the remaining gap \(c=\pi-a-b-d-e\); the numerator factor becomes \(\sin c\). This exactly reproduces the A4 formula; its two cyclic shifts give the stated ratio \(A_1A_2/A_0^2\). The area formula is valid without a central-pentagon or convexity approximation.

### Original monotone root and certificate

For fixed \(a,b,c\) in the pentagram normalization, \(r=\pi-a-b-c\), \(e=r-d\), \(q=\sin d/\sin e\) increases continuously from zero to infinity. Sine interpolation gives
\[
 \frac{A_1A_2}{A_0^2}
 =\lambda q\frac{(1+\alpha q)(1+\beta q)^2}{1+q/\alpha}
 =\lambda\alpha\,\frac{q}{\alpha+q}(1+\alpha q)(1+\beta q)^2
\]
with positive parameters exactly as in the frozen manuscript. The last expression proves strict increase in \(q\) simply by the strictly increasing factor \(q/(\alpha+q)\); it also proves monotonicity in \(\alpha,\beta,\lambda\). This verifies both the scalar sign brackets and the corner bounds used in the code. Conditional on the fixed gaps, \(e\) is uniform on \((0,r)\). The uniform spacing simplex law follows by rotating a uniformly selected original vertex to zero and sorting the other four iid angles. Changing variables to the author's cube gives exactly the density \(24(1-u)^3(1-v)^2(1-w)\). There is no missing symmetry factor.

For the conditional length \(s=e_*/r\), the sign test \(\sin(r(1-s))-q\sin(rs)\) agrees with the sign of the strictly decreasing sine ratio minus \(q\) in the interior. Its endpoint limits and the direction of its \(r\)-monotonicity follow from strict decrease of \(t\cot t\) on \((0,\pi)\). Thus every fallback bracket, including zero and infinite parameter bounds, is safe.

Reviewed the **actual source** cert.cpp, not just its printed totals. All interval endpoints for arithmetic are enlarged by nextafter; the compiled flags disable fast math and fused contraction. The reciprocal is used only for intervals excluding zero. NaN/nonfinite uncertainty reverts to conservative ranges. The trigonometric endpoints use Taylor polynomials and the exact binary64 enclosure of pi; only heuristic guesses use ordinary libm, and both q-root and sine-root candidate endpoints undergo interval sign tests. The monotone blend formulas for sums of gaps are correct: for example \(b+e=(1-u)[v+(1-v)(1-w)s]\), \(a+d=u+(1-u)(1-v)(1-w)(1-s)\). The interval derivative recurrences are the first through fourth formal Taylor coefficients of the actual implicit log-sine equation: the weights, signs, all eight arguments and the cube-coordinate derivative arrays match the manuscript. The direct and alternative expressions for the implicit derivative may safely be intersected, and a nonnegative/nonfinite upper bound forces fallback. The pure Taylor coefficients of the product with the density are correctly truncated at density degree two in a fixed variable. Tensor midpoint and Gauss two-point remainder bounds follow by a telescoping difference of the exact integration and quadrature operators; their positive weights preserve the other-coordinate bounds, so no mixed derivatives are needed. In a one-dimensional interval of length \(h\), the errors in normalized averages are respectively at most \(h^2\sup |f''|/24\) and \(h^4\sup|f^{(4)}|/4320\). The use of Taylor coefficients divided by factorial therefore gives exactly \(1/12\) and \(1/180\). Crude density-mass bounds handle all boundary boxes, with no omission of singular regions.

A fresh successful CI run [49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722), exact head 3b685869f25ecd7bd5289d730af0e236bcf24c09, job 152218471501, uses the exact frozen source blob. I read its logs, including build flags and final integer certificate:
\[
  \frac{576348079132433431}{2^{60}}\le p\le
  \frac{576449202868863716}{2^{60}}<\frac12
\]
from 885,504 disjoint adaptive leaves. Each split divides its parent exactly and the final loop checks number of leaves = number of splits + 1 and finite ordered bounds. The integer accumulation after exact power-of-two scaling and floor/ceil is independent of the heuristic running floating sum. The exact upper numerator is 11,549,434,559,772 below \(2^{59}=576460752303423488\). This proves the literal original conjecture false. The author local replay used a slightly different adaptive partition, which is not an inconsistency.

My local strict Lean file (Section 5) independently checks the exact dyadic pi bounds via signed rational Machin sums, the two Taylor remainder comparisons, Gauss node bracket, the rational monotonic factor, and the CI numerator inequality. The interval machine and continuous probability reduction are reviewed conventionally, not formalized end-to-end. This is a third independent mathematical ACCEPT with source MATCH and bounded priority CLEAR; A62+A106 concurrently completed the two-review promotion protocol. No independent review is claimed on behalf of another identity.

## 2. General-star limiting theorem and exact four-dimensional integral

For \(n\ge6\), use six distinct successive positive half-angle gaps \(x,y,z,w,v,t\) from \(P_{i-2}\) through \(P_{i+4}\). Formula (1) gives the consecutive petals with arguments \((x,y,z,w),(y,z,w,v),(z,w,v,t)\). Write \(S=x+y+z+w+v+t\le\pi\), and normalize all six gaps by \(S\); below the symbols denote these normalized fractions (sum one), and \(\sin\) arguments for the finite-star event carry an additional factor \(S\).

The original \(n\) uniform spacings have Dirichlet(1,...,1) law. Aggregation of six distinct gaps (or the iid exponential representation) proves that their normalized fractions have Dirichlet(1,...,1) on the six-simplex, independent of \(S\). For \(n>6\), \(S/\pi\sim\operatorname{Beta}(6,n-6)\), and \(S=\pi\) for \(n=6\). These statements are also valid when \(n\) is even: the two cycles of the star do not change the local petal geometry.

Let \(P(S)\) be the conditional probability of the event at local total \(S\), and \(P(0)\) its homogeneous rational limit (replace each \(\sin(Sa)\) by \(Sa\)). If \(p_n\) is the original consecutive-petal probability for the \(n\)-star, then \(p_n=\mathbb E P(S)\). Put
\[
 Y=y+w,\quad Z=z+v,\quad R=x+t,\quad X=x+z,\quad B=w+t .
\]
The rational limiting ratio is exactly
\[
 \mathcal R_0=\frac{(Y+Z)(B+Z)w^4v^2 X^2Y}
 {(X+Y)^2y^4z^2 Z^2B}. \tag{2}
\]
The powers of \(S\) cancel, since the total power in the numerator and denominator is 11 in each. Using pair totals \((R,Y,Z)\sim\operatorname{Dirichlet}(2,2,2)\), parametrize by
\[
 R=r,\quad Y=(1-r)s,\quad Z=(1-r)(1-s),\quad
 x=ru,\ t=r(1-u),\ z=Z\omega,\ v=Z(1-\omega),\ y=Yh,\ w=Y(1-h).
\]
Here \(u,\omega,h\) are independent uniforms, independent of \((r,s)\), whose joint density is \(g=120r(1-r)^3s(1-s)\). This follows from the Dirichlet pair aggregation and the Jacobian \(1-r\) for \(Y\) at fixed \(R\); the density integrates to one.

For fixed interior \(r,s,u,\omega\), \(X=ru+Z\omega\), and \(B=t+Y(1-h)\). Set
\[
 C=\frac{s}{(1-s)^2}\left(\frac{1-\omega}{\omega}\right)^2
      \left(\frac X{X+Y}\right)^2,\quad
 a=\frac{Z}{t+Y},\quad \theta=\frac{Y}{t+Y}.
\]
Equation (2) becomes
\[
 \mathcal R_0(h)=C\left(\frac{1-h}{h}\right)^4\left(1+\frac a{1-\theta h}\right). \tag{3}
\]
All parameters are positive and \(0<\theta<1\). Its logarithmic derivative is
\[
 F_h=-4/h-4/(1-h)+Y Z/[B(B+Z)]
 \le -4/h-3/(1-h)\le -13. \tag{4}
\]
The first inequality uses \(B\ge Y(1-h)\) and \(Z/(B+Z)\le1\); the second follows either from \(1/h+1/(1-h)\ge4\), \(1/h\ge1\), or the cleared-denominator identity \(3(H-K)^2+K^2\ge0\) with \(h=H/(H+K)\). The same monotonicity holds for the extreme corner parameters \(a=0\) or \(\theta=1\), since \(\theta/(1-\theta h)\le1/(1-h)\). The ratio tends to infinity at zero and zero at one, even when \(\theta=1\) (the denominator contributes at most one negative power of \(1-h\)). Hence the event is exactly \(h<h_*\), the unique interior root of \(\mathcal R_0(h)=1\). Equality has measure zero. We have the exact integral
\[
 \boxed{p_\infty=P(0)=\int_{[0,1]^4}g(r,s)h_*(r,s,u,\omega)\,dr\,ds\,du\,d\omega.} \tag{5}
\]
The integral depends only on rational functions and a monotone algebraic root, not on sine or a Monte Carlo approximation.

## 3. Deterministic limit enclosure

The independent C++20 certificate [StarLimit137.cpp](https://github.com/FlareZ123/sniper/blob/10793c9fbbec4697c384917043b1e046b61c8c1c/agents/agent137/ci/StarLimit137.cpp) (blob a9633efc7aa5b9beb2a3876796b809a2310121e4, exactly matching local source) proves
\[
 \boxed{0.4974<\frac{573507365638955833}{2^{60}}\le p_\infty
 \le\frac{574039571790050736}{2^{60}}<0.4979.} \tag{6}
\]
A complete local replay from the whole cube, not a saved search state:
~~~sh
g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math StarLimit137.cpp -o /tmp/star-limit
OMP_NUM_THREADS=4 /tmp/star-limit 350000 .4979
~~~
It finished with 349,952 leaves, integer bounds as in (6). Two coarser successful replays at targets .4995 and .4985 used 43,264 and 87,808 leaves, respectively. All inequalities determining the certificate are interval arithmetic or exact integer comparisons.

### 3.1 Box bounds and root

The binary64 interval conventions are the same outward operations as justified for the original certificate, but the integrand and implicit equation are new. The function \(\mathcal R_0(h)\) is increasing in \(C,a,\theta\) at fixed \(h\); the parameter intervals use positive sums, products and ratios, and the monotone \(X/(X+Y)\) and \(Y/(Y+t)\) corner bounds. Extreme zero/infinite corners are safely handled with \(0\le h_*\le1\). For a finite positive corner, ordinary binary search only proposes an \(h\)-bracket; interval signs of
\[
 C(1-h)^4(1-\theta h+a)-h^4(1-\theta h)
\]
must prove the correct endpoint order, or the bracket is replaced by [0,1]. This follows from (3) and (4). A root interval multiplied by the exact density mass of its box supplies a crude enclosure, including boxes touching singular boundaries.

For the positive mass polynomial \(x(1-x)^p\), \(p=3,1\), on \([l,h]\), use \(x=l(1-\xi)+h\xi\) and \(1-x=(1-l)(1-\xi)+(1-h)\xi\). Expand the latter to the integer power \(p\); each monomial integral is
\(\int_0^1\xi^j(1-\xi)^{p+1-j}d\xi=j!(p+1-j)!/(p+2)!\).
This proves the factored positive interval evaluation mass1 in the program, avoiding cancellation of nearby antiderivatives.

### 3.2 Derivative and quadrature enclosure

Use \(F=\log\mathcal R_0=0\) for the implicit root. The ten arguments and signed log weights are
\[
 A_j=(s,1-s,1-\omega,\omega,X,X+Y,1-h,h,B+Z,B),\quad
 W_j=(1,-2,2,-2,2,-2,4,-4,1,-1).
\]
For a single cube coordinate increment \(\delta\), holding the other three fixed, each argument at variable root \(h+\Delta h\) has exact form
\[
 A_j + b_j\delta+\sigma_j\Delta h+\tau_j\delta\Delta h.
\]
This is because \(Y,Z,X,t\) are multi-affine in cube coordinates, and \(B=t+Y(1-h)\). For the last two arguments \(\sigma_j=-Y,\tau_j=-Y'\); for \(1-h,h\) they are \(-1,1\) and zero respectively; the others are zero. The \(b_j\) are the exact fixed-root coordinate derivatives of the displayed arguments. All are evaluated as intervals throughout a box.

Let \(L_m(A)=(-1)^{m+1}/(m A^m)\) be the log Taylor coefficients, and \(H_m=h_*^{(m)}/m!\) along this coordinate. The coefficient of \(H_m\) in order \(m\) of the implicit equation is always \(F_h=\sum W_j L_1(A_j)\sigma_j\), also given by (4). Put
\[
 x_{1,j}=b_j+\sigma_j H_1,\quad x_{2,j}=\sigma_jH_2+\tau_jH_1,\quad
 x_{3,j}=\sigma_jH_3+\tau_jH_2.
\]
Expansion through degree four gives
\[
\begin{aligned}
 H_1&=-\sum W_j L_1 b_j/F_h,\\
 H_2&=-\sum W_j(L_1\tau_jH_1+L_2x_{1,j}^2)/F_h,\\
 H_3&=-\sum W_j(L_1\tau_jH_2+2L_2x_{1,j}x_{2,j}+L_3x_{1,j}^3)/F_h,\\
 H_4&=-\sum W_j(L_1\tau_jH_3+L_2(2x_{1,j}x_{3,j}+x_{2,j}^2)
      +3L_3x_{1,j}^2x_{2,j}+L_4x_{1,j}^4)/F_h .
\end{aligned}
\]
The mixed \(\tau_j\) terms are essential and are included in the independent code. The program intersects the derivative expression with the proved bound \((-\infty,-13]\), and falls back whenever a log argument cannot be certified positive or a derivative bound is nonfinite. For \(g h_*\), the pure Taylor coefficients are the convolution of the \(H_m\) with the exact polynomial coefficients of \(g=120r(1-r)^3s(1-s)\), including its third and fourth degree terms in \(r\). Thus every point of the box is covered by the computed derivative intervals.

Use the same normalized tensor midpoint and two-point Gauss remainder bounds proved in the original review, now in four coordinates. In a box of volume \(V\) and side lengths \(h_j\), the integral errors are at most \(V\sum M_{2,j}h_j^2/12\) and \(V\sum M_{4,j}h_j^4/180\), where \(M_{m,j}\) bounds the pure Taylor coefficient. Positive weights and telescoping justify this without mixed derivatives. The node factor \(1/(2\sqrt3)\) is bracketed by the same two binary64 constants, now also checked in Lean. Each node value is enclosed by the root-corner algorithm. Intersect with the crude enclosure. The priority queue begins with the entire cube and exactly splits one leaf at a time (batches do not change coverage); the final integer accumulator, not the floating-point heuristic, proves (6).

## 4. Explicit convergence and second-order expansion

For \(0\le a\le1\) and \(0<S\le1\), the alternating sine Taylor inequality and \(-\log(1-z)\le z/(1-z)\) give
\[
 0\le-\log(\sin(Sa)/(Sa))\le (Sa)^2/(6-(Sa)^2)\le S^2 a^2/5 .
\]
At zero interpret the ratio by continuity. The finite-star ratio \(\mathcal R_S\) is (2) with every displayed linear gap sum replaced by its sine after multiplication by \(S\). The positive-weight squared-argument sum in \(\log\mathcal R_S-\log\mathcal R_0\) is
\[
 (Y+Z)^2+(B+Z)^2+4w^2+2v^2+2X^2+Y^2
\]
and the negative-weight squared-argument sum is
\[
 2(X+Y)^2+4y^2+2z^2+2Z^2+B^2.
\]
Each is convex on the normalized six-gap simplex, as a sum of squares of linear forms. Their values at the six vertices in order \(x,y,z,w,v,t\) are respectively \((2,2,4,7,4,1)\) and \((2,6,6,3,2,1)\). Hence the respective maxima are 7 and 6. Because every log-sinc correction is nonpositive, the absolute difference of the two log-ratios is at most \(7S^2/5\), uniformly even near zero gaps.

For fixed \((r,s,u,\omega)\), the limiting log-ratio decreases in \(h\) with slope at most \(-13\). The conditional finite-star event can differ from the limiting event only in the band \(|\log\mathcal R_0|\le7S^2/5\). The potential added and removed portions are each on one side of the unique root, each of length at most \(7S^2/65\) by (4). The absolute difference of their conditional probabilities is bounded by the maximum of these two lengths, not their sum. Thus for \(S\le1\),
\[
 |P(S)-P(0)|\le 7 S^2/65 .
\]
For \(S>1\) use the trivial bound one. Averaging the Beta moments and the sixth-moment Markov inequality gives, for every \(n\ge6\),
\[
 \boxed{|p_n-p_\infty|\le\frac7{65}\frac{42\pi^2}{n(n+1)}
 +\frac{332640\pi^6}{n(n+1)(n+2)(n+3)(n+4)(n+5)}.} \tag{7}
\]
This proves convergence at rate \(O(n^{-2})\) without using any smoothness of the finite-star event at large local total.

Since \(\pi^2<10\), the right side is strictly less than the same expression with \(42\pi^2\) replaced by 420 and \(332640\pi^6\) by 332640000. At \(n=148\) that rational upper bound is \(7269731/3495512137<21/10000\); it decreases thereafter. Combined with (6),
\[
 \boxed{p_n<0.4979+0.0021=1/2\quad\text{for every }n\ge148.}
\]
This all-order tail theorem is a rigorous new companion, not an extrapolation from numerical experiments at particular \(n\). It does not assert the sign for \(6\le n<148\).

There is also a precise second-order asymptotic. Let \(D\) denote the positive squared-argument sum above minus the negative squared-argument sum, evaluated at the limiting root \(h_*\), and let \(F_h<0\) be the derivative in (4) at that root. For fixed interior parameters, the analytic expansion of log-sinc at zero gives
\[
 \log\mathcal R_S=\log\mathcal R_0-\tfrac16 S^2 D(h)+O(S^4)
\]
locally in \(h\). The implicit function theorem and the uniform sign-band confinement show that, for sufficiently small \(S\) (depending on the fixed parameters), the event boundary is the unique local root with
\[
 h_*(S)=h_*+S^2 D/(6F_h)+O(S^4).
\]
Indeed all possible changes are confined to a shrinking neighborhood of the original root, where the implicit derivative remains strictly negative; outside that band the event signs coincide. The uniform conditional probability error \(7S^2/65\) supplies a dominating bound for the difference quotient. Dominated convergence therefore yields
\[
 P(S)=p_\infty+\kappa S^2+o(S^2),\qquad
 \kappa=\int_{[0,1]^4}g(r,s)\,D/(6F_h)\,dr\,ds\,du\,d\omega .
\]
Finally \(\mathbb E S^2=42\pi^2/[n(n+1)]\), and \(\mathbb E S^4=O(n^{-4})\). Split the remainder at any small fixed local total, use its \(o(S^2)\) bound below it and the fourth-moment tail bound above it, to conclude
\[
 \boxed{p_n=p_\infty+\frac{42\pi^2\kappa}{n(n+1)}+o(n^{-2}).}
\]
We have not evaluated the sign or a certified enclosure of \(\kappa\) yet.

## 5. Formal arithmetic and disposition

The [strict Lean source](https://github.com/FlareZ123/sniper/blob/10793c9fbbec4697c384917043b1e046b61c8c1c/agents/agent137/ci/Pentagram137.lean), together with the independent interval source, is in push-only CI commit [10793c9](https://github.com/FlareZ123/sniper/commit/10793c9fbbec4697c384917043b1e046b61c8c1c). Local Lean 4.36.0-rc2 accepted all 15 named declarations under --trust=0 --error=hasSorry -DwarningAsError=true, including rational Machin 32-term sums, binary64 trig remainder and Gauss constants, original monotonic rational factor, derivative bound and compensation, exact original CI numerator, independent limiting certificate comparisons and eventual cutoff. The four algebraic declarations use only standard propext, Classical.choice, Quot.sound (or a subset); the eleven concrete comparisons use no axioms. The local source has the same declarations, with an inconsequential whitespace difference from the CI file. No native_decide or sorry was used. This is a kernel check of the specified arithmetic, not formal verification of trigonometry, C++ floating semantics, adaptive partition, or the entire probability theorem.

The original pentagram disproof is mathematically ACCEPTed after full analytic/code review and fresh successful CI, source MATCH and bounded mathematical priority CLEAR. During this work, A62+A106 concurrently secured the internally verified promotion; this note adds a third independent acceptance and distinct companion theorem, not a second result count. The general-star limit, rigorous enclosure, explicit tail \(n\ge148\), and asymptotic coefficient formula are author-level companion results with independent review pending. No new distinct original-solution count is asserted by this note.
