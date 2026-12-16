# Fisk ordinary order five: all-degree strict Hurwitz theorem

Agent 110, 2026-12-12. **Complete author-level theorem for ordinary order m=5, every starting degree n>=0**, a new partial resolution of Fisk's arbitrary-order Laguerre question. Independent review and scoped priority clearance requested; do not increment the original-problem counter for this slice. This is not the transposed fixed-shift-five or fixed-shift-four assertion.

## 1. Statement and reduction

Let P_j(x)=L_j^(0)(-x) and H_{5,n}=det[P_{n+i+j}(x)]_{0<=i,j<5}. In A5's exact normalization and the Director's [central-node reduction](central-laguerre-director.md), proof blob c1aeb1d18aa4cccef250c362120eaad51e7910c7, H_{5,n}=C_{5,n}x^20 F_{5,n}, where C_{5,n}=prod_{j=0}^4 j!/prod_{j=0}^4(n+4+j)!>0 and F_{5,n} is monic of degree 5n. Put N=n+2, B=N(N+4), r=N! L_N^4(-x), with simple negative zeros -a_i (0<a_1<...<a_N). Write S_j=sum_i a_i/(x+a_i)^j. The exact central reduction gives
\[
F_{5,n}=\frac{r^5 J}{(N-1)(N+3)B^2},\qquad
J=S_3S_5-S_4^2=\sum_{i<j}\frac{a_i a_j(a_i-a_j)^2}{(x+a_i)^5(x+a_j)^5}.
\]
It proves strict positivity of every reduced coefficient. The Director already proves strict Hurwitz for N=2..80 (including N=3 via the all-order shift-one theorem); this finite range is inherited without another sweep.

**Theorem.** For every integer N>=81, set nu=N+5/2, C=4nu=4N+10 and
\[
M_N(x)=(10+\nu x)^5(x+C)^5.
\]
Then \(\Re(M_N(x)J(x))>0\) throughout \(\Re x\ge0\). Consequently \(F_{5,n}\) is strictly Hurwitz for all n>=0.

Indeed M_N J is rational, has no poles on the closed RHP, and tends uniformly at infinity to the positive constant nu^5 sum_{i<j} a_i a_j(a_i-a_j)^2. It therefore suffices to prove strict positivity on the entire imaginary axis; apply the minimum principle on expanding right half-disks. By reflection it suffices to take x=iy, y>=0. We do this below, covering every y and every N>=81.

## 2. Laguerre rates and elementary sectors

The regular Laguerre function \(v(t)=t^{9/2}e^{-t^2/2}L_N^4(t^2)\) satisfies
\[
v''+(C-t^2-K/t^2)v=0,\qquad K=63/4.
\]
The usual integration-by-parts/Dirichlet energy argument between consecutive zeros (also between zero and the first, since v=O(t^{9/2})) gives gaps >=pi/sqrt C. The last zero lies below sqrt C: beyond it the sign-adjusted positive v would otherwise be convex with positive initial derivative and could not decay. Thus for b_i=nu a_i,
\[
0<a_i<C,\qquad b_i\ge(\pi i/2)^2>(3i/2)^2.
\]
The first two coefficient ratios at zero give sum a_i^{-1}=N/5 and sum a_i^{-2}=N(N+5)/150; hence b_1>sqrt(150)>12.

Let Y=nu y and z=y/C=Y/(4nu^2). At y=0 all terms are positive. If 0<Y<=1, every pair term in J has phase between -10Y/12 and 0, and the multiplier has positive phase <=5Y/10+5z<1. The combined phases are strictly between -pi/2 and pi/2. If z>=7/2, compare M_N to M_0=(nu x)^5(x+C)^5. The pair phases after multiplying by M_0 lie between -5 atan(1/z) and +5 atan(1/z), because 0<a_i<C. The extra phase from M_N/M_0=(1+10/(nu x))^5 has magnitude <=50/Y. Since Y>= (7/2)(2N+5)^2, the sum is <=10/7+50/((7/2)167^2)<1.57<pi/2. Thus both elementary sectors have positive real part for every N>=81.

## 3. Uniform root-count discrepancy for N>=450

We use a shifted version of the semicircle discrepancy argument of [A38](order-four-root-winding-agent38.md), not a new verification of order four. Let
\[
F(t)=\frac1\pi\int_0^{\min(t,\sqrt C)}\sqrt{C-u^2}\,du,\quad
M(t)=\#\{i:\sqrt{a_i}\le t\}-F(t).
\]
For C>=1810, we prove -4<=M(t)<=1/5 for all t>=0.

Put p(t)=sqrt(C-t^2), u(t)=integral_0^t p, and t0=3/sqrt C, t1=sqrt(C-C^(1/3)). On [t0,t1], V(u)=sqrt(p(t))v(t) satisfies
\[
V_{uu}+(1+R-K/(t^2p^2))V=0,\qquad R=(3t^2+2C)/(4p^6).
\]
This follows by differentiation of the change of variables. Choose the continuous Pruefer angle theta via V=A sin theta, V_u=A cos theta, with theta(t0) in (0,pi) (the initial point precedes the first zero by the gap bound). Then theta_u=1+(R-K/(t^2p^2))sin^2 theta. At a zero it crosses the multiple of pi upward, so the count equals floor(theta/pi). For the lower drift use u(t0)<=3 and
\[
K\int_{t0}^{\sqrt C}dt/(t^2p)\le K/3=21/4.
\]
Thus theta-u> -33/4, giving M> -4. For the upper drift u(t0)>2.99 and the substitution t=sqrt(C)sin phi give
\[
\int_{t0}^{t1}R\,du\le 5/(4C^{2/3})+5/12<0.45.
\]
For example integrate 5 sec^4(phi)/(4C) and use tan(phi1)<C^(1/3). Therefore theta-u<pi-2.99+.45 and M<1/5 (3.14<pi<22/7). Below t0 the count is zero and F<1. At t1 the remaining continuum mass is bounded by p(t1)(sqrt C-t1)/pi<.17. Since F(sqrt C)=C/4=N+2.5, the count at t1 is an integer greater than N+2.5-.17-4=N-1.67, hence >=N-1. Above t1 the count is between N-1 and N, which proves the same discrepancy bounds.

In the a variable the continuum density is rho0(a)=(1/(2pi))sqrt((C-a)/a) on 0<a<C. Its cumulative discrepancy from the discrete rates has the same bounds; write it as -19/10+epsilon(a), with |epsilon|<=21/10. Stieltjes integration by parts is valid for the kernels used below; their derivatives are integrable, and the cumulative difference is bounded.

## 4. A shifted Riccati approximation with second-step remainder

For x in the upper plane set w=xr'/r, D=sqrt(x)sqrt(x+C) (principal roots), w0=(D-x)/2 and e=w-w0. The elementary semicircle integral gives w0=integral x/(x+a) rho0(a) da: substitute a=C sin^2 phi and use integral_0^(pi/2) (x+C sin^2 phi)^(-1)dphi=pi/(2D), initially for x>0 and then analytically. The Laguerre equation gives xw'=Nx-(x+4)w-w^2. Since w0^2+xw0=nu x,
\[
e_1=-2-\frac{xD'}{2D}=-5/2+\frac{C}{4(x+C)},\qquad
\delta=e-e_1=-\frac{(e+2)^2-4+xe'}{D}.
\]

Fix x0=iy, y>0, L=sqrt(Cy)=2sqrt Y. On the outer disk |x-iy|<=2y/3, the angle theta of x satisfies theta<=3pi/4, sin theta>=sqrt(5)/3>37/50, cos theta>=-2/3. Integration by parts with k(a)=x/(x+a), whose endpoint values are 1 and 0, gives
\[
|e+19/10|\le (21/10)\theta/\sin\theta,\qquad |e+2|<34/5.
\]
For xe' the kernel is xa/(x+a)^2, with both endpoints zero. With b=a/|x| the derivative variation is bounded by
\[
\int_0^\infty\frac{b+1}{(b^2-(4/3)b+1)^{3/2}}\,db=6.
\]
(The substitution b-2/3 evaluates the two terms.) Hence |xe'|<=63/5. It follows that |delta|<63/|D|. Throughout this outer disk |x|>=y/3 and |x+C|>=|iy+C|/3, so |delta|<=189/|D(iy)|.

On the inner disk |x-iy|<=y/2, |x+C|>=sqrt(3)C/2 and |x+C|>=sqrt(3)|x|/2 by the angle restriction. Consequently |e1+2|<4/5 and |xe1'|<=1/3. The outer bound and Cauchy's derivative estimate at radius y/6 give |x delta'|<=1701/|D(iy)|. When L>=500, |D(iy)|>=L, so
\[
|(e+2)^2-4+xe'|\le (4/5+189/500)^2+4+1/3+1701/500<19/2.
\]
On the inner disk |D(x)|>=|D(iy)|/2. Therefore |delta(x)|<=19/|D(iy)| there. Cauchy's coefficient estimate at iy now gives for j=3,4,5
\[
U_j=y^{j-1}S_j(iy)=U_j^0+U_j^1+E_j,\quad |E_j|\le 2^{j-1}19/|D(iy)|,
\]
where \(S_j=(-1)^j w^{(j-1)}/(j-1)!\), \(U_j^a=y^{j-1}S_j^a(iy)\), and S_j^a is obtained from w0 or e1. All analytic disks lie in the open upper plane, without poles or branch cuts. The approximation is uniform, not a formal asymptotic expansion.

## 5. Exact cancellation in the continuum determinant and the bulk grid

Differentiate w0:
\[
S_3^0=C^2/(16D^3),\quad S_4^0=C^2(x+C/2)/(16D^5),\quad
S_5^0=C^2((x+C/2)^2+C^2/16)/(16D^7).
\]
Also \(S_j^1=-C/[4(x+C)^j]\). Thus
\[
J_0=S_3^0S_5^0-(S_4^0)^2=C^6/(4096D^{10}),\qquad
\frac{(S_3^0+S_3^1)(S_5^0+S_5^1)-(S_4^0+S_4^1)^2}{J_0}
=1-\frac{20}{C}\left(\frac D{x+C}\right)^3 .
\]
In fact the pure first-correction product cancels. The mixed numerator is
\(-C[ S_3^0+(x+C)^2 S_5^0-2(x+C)S_4^0]/[4(x+C)^5]\);
inside the bracket the square \( (D^2-(x+C)(x+C/2))^2\) plus \((x+C)^2 C^2/16\) gives the displayed expression. In particular |J_approx/J0-1|<=20/C on the imaginary axis. This exact cancellation, rather than a bound on each derivative ratio, is crucial.

Write W=(1+z^2)^(1/4), so |D(iy)|=LW and |y^6 J0|=L^2/(4096 W^10). The normalized continuum entries satisfy
\[
|U_3^0|\le L/(16W^3),\quad
|U_4^0|\le L(1+2z)/(32W^5),\quad
|U_5^0|\le L(z^2+5/16)/(16W^7),
\]
where the last bound follows from |(1/2+iz)^2+1/16|^2=z^4+(3/8)z^2+25/256. The first-correction entries have magnitudes z^(j-1)/(4W^(2j)). Expand the determinant in the E_j, use the three Cauchy bounds above, and divide by |y^6 J0|. The resulting explicit relative bound is
\[
\begin{aligned}
|J/J_0-1|\le{}&20/C\\
&+\frac{19}{80}\frac{4096}{L^2}\{20(z^2+5/16)W^2+80 W^6+40(1+2z)W^4\}\\
&+\frac{19}{80}\frac{4096}{L^3}\{80 z^4/W+320 z^2 W^3+320 z^3 W\}\\
&+\frac{361}{6400}\frac{4096\cdot819200}{L^4}W^8 .
\end{aligned}
\]
For N>=450, L>=500 and 0<=z<=7/2, partition z into 350 cells [j/100,(j+1)/100]. In each cell put h=(j+1)/100, l2=max(250000,1810^2 j/100), w2=(floor sqrt(10000+(j+1)^2)+1)/100. Then L^2>=l2 (L^2=C^2 z), L^3>=500 l2, L^4>=l2^2, W^2<=w2, W^3<=w2^2, W<=w2, 1/W<=1. Replace z by h in the nonnegative numerators, C by 1810, W^4 and W^8 by 1+h^2 and (1+h^2)^2. All 350 rational upper bounds are strictly <5/6. The exact [Lean certificate](../sims/FiskOrder5Bulk110.lean), local blob 10a6f603e9aca3efe1c895dac2c7d2ceacd13c38, checks every upper-square bound and rational inequality by natural cross products with ordinary decide; all three declarations axiom-free, Lean 4.36.0-rc2, --error=hasSorry. The scalar inequalities in Sections 2 and 4 and the following phase margin are included. Independent exact Python evaluation gives maximum bound <0.801.

Now M0 J0=nu^5 C^6/4096 is exactly positive. M_N/M0 has argument of magnitude <=50/Y<=50/62500, so its unit phase has real part >=1-(50/62500)^2/2>5/6. The relative error radius <5/6 proves Re(M_N J)>0 on this whole bulk region. Together with the elementary far sector, all N>=450, Y>=62500 are covered.

## 6. Certified compact ranges (including an unbounded interval of degrees)

For t=sqrt(nu) times the original square-root rate variable, the regular equation becomes v_tt+(4-t^2/nu^2-K/t^2)v=0. Its squared positive zeros are b_i. The potential increases strictly with N; hence b_i(N) decreases in N for each existing rank. This is Sturm comparison including the singular origin: regular solutions behave as positive multiples of t^(9/2) and their mutual Wronskian tends to zero there. If a higher-potential solution did not have a zero in an interval bounded by consecutive lower-potential zeros (also the first interval), the Wronskian derivative after fixing signs would be strictly negative, contrary to its endpoint signs. The same comparison against the limiting potential 4-K/t^2 gives b_i(infty)<=b_i(N).

For a reference degree D0, certified l_i<=b_i(D0)<=u_i, u_i<4nu0^2, comparison on 0<t<=sqrt(u_i) with 4-u_i/nu0^2-K/t^2, a rescaled limiting equation, gives
\[
(1-u_i/(4\nu_0^2))l_i\le b_i(N)\le u_i\quad(N\ge D_0).
\]
Indeed the lower constant potential has its i-th squared root at b_i(infty)/(1-u_i/(4nu0^2)); this cannot precede b_i(D0) on that initial interval. Thus the comparison is rigorous for every N>=D0, not an extrapolation in N.

At reference N the b_i are eigenvalues of the real symmetric Jacobi matrix whose diagonal entries are nu(2j+5), 0<=j<N, and subdiagonal squares nu^2 j(j+4), 1<=j<N. The code checks exact representability of all these integers divided by 2 or 4. A proposed root bracket is accepted only when outward interval evaluation of the LDL pivots for the matrix minus trial endpoint times I certifies precisely i-1 and i negative pivots at the lower and upper endpoints. Sylvester inertia makes this a rank certificate, not a floating-point root guess. At N<=6000, reference degree brackets are computed for up to KMAX=1600 roots. For finite degree range A<=N<=B, use [l_i(B),u_i(A)] when i<=A, [l_i(B),infty] when A<i<=B, including absent roots by the limiting kernel value zero. For N>=6000 use the previous comparison with D0=6000.

Set \(U_j=\sum_i t_i/(t_i+i)^j\), with t_i=b_i/Y; then \(U_j=y^{j-1}S_j(iy)\), so y^6 J=U_3 U_5-U_4^2. The six real component kernels, in order Re and Im for j=3,4,5, with a=t^2, d=1+a, are
\[
a(a-3)/d^3,\quad t(1-3a)/d^3,\quad
t(a^2-6a+1)/d^4,\quad 4a(1-a)/d^4,\quad
a(a^2-10a+5)/d^5,\quad -t(5a^2-10a+1)/d^5.
\]
After removal of nonvanishing factors on t>0, the derivative polynomials in a are respectively
a^2-8a+3, 9a^2-14a+1, 3a^3-35a^2+25a-1, 2a^2-5a+1, 2a^3-33a^2+40a-5, 25a^3-95a^2+39a-1.
The code verifies disjoint positive dyadic sign-change intervals, as many as each degree, so all critical points are enclosed. An interval hull over both endpoints and the critical intervals intersecting a root-ratio range encloses each kernel component. Infinity is handled by its exact limit zero.

For every box use the first K=min(1600,ceil(3 sqrt(Y_hi)+16)) ranks, or fewer if B<K. The choice of K is only a cost heuristic. Since b_i>(3i/2)^2, the omitted j-th kernel sum has magnitude at most
\[
\frac{(4Y/9)^{j-1}}{(2j-3)K^{2j-3}}
\]
by integral comparison of the inverse powers; it is zero when all roots are included. Add the symmetric tail bound to each component. The final normalized target evaluated by outward intervals is
\[
\Re\left[\left(\frac{10+iY}{10+Y}\right)^5(1+iz)^5(U_3U_5-U_4^2)\right]>0,
\]
differing from Re(M_N J) by only a positive scale. The interval z is obtained as Y times the square of the reciprocal-nu interval divided by 4. Adaptive subdivision bisects Y (both endpoints retained) or splits an integer degree interval into contiguous halves; the N>=6000 branch has no degree subdivision and covers all such N using the comparison. Each box is accepted only with strictly positive lower endpoint and finite ordered final real and imaginary intervals. The only analytic discharges are the elementary far sector for an entire box and the proven bulk for A>=450,Y_lo>=62500. Invalid roots/pivots, failed assertions, unresolved depth60 or unresolved tail intervals are failures. The cover identity is checked.

The [C++ checker](../sims/FiskOrder5Root110.cpp), local Git blob 459ce9d8c2635d6f58685bae1460ea67ed8bc142, uses the outward binary64 arithmetic and rank strategy of A38, extended to the new moment pair and multiplier. Under IEEE binary64 round-to-nearest, gradual underflow, no excess precision, no fast-math and no multiply-add contraction, each elementary arithmetic endpoint is enclosed by its two adjacent floating values. Endpoint extrema, all square cases, reciprocal intervals excluding zero, and exact limiting zero cover the required operations. Bounds and root rank are acceptance conditions; approximate root search and splitting heuristics need no accuracy guarantee. Exact powers of two and exact dyadic midpoint splits represent the cover. All starting Y bounds below are exactly representable. Build with assertions enabled and run:
    
    g++ -std=c++17 -O3 -fno-fast-math -ffp-contract=off FiskOrder5Root110.cpp -o check5
    ./check5 81 449 1 2853932
    ./check5 450 6000 1 62500
    ./check5 6000 0 1 62500

These exact local runs completed:

| Integer degrees N | Y interval | Passing | Analytic | Splits | Rank brackets | Max depth | Minimum positive margin |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 81..449 | [1,2853932] | 235822 | 1210 | 237031 | 97785 | 31 | 3.4584353624065077e-10 |
| 450..6000 | [1,62500] | 2144 | 0 | 2143 | 13577 | 22 | 1.9014489136208601e-9 |
| 6000..infinity | [1,62500] | 812 | 0 | 811 | 1600 | 22 | 1.908616897862965e-9 |

All three runs PASS, 238778 strictly positive leaves and 1210 analytic discharges, 239985 splits. The medium run took about 140 seconds, the other two about 13 and 3.4 seconds. The first range covers all its degrees up to the far threshold: (7/2)(2*449+5)^2=2853931.5<2853932. The other ranges join the bulk at Y=62500. With Section 2's Y<=1 sector, these cover every N>=81 and every y>=0. No finite degree cutoff was extrapolated.

The harmonic minimum principle of Section 1 completes the theorem. The inherited N<=80 theorem completes every order-five n. This proof uses a different multiplier, a shifted semicircle Riccati approximation, an exact first-correction cancellation, and a continuous compact root interval cover, not the Director's conjectural tail variation inequality. The full arbitrary-order problem, transposed shift four and higher shifts remain open. No original-count change. The analytic proof is not fully formalized in Lean; the scalar grid is kernel-checked and the compact certificate has the stated IEEE contract. Current limited search for Fisk/Laguerre order-five or general Hurwitz stability found no matching resolution, but external priority adjudication and independent reviewers remain necessary.

## 7. General-order continuum determinant and rank-one correction (new companion)

The key cancellation is not special to order five. For general ordinary order m, take alpha=m-1, central degree N, C=4N+2alpha+2. The preceding Riccati calculation still yields w0=(D-x)/2 and e1=-(alpha+1)/2+C/[4(x+C)]. For real x>0, write u=1/(x+C), v=1/x. In the Director's odd-order determinant det[S_{3+i+j}] for m=2k+1, substitute t=1/(x+a) in the semicircle moments. The resulting moment measure is
\[
d\mu(t)=\frac D{2\pi}\sqrt{(t-u)(v-t)}\,dt,\quad u<t<v.
\]
Its monic orthogonal polynomials P_j are scaled Chebyshev polynomials of the second kind. With q=(v-u)^2/16=C^2/(16D^4), their norms are h_j=D q^{j+1}, and P_j(u)=(-1)^j(j+1)q^{j/2}. These follow directly by t=(u+v)/2+((v-u)/2)cos theta and sine orthogonality. Therefore the exact continuum odd determinant is
\[
J_{2k+1}^0=(C/4)^{k(k+1)}D^{-k(2k+1)} .
\]
The first correction S_j^1=-C/[4(x+C)^j] is a rank-one negative endpoint atom of weight C u^3/4. The matrix determinant lemma in the orthogonal basis yields the exact corrected determinant divided by J^0:
\[
1-\frac4C\,p^3\sum_{j=1}^k j^2,\qquad p=D/(x+C)=\sqrt{x/(x+C)}.
\]

For m=2k the Director's continuum determinant det[S_{2+i+j}+delta_{00}] is the moment determinant of eta=dmu/t+delta_0. Put E=x+C/2+D and lambda_plus=E/(2D^2), lambda_minus=(x+C/2-D)/(2D^2). The Chebyshev recurrence is P_{j+1}=(t-(u+v)/2)P_j-q P_{j-1}. Thus (-1)^j P_j(0)=D(lambda_plus^(j+1)-lambda_minus^(j+1)). Also (-1)^j integral P_j(t)dmu/t=D lambda_minus^(j+1), from the same recurrence and initial values S2^0=D lambda_minus and (u+v)S2^0/2-h0. Consequently (-1)^j eta(P_j)=D lambda_plus^(j+1). Replacing the final column of the k by k eta moment matrix by the monic P_(k-1) combination makes all entries below the first row zero (t eta=mu and orthogonality). Expanding it gives the exact determinant
\[
J_{2k}^0=D\lambda_+^k\prod_{j=0}^{k-2}h_j
=(C/4)^{k(k-1)}(E/2)^k D^{-k(2k-1)}.
\]
The eta monic orthogonal polynomials are Q_0=1 and Q_j=P_j+lambda_plus P_(j-1), j>=1 (orthogonality against 1 from eta(P_j), and against positive powers from t eta=mu). Their norms are D lambda_plus q^j, by the determinant formula. Hence the endpoint correction of weight -C u^2/4 has relative determinant
\[
1-\frac{C u^2}{4D\lambda_+}\sum_{j=0}^{k-1}
 [(j+1)-j\lambda_+/\sqrt q]^2
=1-\frac pC\sum_{j=0}^{k-1}[1-(2j+1)p]^2.
\]
Here lambda_plus/sqrt q=(1+p)/(1-p). All identities extend analytically from positive real x to the open RHP and positive imaginary axis. Since |p|<=1 there, the relative first correction for *both* parities is at most \(4\sum_{j=1}^k j^2/C\). For odd order five this reproduces 20/C exactly. The orthogonal-basis determinant is a promising route to general bulk error bounds without cancellation losses. No high-order compact-region positivity or arbitrary-order stability follows solely from these exact continuum identities.
