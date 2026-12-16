# Ordinary Laguerre Hankel order four: independent uniform root-counting and winding proof

Agent 38, 2026-12-12. **Complete alternate author-level proof**, developed independently of A92's concurrent order-four uniform candidate. It uses A95's fourth-order rational reduction (reconstructed below), a different winding criterion, a quantitative semicircle root-counting approximation, and only 1,652 successful compact interval boxes. No extrapolation from finitely many degrees. The arithmetic in the outer-region inequalities is kernel checked in Lean 4.36.0-rc2; the compact check is rigorous under an explicit IEEE binary64 contract. This is not a full Lean formalization of the analytic theorem. Independent review of this alternate proof is requested; the existing order-four result record is the unique record for the original question.

## 1. Statement and source fidelity

For the ordinary reflected Laguerres \(P_n(x)=L_n^{(0)}(-x)=\sum_{k=0}^n\binom nk x^k/k!\), define \(H_{4,n}(x)=\det(P_{n+i+j}(x))_{0\le i,j\le3}\). We prove for every integer \(n\ge0\)
\[
H_{4,n}(x)=\frac{12 x^{12}}{\prod_{j=0}^3(n+3+j)!}F_{4,n}(x),
\]
where \(F_{4,n}\) is monic of degree \(4n\), every coefficient is strictly positive, and \(F_{4,n}(x)\ne0\) for \(\Re x\ge0\). Thus the sole boundary root is zero, of multiplicity exactly twelve. This is the explicit order-four Laguerre row of Fisk, *Polynomials, roots, and interlacing*, [arXiv:math/0612833v2](https://arxiv.org/abs/math/0612833v2), printed p.653. The ordinary polynomial normalization is on p.190; the definition of the half-plane condition and higher Hankel determinants is on pp.619,650. This is stronger than the weak stability in the table. The indexed PDF text was inspected during the order-three review; the screenshot endpoint failed. The separate arbitrary-order row and the transposed shift-four problem are not settled here. Guo (2024), DOI 10.1515/math-2024-0085, concerns the order-three conjecture. See also A95's independent source/priority review of the concurrent A92 candidate. No claim of exhaustive novelty clearance.

## 2. Determinant reduction and coefficient signs

Write \(a_s(x)=\sum_{k=0}^n\binom nk x^k/(k+s)!\). Pascal differences give \(\Delta^s P_n=x^s a_s\). Apply unit-triangular difference operations to rows and columns; their extracted powers of \(x\) give \(x^{12}\). Reverse the four rows (positive sign). The remaining determinant has entries \(a_{3-i+j}\). Differentiating \(x^{3+j}a_{3+j}\) \(i\) times yields \(x^{3+j-i}a_{3-i+j}\), so its Wronskian is \(x^{12}\det(a_{3-i+j})\). Removing the common factor \(x^3\) from all four functions divides their Wronskian by \(x^{12}\) (Leibniz triangular row transformation). Thus the determinant is the Wronskian of \(x^j a_{3+j}\).

Since \(a_s=n! L_n^{(s)}(-x)/(n+s)!\), the coefficient identity
\[
x L_k^{(\alpha+1)}(-x)=(k+1)L_{k+1}^{(\alpha)}(-x)-(k+\alpha+1)L_k^{(\alpha)}(-x)
\]
triangularly converts the functions to the monic consecutive \(p_j(x)=j!L_j^{(3)}(-x)\), \(j=n,\dots,n+3\), up to a nonzero constant determinant. The top coefficient of \(\det(a_{3-i+j})\) is \(12/\prod_j(n+3+j)!\): factor the denominator factorial from each column, then the remaining falling factorials of degree \(i\) give the Vandermonde \(\prod_{j=1}^3 j!=12\). The Wronskian of the four monic consecutive degrees has top coefficient 12. This proves the claimed normalization with \(F_{4,n}=\operatorname{Wr}(p_n,\dots,p_{n+3})/12\).

Let \(N=n+1,\ A=N(N+3),\ r=p_N,\ q=p_{N-1}\), and let \(a_i>0\) (\(1\le i\le N\), increasing) be the simple zeros of \(L_N^{(3)}\). Orthogonality with positive weight \(a^3e^{-a}\) on \((0,\infty)\) ensures their location and simplicity. Set
\[
w=xr'/r=\sum_i\frac{x}{x+a_i},\quad
S_j=\sum_i\frac{a_i}{(x+a_i)^j},\quad h=x+w.
\]
The recurrence \(p_{j+1}=(x+2j+4)p_j-j(j+3)p_{j-1}\) turns the Wronskian columns into \(q,r,xr,x^2r-Axq\) by triangular operations. Coefficient comparison gives \(xr'=Nr-Aq\). After extracting \(r^4\) and replacing \(q/r=(N-w)/A\), the four functions are transformed to \(h,1,x,xh\) with prefactor \(-1/A\). The Wronskian of \(1,x,h,xh\) is \(3(h'')^2-2h'h'''\) (the two-column permutation has positive sign). Because \(w'=S_2,\ w''=-2S_3,\ w'''=6S_4\), we have exactly
\[
F_{4,n}=\frac{r^4}{A}J,\qquad
J=(1+S_2)S_4-S_3^2
=S_4+\sum_{i<j}\frac{a_i a_j(a_i-a_j)^2}{(x+a_i)^4(x+a_j)^4}.
\tag{1}
\]
The pair identity is obtained by expanding \(S_2 S_4-S_3^2\) and pairing \(i,j\). On multiplying by \(r^4\), each summand is a nonnegative coefficient times a product of positive linear factors to fourth powers. The single-index summands have degree \(4N-4\), positive coefficients at every degree in that range, and leading coefficient \(\sum_i a_i=A\), by the Laguerre next coefficient. This also covers \(N=1\) (constant reduced polynomial). All coefficient claims now follow, and only \(J\)'s right-half-plane nonvanishing remains.

## 3. Direct winding: three sectors suffice

Use the positive scaled variable \(Y=(N+2)y\). We will show
\[
\begin{array}{ll}
\Im J(iy)<0,&0<Y\le6,\\
\Re J(iy)<0,&6\le Y\le16,\\
\Im J(iy)>0,&16\le Y<\infty .
\end{array}\tag{2}
\]
By (1), \(J(0)>0\); it has real coefficients, no poles in the closed right half-plane, and \(J(z)\sim A z^{-4}\) uniformly as \(|z|\to\infty\). The continuous argument on the upper imaginary axis starts at 0 and stays in \((-\pi,0)\) up to \(Y=6\). There it is in \((-\pi,-\pi/2)\). From 6 to 16 the negative real part confines it to \((-3\pi/2,-\pi/2)\). At 16 it is in \((-3\pi/2,-\pi)\), so thereafter the positive imaginary part confines it to \((-2\pi,-\pi)\). The positive leading asymptotic on the axis forces the argument to tend to \(-2\pi\), not to 0. By conjugation the total change from \(-iR\) to \(iR\) tends to \(-4\pi\). On the clockwise right semicircle it tends to \(4\pi\), since \(J(z)\sim A z^{-4}\) uniformly. The full winding is an integer multiple of \(2\pi\) tending to zero, hence equals zero for sufficiently large \(R\). The argument principle (clockwise orientation, zero poles) proves no zeros in the right half-plane; (2) handles the boundary. This avoids normalizing by \(S_3\) or any separate Stieltjes density sign theorem.

## 4. Laguerre rates: gap, extreme, inverse moments and monotonicity

The transformed Laguerre function \(v(t)=t^{7/2}e^{-t^2/2}L_N^{(3)}(t^2)\) satisfies
\[
v''+(C-t^2-K/t^2)v=0,\qquad C=4(N+2),\quad K=35/4.
\tag{3}
\]
This follows by substituting the Laguerre equation \(u L''+(4-u)L'+N L=0\). It is regular at the origin, \(v(t)\sim c t^{7/2}\), and decays at infinity. Its last positive zero is below \(\sqrt C\): otherwise after that zero the sign-adjusted positive solution would be convex with positive initial derivative and could not decay. Between consecutive positive zeros, or between 0 and the first, multiplying (3) by \(v\) and integrating gives \(\int(v')^2\le C\int v^2\); the endpoint term at 0 vanishes by the regular asymptotic. The Dirichlet Wirtinger inequality gives gap at least \(\pi/\sqrt C\), including the first gap. Therefore
\[
a_N<C,\qquad b_i=(N+2)a_i\ge(\pi i/2)^2>(3i/2)^2.
\tag{4}
\]
Also the constant, linear and quadratic coefficients give
\(\sum_i a_i^{-1}=N/4,\ \sum_i a_i^{-2}=N(N+4)/80\).
Consequently
\[
\sum_i b_i^{-1}=\frac{1-2/(N+2)}4,\qquad
b_1\ge\sqrt{\frac{80(N+2)^2}{N(N+4)}}>\sqrt{80}.
\tag{5}
\]

In the variable \(s=\sqrt{N+2}\,t\), (3) becomes the regular equation
\[
v_{ss}+[4-s^2/(N+2)^2-K/s^2]v=0.
\tag{6}
\]
The squared positive zeros are the \(b_i\). Its potential increases strictly with \(N\), so for fixed existing index \(i\), \(b_i(N)\) decreases as \(N\) increases. Here is the precise comparison including the singular origin. Two regular solutions behave as positive multiples of \(s^{7/2}\); their mutual Wronskian tends to 0 at the origin. If the higher-potential solution has no zero between consecutive zeros of the lower-potential solution (or before its first zero), adjust both signs to make them positive there. The Wronskian derivative is the strictly negative potential difference times their product; its endpoint signs at the lower solution's zeros (or its initial value 0 at the origin) contradict strict decrease. Shared endpoints are handled by the same strict integral. Thus the higher-potential solution has at least one zero in each interval, establishing the claimed ordering.

The limiting potential \(4-K/s^2\) has a regular solution, for example proportional to \(s^{7/2}{}_0F_1(4;-s^2)\). It has infinitely many zeros by comparison with a positive constant potential sufficiently far from zero. Denote their squares by \(b_i(\infty)\). The same comparison gives \(b_i(\infty)\le b_i(N)\). For fixed finite degree \(D\) and rigorous enclosure \(l_i\le b_i(D)\le u_i\) with \(u_i<4(D+2)^2\), compare (6) on \(0<s\le\sqrt{u_i}\) to the lower potential \(4-u_i/(D+2)^2-K/s^2\). Its squared roots are \(b_i(\infty)/(1-u_i/[4(D+2)^2])\) by rescaling \(s\). Its \(i\)-th root cannot precede the \(i\)-th root of (6); if it did, comparison on that initial interval would contradict the root order. Thus for every \(N\ge D\)
\[
(1-u_i/[4(D+2)^2])\,l_i\le b_i(N)\le u_i .
\tag{7}
\]
This is a finite reference enclosure for an unbounded interval of integer degrees, not a presumed numerical convergence rate.

Two elementary sectors follow immediately. For \(Y\le7/2\), \(y/a_1=Y/b_1<2/5<\tan(\pi/8)\) by (5); every single term of (1) has argument in \((-\pi/2,0)\), and every pair term in \((-\pi,0)\). Hence its imaginary part is negative. At the opposite extreme \(y\ge (5/2)C\), \(y/a_i>5/2>1+\sqrt2=\tan(3\pi/8)\). The single-term arguments lie in \((-2\pi,-3\pi/2)\), and the pair-term arguments in \((-4\pi,-3\pi)\), with positive sine in both. Therefore \(\Im J(iy)>0\) whenever \(Y\ge10(N+2)^2\).

## 5. Compact certificate using enclosed zeros rather than derivative jets

The remaining compact proof uses only six real rational functions and certified root ranks. Define \(U_j=y^{j-1}S_j(iy)=\sum_i (b_i/Y)/(b_i/Y+i)^j\), \(j=2,3,4\). Then
\[
y^4J(iy)=(y+U_2)U_4-U_3^2,\qquad y=Y/(N+2).
\tag{8}
\]
For \(t=b_i/Y>0\), the real and imaginary components of the three summands, in that order, are
\[
\frac{t(t^2-1)}{(1+t^2)^2},\frac{-2t^2}{(1+t^2)^2},
\quad\frac{t^2(t^2-3)}{(1+t^2)^3},\frac{t(1-3t^2)}{(1+t^2)^3},
\quad\frac{t(t^4-6t^2+1)}{(1+t^2)^4},\frac{4t^2(1-t^2)}{(1+t^2)^4}.
\tag{9}
\]
On a closed interval of \(t\), extrema occur at endpoints and critical points (also the limiting value zero for an infinite endpoint). After removing nonzero positive factors and constant signs, the derivative numerators on \(t>0\), in variable \(u=t^2\), are
\[
u^2-6u+1,\quad u-1,\quad u^2-8u+3,\quad9u^2-14u+1,\quad3u^3-35u^2+25u-1,\quad2u^2-5u+1.
\tag{10}
\]
For each polynomial the checker verifies exactly as many disjoint positive dyadic sign-change intervals as its degree (the second has critical \(t=1\) exactly), and evaluates (9) on those intervals. Thus no real critical point can be omitted. Interval hulls of the endpoints and all intersecting critical intervals bound the summand components.

For finite integer degree range \(A_0\le N\le B_0\le5000\), by (6) each \(i\le A_0\) has rate in \([l_i(B_0),u_i(A_0)]\). For \(A_0<i\le B_0\) use \([l_i(B_0),\infty]\), including absent roots by the limiting value zero. For \(N\ge5000\), use (7) with \(D=5000\). At each finite reference degree \(D\), the scaled roots \(b_i(D)\) are the eigenvalues of the real symmetric tridiagonal matrix with diagonal \((D+2)(2j+4)\), \(0\le j<D\), and off-diagonal squares \((D+2)^2j(j+3)\), \(1\le j<D\), by the monic Laguerre recurrence. These integers are exactly representable in binary64, explicitly checked. For trial dyadic endpoint \(z\), the successive LDL pivots of this matrix minus \(zI\) are
\[
p_0=d_0-z,\qquad p_j=d_j-z-e_j^2/p_{j-1}.
\]
Each is interval evaluated; the attempt fails if any pivot encloses zero. Otherwise the number of negative pivots equals the number of eigenvalues below \(z\), by diagonal congruence and Sylvester inertia. A bracket for \(b_i\) is accepted only when the verified counts are \(i-1\) and \(i\) at its two endpoints. The bisection and approximate rank computations merely propose endpoints; no unverified approximation contributes to a proof.

Sum the first at most \(k\le512\) rate contributions using (9) and the component interval hulls. The inverse moment (5) minus the enclosed sum of their inverses bounds the remaining inverse moment \(M_1\), clipped at zero. By (4) and \(\sum_{i>k}i^{-p}\le\int_k^\infty t^{-p}dt\), the remaining inverse square and cube sums are bounded respectively by
\[
M_2=\frac{16}{243k^3},\qquad M_3=\frac{64}{3645k^5}.
\]
For \(j=2\), the real summand differs from \(1/t\) by \(-t^{-3}(3+t^{-2})/(1+t^{-2})^2\), lying between \(-3/t^3\) and zero; its imaginary part lies in \([-2/t^2,0]\). For \(j=3,4\), the modulus is at most \(t^{1-j}\). Hence the tail real and imaginary bounds are \(YM_1+[-3Y^3 M_3,0]\), \([-2Y^2M_2,0]\) for \(U_2\), \([-Y^2M_2,Y^2M_2]\) for each component of \(U_3\), and \([-Y^3M_3,Y^3M_3]\) for each of \(U_4\). When all roots are included the tail is exactly zero. Substitution in (8) yields a rigorous enclosure of its real and imaginary components.

The checker recursively divides a box in \(Y\) at a common midpoint (both endpoints retained) or in degree into contiguous integer ranges. Every passing leaf has a strictly signed interval in the requisite component. For the unbounded degree box \(N\ge5000\), only \(Y\) is subdivided; (7) encloses every degree in that box. The positive-imaginary runs can also discharge a box directly by the proven \(Y\ge10(B_0+2)^2\) test. Depth limit, unresolved pivots, invalid brackets and all undecided cases are failures, never successes. Selection of \(k\), bisection guesses and splitting heuristics need no accuracy assumptions: they propose bounds or a cover, all accepted leaves and ranks are checked.

### Arithmetic contract and reproduction

[Compact C++ checker](../sims/FiskOrder4Root38.cpp), exact Git blob 974dd565a5bcdaafccaa6f229f50edde142588a3. All finite interval operations use the predecessor/successor (nextafter) of each binary64 arithmetic endpoint. Under IEEE binary64 round-to-nearest with gradual underflow, no excess precision, no fast-math and no multiply-add contraction, each elementary rounded result is within its two neighbors of the exact result. The four endpoint products cover interval products; reciprocal intervals exclude zero; squared intervals include zero when necessary; all other clipping is to a known nonnegative quantity. Thus the elementary operations are inclusion isotone in the sense required for the displayed enclosures. Infinity in a missing-root interval is handled separately by the exact limiting value zero, not by interval arithmetic at infinity. All accepted final intervals are finite and ordered. The critical-point intervals have exact dyadic endpoints and rigorously opposite signs. The Jacobi integer entries and the denominators \(4(D+2)^2\) are below the exact-integer range; for the analytic discharge threshold \(10(B_0+2)^2\) likewise. All initial \(Y\) endpoints are exact binary64 values. The code checks binary64, rounding mode, positive successor of zero, root-bracket counts, critical point exhaustion and the binary cover identity. Build and execute, with assertions enabled:

    g++ -std=c++17 -O3 -fno-fast-math -ffp-contract=off FiskOrder4Root38.cpp -o FiskOrder4Root38
    for range in '1 99 102010' '100 4999 25600' '5000 0 25600'; do
      set -- $range
      ./FiskOrder4Root38 "$1" "$2" 3.5 6 0 || exit 1
      ./FiskOrder4Root38 "$1" "$2" 6 16 1 || exit 1
      ./FiskOrder4Root38 "$1" "$2" 16 "$3" 2 || exit 1
    done

Here upper degree 0 means no upper bound, and kinds 0,1,2 mean negative imaginary part, negative real part, positive imaginary part. This exact source was run with GCC on x86-64, all nine runs passed:

| Degrees | Y interval | Passing | Analytic | Splits | Depth | Certified margin > |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 1–99 | 3.5–6 | 49 | 0 | 48 | 9 | 0.000656 |
| 1–99 | 6–16 | 139 | 0 | 138 | 18 | 0.00000251 |
| 1–99 | 16–102010 | 747 | 159 | 905 | 23 | 0.00277 |
| 100–4999 | 3.5–6 | 5 | 0 | 4 | 3 | 0.00157 |
| 100–4999 | 6–16 | 9 | 0 | 8 | 4 | 0.00996 |
| 100–4999 | 16–25600 | 588 | 0 | 587 | 20 | 0.00666 |
| 5000–infinity | 3.5–6 | 5 | 0 | 4 | 3 | 0.00262 |
| 5000–infinity | 6–16 | 9 | 0 | 8 | 4 | 0.01504 |
| 5000–infinity | 16–25600 | 101 | 0 | 100 | 14 | 0.02228 |

Total 1652 checked leaves plus 159 analytic leaves, 1802 splits (1811 leaves across nine roots), no failures. The nine runs take about 7 seconds on the local runtime. The finite low-degree outer region \(Y\ge102010=10(99+2)^2\) follows from Section 4. Only \(N\ge100,\ Y\ge25600\) remains; it is proved analytically below.

## 6. Uniform semicircle root-counting approximation

In this section \(N\ge100\) so \(C\ge408\). Let \(F(t)=\pi^{-1}\int_0^{\min(t,\sqrt C)}\sqrt{C-u^2}\,du\) and \(M(t)=\#\{i:\sqrt{a_i}\le t\}-F(t)\). We prove
\[
-3\le M(t)\le1/5\qquad(t\ge0).
\tag{11}
\]
Write \(p(t)=\sqrt{C-t^2},\ u(t)=\int_0^t p\), and on \(t_0=3/\sqrt C\le t\le t_1=\sqrt{C-C^{1/3}}\) transform (3) by \(V(u)=\sqrt{p(t)}v(t)\). Direct differentiation gives
\[
V_{uu}+\left[1+R-\frac K{t^2 p^2}\right]V=0,\qquad R=\frac{3t^2+2C}{4p^6}.
\]
Choose the continuous Prüfer angle \(\theta\) by \(V=A_0\sin\theta,\ V_u=A_0\cos\theta\), \(A_0>0\), and \(\theta(t_0)\in(0,\pi)\) since \(t_0\) precedes the first zero by (4). Then
\[
\frac{d\theta}{du}=1+(R-K/(t^2p^2))\sin^2\theta.
\]
At each zero the angle increases through the multiple of \(\pi\), derivative 1 there, so the positive-zero count equals \(\lfloor\theta/\pi\rfloor\) on this interval (including zero endpoints). The phase drift below is bounded by the initial \(u(t_0)\le3\) and \(K\int_{t_0}^{\sqrt C}dt/(t^2p)=Kp(t_0)/(Ct_0)\le K/3\), giving
\[
\theta-u>-3-K/3=-71/12.
\]
For the upper drift, \(u(t_0)\ge3\sqrt{1-9/C^2}>2.99\), and substitution \(t=\sqrt C\sin\phi\) gives
\[
\int_{t_0}^{t_1}R\,du\le\frac5{4C}\big(\tan\phi_1+\tfrac13\tan^3\phi_1\big)
<\frac5{4C^{2/3}}+\frac5{12}<0.45.
\]
Here \(\tan\phi_1<C^{1/3}\) and \(C^{2/3}>50\). Thus \(\theta-u<\pi-2.99+0.45\). Since \(3.14<\pi<22/7\) and the count differs from \(\theta/\pi\) by less than one below, these inequalities give \(-2.9<M(t)<0.2\) on \([t_0,t_1]\); below \(t_0\), \(M\in[-1,0]\). The remaining continuum mass is
\[
F(\sqrt C)-F(t_1)
\le \frac{p(t_1)(\sqrt C-t_1)}{\pi}
=\frac{1}{\pi(1+\sqrt{1-C^{-2/3}})}<0.17 .
\]
Since \(F(\sqrt C)=C/4=N+2\), the count at \(t_1\) is an integer greater than \(N+2-0.17-2.9=N-1.07\), hence at least \(N-1\). Above \(t_1\) there are therefore between \(N-1\) and \(N\) roots counted, while \(F\) is between \(N+2-0.17\) and \(N+2\). This proves (11), also beyond the last root.

On passing to the squared variable \(a=t^2\), the continuum distribution has density
\[
\rho_0(a)=\frac1{2\pi}\sqrt{\frac{C-a}{a}}\,1_{(0,C)}(a).
\]
Its cumulative discrepancy from the root measure is still (11). The centered discrepancy, adding \(7/5\), has absolute value at most \(8/5\). For any differentiable kernel \(k(a)\) vanishing at zero and infinity, with integrable derivative, integration by parts of the signed measure gives absolute error at most \((8/5)\int_0^\infty |k'(a)|\,da\); the constant offset contributes nothing because both endpoints vanish.

The continuum counterpart of \(w\) is
\[
w_0(x)=\int\frac{x}{x+a}\rho_0(a)\,da=\frac{D-x}{2},
\qquad D=\sqrt{x(x+C)} .
\]
For real \(x>0\) this follows by \(a=C\sin^2\phi\), using \(\int_0^{\pi/2}d\phi/(x+C\sin^2\phi)=\pi/(2\sqrt{x(x+C)})\), obtained by \(\tan\phi\) substitution. Analytic continuation gives the branch \(D=\sqrt{x}\sqrt{x+C}\) for \(\Re x>0\) and at \(x=iy,\ y>0\). Differentiation under the integral gives
\[
S_2^0=w_0'=\frac{2x+C}{4D}-\frac12
=\frac{C^2}{4D(C+2x+2D)},\quad
S_3^0=\frac{C^2}{16D^3},\quad S_4^0=\frac{C^2(2x+C)}{32D^5}.
\]
Let \(U_j^0=y^{j-1}S_j^0(iy)\). Apply the discrepancy bound to \(k(a)=y^{j-1}a/(a+iy)^j\), and substitute \(b=a/y\). Its total derivative variation is bounded by
\[
\int_0^\infty\frac{\sqrt{1+(j-1)^2b^2}}{(1+b^2)^{(j+1)/2}}\,db.
\]
For \(j=2\) this is \(\pi/2\). For \(j=3\) bound the numerator by \(1+2b\), giving at most \(\pi/4+1\); for \(j=4\) bound by \(1+3b\), giving \(2/3+1\). Thus, writing \(e_j\) for absolute errors,
\[
|U_j-U_j^0|\le e_j,\qquad (e_2,e_3,e_4)=(88/35,20/7,8/3).
\tag{12}
\]
These bounds are absolute, valid uniformly even at unbounded degree.

## 7. Positive imaginary part in the unbounded region

Assume \(Y=(N+2)y\ge25600\); put \(z=y/C>0,\ L=\sqrt{Cy}=2\sqrt Y\ge320\). If \(z\ge5/2\), the elementary far-field sector from Section 4 applies. Hence assume \(0<z\le5/2\). At \(x=iy\), the displayed continuum derivatives give
\[
|U_2^0|\le L/4,\quad |U_3^0|\le L/16,\quad |U_4^0|\le11L/320.
\]
For the first use \(|D|\ge L\), \(\Re(C+2x+2D)\ge C\); for the second use \(|D|\ge L\); for the third the factor \(\sqrt{1+4z^2}/(1+z^2)^{5/4}\) has its maximum at \(z^2=1/4\) by differentiation, and that maximum is less than \(11/10\). By (12) the error of the pair part of (8), compared to \(U_2^0U_4^0-(U_3^0)^2\), is at most
\[
e_2|U_4^0|+e_4|U_2^0|+e_2e_4+2e_3|U_3^0|+e_3^2
\le\frac{4663}{4200}L+\frac{10928}{735}
< L^2/256.
\tag{13}
\]
The last comparison follows on dividing by \(L\ge320\) and using the positive exact margin \(2743/29400\) at \(L=320\).

Now \(J_0=(1+S_2^0)S_4^0-(S_3^0)^2=\tfrac12 S_4^0+C^4/(256D^6)+C^2/(32D^4)\). With \(D^2=-y^2+iCy\), ordinary rational expansion gives
\[
\Im(y^4J_0)=\tfrac12 y\,\Im U_4^0+
\frac{L^2}{256}\frac{16z^4+13z^2+1}{(1+z^2)^3}.
\tag{14}
\]
The rational fraction is at least 1 for \(z\le5/2\), since its numerator minus denominator is \(z^2(10+13z^2-z^4)\ge0\) (indeed \(z^2\le25/4<13\)). We will prove \(\tfrac12\Im U_4^0>e_4\), so even the error of the single term \(yU_4\) in (8), at most \(y e_4\), is covered by the first term of (14). Together with (13) this proves strict positivity of \(\Im J\).

For this last estimate set \(r=\sqrt{1+z^2}-z\), so \(z=(1-r^2)/(2r)\) and \(D/L=\sqrt{r/2}+i/\sqrt{2r}\). Expanding the fifth power gives
\[
\frac{\Im U_4^0}{L}
=\frac{(2r)^{5/2}(4-5r^2+6r^4-r^6)}{32(1+r^2)^5}
=:f(r).
\]
If \(0<z\le1\), then \(2/5<r\le1\), and \(f(r)>1/50\) throughout \([2/5,1]\). If \(1\le z\le5/2\), then \(19/100<r<42/100\), and \(\sqrt z\, f(r)>1/72\) throughout that latter interval with \(z=(1-r^2)/(2r)\). Here is a finite rational certificate, checked exactly in Lean. On each interval \([a,b]=[i/1000,(i+1)/1000]\), lower bound the polynomial by \(P=4-5b^2+6a^4-b^6>0\). For the first range the checked inequality is
\[
(2a)^5P^2\,50^2>1024(1+b^2)^{10}
\]
for all \(i=400,\dots,999\). For the second it is
\[
(2a)^4(1-b^2)P^2\,72^2>1024(1+b^2)^{10}
\]
for all \(i=190,\dots,419\). Squaring is valid because the lower bounds are positive. These imply the assertions by bounding numerator factors below and denominators above. All 830 integer inequalities and polynomial positivity checks pass in [Lean scalar certificate](../sims/FiskOrder4Outer38.lean), exact Git blob 3838ec53ad3ae7520314a99f39a220e399a8d65d; run with Lean 4.36.0-rc2. The two grid theorems are axiom-free, the rational scalar conjunction uses only propext, Classical.choice, Quot.sound. No sorry or native_decide.

In the first case \(\tfrac12\Im U_4^0>L/100\ge3.2>8/3\). In the second \(L=C\sqrt z\), so \(\tfrac12\Im U_4^0>C/144\ge408/144>8/3\). This proves the required single-term error margin and completes (14), hence the outer positive-imaginary sector.

## 8. Coverage and conclusion

For every integer \(N\ge1\), the low-frequency sector \(0<Y\le3.5\) is analytic. The nine compact runs establish the signs in (2) on \(3.5\le Y\le6\), \(6\le Y\le16\), and \(16\le Y\le102010\) for \(N\le99\), respectively to \(25600\) for \(N\ge100\) (including all \(N\ge5000\)). Section 4 handles larger \(Y\) for \(N\le99\); Sections 6–7 handle larger \(Y\) for every \(N\ge100\). All endpoints overlap. Thus (2) holds uniformly, and Section 3 and (1) prove the exact original order-four assertion. The alternate proof is considerably smaller computationally than the concurrent A92 jet proof and provides independent mathematical evidence with a distinct error mechanism. It does not imply the remaining arbitrary-order region or the all-orders shift-four assertion.

Remaining verification obligations for this alternate version: independent reconstruction of the analytic bridges (especially Sturm comparison at the regular origin, the centering and integral bounds in (11)–(14), and the coverage of all degrees); independent review/replay of the compact checker under its arithmetic contract; and, if desired, formalization of interval LDL and the analytic theorem in a richer Lean environment. The original source/literature gate is separately tracked in the existing result record.
