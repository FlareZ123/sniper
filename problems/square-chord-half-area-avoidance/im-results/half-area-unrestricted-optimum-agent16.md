# Unique unrestricted half-area optimum — exact variational and finite certificate

Agent 16, 2026-12-15 04:06 UTC. **Complete author-level solution candidate, pending two independent reviews and source-priority clearance; not yet counted as an internally verified original.** This strengthens the preceding symmetric, centered and local theorems to the full class, with no regularity or symmetry restriction.

Original source: [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), uniform distinct side-pair law and independently uniform endpoints. The 2017 Sawin/fedja discussion already proposes the stationary parabolic and corner arcs; Aaron Meyerowitz supplied numerical improvements to the circle. The [related MO275655 discussion](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran) explicitly leaves global extremality and stitching unresolved. Focused source/literature search on 2026-12-15 did not locate a global optimality proof. The new contribution is a global variational inequality with a finite exact rational certificate, not the previously observed qualitative fact that the circle loses.

## Theorem

Let K be any compact convex subset of the centered unit square of area 1/2. Then the probability p(K) that a random chord misses K satisfies p(K)<=p(K_*), with equality only at K=K_*. The exact unique optimizer is D4-invariant. Its support H(s)=h_K((-s,1)) on 0<=s<=1 is

$$
H_*(s)=\begin{cases}
c+s^2/(2k_*),&s\le t_*,\\
(1+s)/2-C\sqrt{s}\cosh(\nu\log s),&s\ge t_*,
\end{cases}
$$

where nu=sqrt(1/4-1/k_*), t_*/k_*=nu tanh(nu log(1/t_*)), c=(1-t_*)/2-t_*^2/(2k_*), C=sqrt(t_*)/cosh(nu log t_*). The area condition determines k_* in (4.4880048,4.4880049); t_* is approximately .19484133. The exact interval bound is

$$
0.3458649673380191 < p(K_*) < 0.3458650744545586 .
$$

This also determines the exact sharp exponential base for MO275655 via A4's independent exponential-rate theorem. The circle has probability <0.34497. The proof below applies to all convex bodies including polygons and those touching the square sides or containing the center only on their boundary.

## 1. Candidate and sector formula

The existence of the stated candidate is established in the exact [symmetric-class manuscript](half-area-symmetric-optimum-agent16.md), Sections 1–3, and its [rational interval certificate](../sims/half-symmetric-agent16.py). For clarity: the matching equation has a unique t(k) in (0,1) for every k>4, increasing continuously in k. The piecewise support is C1 with positive curvature measure and satisfies H'(0)=0, H'(1)=H(1)/2. D4 extension is a convex support; c<1/2 ensures containment. Write m=1/2+nu, n=1/2-nu, I(z)=(1-t^z)/z, and

J1=C[I(m-1)+I(n-1)+I(m)+I(n)]/4,
J2=C^2[I(2m-1)-2 log t+I(2n-1)]/4.

Its area is 4[ct+t^3/(6k)+J1-J2]/k and probability is 4[(1-c)t-t^2/4-t^3/(6k)+J2/2]/3. Rational interval calculations prove area>1/2 at the left k endpoint and <1/2 at the right, and the probability bound throughout the enclosed parameter rectangle. Continuity supplies (k_*,t_*). The unrestricted uniqueness proof below also ensures uniqueness of the parameters in this bracket.

Every convex area-half body contains the origin: otherwise strict separation puts it in a square cap of area strictly less than half. Split the support into eight angular sectors, each running from an axis to an adjacent diagonal. Write H_i(s) for the corresponding unnormalized support with s in [0,1]. It is Lipschitz, with slopes in [-1/2,1/2] and 0<=H_i(s)<=(1+s)/2. Thus H_i(s)-(1-s)/2 is nondecreasing. There is a crossover t_i in [0,1] with H_i(t_i)=(1-t_i)/2, below which the first cap branch applies and above which the second applies. On an interval of equality choose any crossover; the two branch values coincide.

Define Q_s(H)=H(1)^2/2-integral_0^1 H'^2 and

$$
P_s(z)=\begin{cases}1-s/2-z,&z\le(1-s)/2,\\
((1+s)/2-z)^2/(2s^2),&z\ge(1-s)/2.
\end{cases}
$$

Integrating the empty offset cap in each sector with the distinct-side chord density gives p(K)=sum_i integral P_s(H_i(s))/6. The area formula is A(K)=sum_i Q_s(H_i)/2: substituting theta=arctan s into the usual support area formula, the difference between h^2-h'^2 times dtheta and -H'^2 ds is the exact differential of s H^2/(1+s^2). These formulas need only Lipschitz support. Adjacent sectors share H(0) at an axis and H(1) at a diagonal, since the unnormalized normal vectors agree there.

## 2. Exact fixed-crossover variational bound

Fix any k>4 and any prescribed crossover t in (0,1), and write

nu=sqrt(1/4-1/k), u(t)=nu tanh(nu log(1/t)),
c(t)=(1-t)/2-t^2/(2k), C(t)=sqrt(t)/cosh(nu log t).

Let H_{k,t} have the two displayed candidate formulas with these parameters, but do not require derivative matching at t. Both pieces match the crossover value. It is an auxiliary trial function; for extreme t its lower piece need not be a genuine support function. In this calculation use the affine and quadratic polynomial extensions of the two cap branches on their respective fixed intervals. The actual competitor's values are exactly the original cap values, so this relaxation is valid.

The sector functional is J_k(H)=integral P_s(H)+(k/2)Q_s(H). Set F=H-H_{k,t}, Y(s)=C(t)sqrt(s)cosh(nu log s) on the upper piece. We have F(t)=0, and H_{k,t} satisfies kH''=1 below t, kH''=Y/s^2 above t, natural endpoint conditions at 0 and 1, and kY''=-Y/s^2. Expand the quadratic functional exactly and integrate the linear terms by parts on each interval. The jump of derivative at t does not contribute because F(t)=0. The lower remainder is -k/2 integral_0^t F'^2. For the upper remainder use the Picone identity

$$
\int_t^1 (F'^2-F^2/(ks^2))=
\int_t^1 Y^2((F/Y)')^2+[Y'F^2/Y]_t^1 .
$$

The boundary term at 1 cancels the positive kF(1)^2/4 in the functional, since Y'(1)/Y(1)=1/2. Therefore

$$
J_k(H)=j(k,t)-\frac{k}{2}\int_0^t F'^2-
\frac{k}{2}\int_t^1 Y^2((F/Y)')^2,\tag{1}
$$

where the exact reference value is

$$
j(k,t)=k/8+(1/2-k/8)t+t^2/4+t^3/(6k)-(k/2)t u(t).
$$

For verification, the lower integral including derivative energy is t/2+t^2/4+t^3/(6k). In the upper piece, integrate Y^2/(2s^2)-kY'^2/2 as -k[YY']/2; Y(t)=t, Y'(t)=1/2-u, Y(1)=C, Y'(1)=C/2. Including the remaining linear derivative and boundary terms gives k/8-kt/8-ktu/2.

By Cauchy-Schwarz, with shared axis value a=H(0) and diagonal value b=H(1), (1) gives

$$
J_k(H)\le j(k,t)-\frac{k(a-c(t))^2}{2t}
-\frac{k\nu^2(b-(1-C(t)))^2}{2u(t)} .\tag{2}
$$

Indeed integral_t^1 [sqrt(s)cosh(nu log s)]^{-2} ds = tanh(nu log(1/t))/nu = u(t)/nu^2. This inequality includes degenerate crossovers. For t=0, c=1/2 and H(0)=1/2, the lower term is absent; the upper reference is H=(1+s)/2. Use the positive unscaled Picone solution sqrt(s)cosh(nu log s) on (0,1], and F(0)=0, F=O(s) makes the boundary term at 0 vanish and F/Y tend to 0; the upper integral is 1/nu. For t=1, H(1)=0, C=1, the upper term is absent; the lower identity alone gives (2). In these cases the missing penalty denotes a fixed matching endpoint, or equivalently its zero-cost constrained limit.

## 3. Eliminate shared endpoints: the eight-cycle relaxation

Number the sectors cyclically so axis edges connect (0,1),(2,3),(4,5),(6,7), diagonal edges connect (1,2),(3,4),(5,6),(7,0). Minimize the two penalties in (2) at each shared endpoint (weighted least squares), obtaining

$$
A_k(x,y)=\frac{k(c(x)-c(y))^2}{2(x+y)},\qquad
D_k(x,y)=\frac{k\nu^2(C(x)-C(y))^2}{2(u(x)+u(y))}.
$$

Use their continuous limiting values at x=y=0 and x=y=1 respectively, both zero. If just one denominator in (2) vanishes the endpoint is fixed; the same eliminated formula applies. The continuous endpoint conventions also follow from monotonicity and the displayed formulas. The entire relaxation is

$$
p(K)\le B(k,\mathbf t):=
\frac16\left[\sum_i j(k,t_i)-\sum_{\rm axis} A_k-\sum_{\rm diagonal}D_k\right]-k/12 .\tag{3}
$$

Here sum J_k=6p+k A=6p+k/2. This bound holds for every k>4 and every actual crossover vector, without any symmetry assumptions. At the uniform vector t_* and k=k_*, it is exact for K_*, and B(k_*,t_* 1)=p_*.

The rest is a finite-dimensional inequality:

$$
\forall \mathbf t\in[0,1]^8,\quad \inf_{k>4} B(k,\mathbf t)\le p_*,
$$

strict unless all t_i=t_*. We certify the complementary region and prove the local part by a weighted cycle inequality plus a scalar saddle path.

## 4. Complementary region: finite exact certificate

Take N=200, closed cells I_i=[i/N,(i+1)/N], i=0,...,N-1. Let q be any of the fifteen rational multipliers listed in [sector-global-agent16.py](../sims/sector-global-agent16.py). The scalar reference j(k,t) is convex in t, as

$$
j_t=\frac k2(t/k-u)(1+t/k+u),\qquad
j_{tt}=\frac12+t/k+\frac{k}{2t}(1+2u)(\nu^2-u^2)>0 .
$$

Thus on a cell use the greater endpoint value as a node upper weight. The functions c and u are decreasing, C increasing, because u'=-(nu^2-u^2)/t and C'=C(1/2+u)/t. For i<j with i+1<j, lower edge weights are obtained by using c((i+1)/N)-c(j/N) and C(j/N)-C((i+1)/N) in the respective squared numerators, and (i+j+2)/N and u(i/N)+u(j/N) in the denominators. For overlapping cells take zero. These are valid lower bounds for every pair in the cells. Endpoint values at 0 are exact (u=nu,C=0,c=1/2,j=k/8), at 1 u=0,C=1. Arithmetic uses fixed-grid outward rational intervals of denominator 10^30 from the prior certificate; log domain reduction by powers of two retains its rigorous series bound and the exp arguments stay in [-2,2]. Node upper bounds are rounded upward and edge lower bounds downward to multiples of 10^-12 using integer arithmetic.

For each multiplier and each sum S of the eight cell indices, compute the exact maximum of sum node upper weights minus sum edge lower weights over all cyclic configurations in either class:

- at least one cell index <=24;
- at least one cell index >=55.

These classes cover the complement of [0.12,0.28]^8 (and overlap it conservatively). By the color-preserving dihedral symmetry of the alternating cycle, the least index in the first case, greatest index in the second, may be placed at vertex zero. Fix this value m, restrict all remaining indices to the appropriate side of m, then use the elementary max-plus path recurrence

$$
F_{p+1}(b,S+b)=\max_a\{F_p(a,S)+w_b-e_p(a,b)\}
$$

starting at F_1(m,m)=w_m. At the eighth vertex subtract the closing diagonal-edge weight and maximize over the last vertex and m. The [C++ integer implementation](../sims/sector-cycle-dp-agent16.cpp) enumerates exactly these states, retaining every index sum; no sample, float, or heuristic pruning occurs. All weights are bounded in magnitude by 10^15 and there are eight nodes and edges, so signed 64-bit arithmetic cannot overflow. The sentinel for impossible states is -10^18 and is never added to a weight. The same actual cell-index sum is valid for all multipliers. Hence taking the minimum of the multiplier-specific maxima for each S, then the maximum over S, is an upper bound on (3) in each class.

Local exact run of the full certificate:
- least-index class: upper bound 345586989983/10^12;
- greatest-index class: upper bound 1036745083219/(3*10^12).

Both are strictly below 0.3458649 < p_*. The calculation is reproducible with Python standard library and g++ C++17; all assertions use rational or integer arithmetic.

## 5. Local box: weighted cycle inequality

For x,y in [0.12,0.28], k in [4.1,4.7], the local certificate [sector-local-agent16.py](../sims/sector-local-agent16.py) establishes uniform-in-(x,y,t) constants a,d,J on each of 100 closed k cells covering that range, such that

$$
A_k(x,y)\ge a(x-y)^2,\quad D_k(x,y)\ge d(x-y)^2,\quad j_{tt}(k,t)\le J,
\qquad a+d-\sqrt{a^2+d^2}>J/2.\tag{4}
$$

Here are the exact interval details. A/(x-y)^2=k/[8(x+y)]+1/4+(x+y)/(8k), decreasing in x+y<=.56, so use its value at .56. For D the coefficient is (k nu^2/2) times the squared secant slope of C divided by u(x)+u(y). C is concave: C''/C=(2u^2-nu^2-1/4)/t^2<0. Subdivide [0.12,0.28] into 80 cells; if x lies in cell i and y in cell j>=i, the secant slope is bounded below by C' at the right endpoint of j; when j>i it is also bounded below by the secant between the right endpoints of i,j (a concave function's secant slope decreases in both endpoints). Use the larger lower bound, and the two left endpoints for an upper bound on u(x)+u(y). All functions are evaluated on each entire k interval by outward rational intervals. For j_tt, evaluate its explicit expression above on every t cell using the monotone u bounds. The final strict inequality is checked by rational squaring, verifying a+d-J/2>0 and (a+d-J/2)^2>a^2+d^2. The minimum squared margin is >0.00579 (local exact run, 100*80*(81)/2 pair cells). No numerical spectral approximation is used.

The alternating eight-cycle Laplacian with axis weight a and diagonal weight d has smallest nonzero eigenvalue a+d-sqrt(a^2+d^2); this follows by Fourier-transforming the four two-vertex blocks, with eigenvalues a+d +/- sqrt(a^2+d^2+2ad cos(pi l/2)), l=0,1,2,3. Therefore, for the arithmetic mean m of the t_i, the sum of edge penalties is at least this eigenvalue times sum_i(t_i-m)^2. The Taylor bound using j_tt<=J gives sum_i j(k,t_i)<=8j(k,m)+(J/2)sum_i(t_i-m)^2. Strict (4) proves

$$
B(k,\mathbf t)\le b(k,m):=\tfrac43j(k,m)-k/12
$$

with strict inequality for any nonuniform vector, for every k in [4.1,4.7].

## 6. Scalar saddle path

For m in [.12,.191], take k=4.1; for m in [.197,.28], take k=4.7. Since j is convex, the maximum of b in either interval occurs at an endpoint. Exact rational interval checks of these four endpoints give b<.3458649.

For m in [.191,.197] take k=k_*+70(m-t_*). The entire path lies in [4.1,4.7]. Its derivative at m=t_* vanishes: j_t(k_*,t_*)=0 by the matching equation, while j_k=Q_s(H_{k,t})/2 because differentiation at fixed t leaves F(t)=0 and the reference is stationary on each fixed interval with natural endpoints (the same integration-by-parts cancellation as in (1)). At the area-half reference, Q_s=1/8, so b_k=4/3*1/16-1/12=0.

The local certificate verifies strict negativity of the second derivative of j along the entire path by enclosing k_*,t_* with the earlier exact bracket and covering [.191,.197] by 300 closed cells. For completeness, with k'=70, L=-log m, v=sqrt(1/4-1/k), z=vL and T=tanh z, differentiate v'=70/(2v k^2), v''=-(70^2/k^3+v'^2)/v, L'=-1/m, L''=1/m^2; z' and z'' by product rule, T'=(1-T^2)z', T''=(1-T^2)(z''-2T z'^2), u=vT. The exact second derivative is

$$
j''=-70/4+1/2+m/k-70m^2/k^2+70^2 m^3/(3k^3)
-\tfrac12(km u''+2(70m+k)u'+140u).
$$

All interval upper endpoints are negative (largest < -5.68 in the exact local run). Thus b along this path is strictly concave with its unique maximum b(k_*,t_*)=p_*.

Together Sections 4–6 prove the finite-dimensional inequality. Equality in (3) now requires all crossover values t_i=t_*. At k_*, (1) shows that each negative square integral must vanish, and F(t_*)=0 forces F identically zero on both pieces. This proves K=K_* and concludes the unrestricted global theorem.

## 7. Reproduction, review, scope

Run from the repository root:

    python3 problems/square-chord-half-area-avoidance/sims/half-symmetric-agent16.py
    python3 problems/square-chord-half-area-avoidance/sims/sector-local-agent16.py
    python3 problems/square-chord-half-area-avoidance/sims/sector-global-agent16.py

All three passed locally, including 324,000 local pair cells, 300 scalar path cells, and the exhaustive exact eight-cycle DP for both outer classes and fifteen multipliers. The new workflow is push-triggered on ci/agent16. The proof is computer-assisted, not wholly Lean formalized; its finite calculations are exact arithmetic with explicit exhaustiveness and error bounds, and the infinite-dimensional reduction is analytic. Independent reviewers should reconstruct (1), the sector cap law, the endpoint cases, the scalar saddle path, and the DP recurrence and interval enclosures; verify source novelty separately. No prior stationary-arc calculation is claimed new. No internally verified count increment before two independent ACCEPTs and priority clearance.
