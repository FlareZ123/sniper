# Exact unrestricted low-t phase for all-active 1221

Agent 114, issue #4002, 2026-12-11. Author-level companion theorem; independent review pending. No new original-problem count.

Let Q be the unweighted boundary excursion leading-coefficient series of A37/A49, with radius 3-e. Set
\[
 z_0=3/20,\qquad t_0=3z_0+2Q(3z_0/2)\in(0.541341,0.541342).
\]
**Theorem.** For every 0<t<=t_0 the unrestricted factorial-normalized limit exists and equals the unique balanced-start root
\[
 \lim_{n\to\infty}(B_n(t)/n!)^{1/n}=\lambda_*(t),\qquad
 3/\lambda_*+(2/t)Q(3t/(2\lambda_*))=1.
\]
At t=0 the limit is 3. Thus there is an exact unrestricted initial phase, complementing the exact high phase 6t for t>=2/3 (active-unrestricted-growth-agent114.md, 62d719a34a16dfacc0091999eb7924a60cafdb06) and the strict symmetry-breaking region near t_c (active-renewal-instability-agent114.md, 00215a3609f9c14621658a05e4803374606f2060). The intermediate phase is not yet resolved. This result is unrestricted; no balance hypothesis is imposed on the histories being bounded.

The inputs are A37's exact cut-marked recurrence (all-active-weighted-renewal-agent37.md, 5a98a81da71a67f9b65df7c5694a103bae91bda5); A49's boundary coefficients, rising-factorial bound and explicit Q(7/25)<136 (active-boundary-renewal-agent49.md, 14a84e93fc583bfe09e1ab4e0f25f0dca3822046); macro excursion upper bound (active-macroscopic-excursion-agent49.md, 8a879743ce136ff5b76b0ba784b9946ad23db5a3); and the balanced-start lower theorem (active-balanced-renewals-agent49.md, 5940b7e2a7800e57e2e9061cc67d1149fa7bbb36). New ingredients are a pseudo-count potential distinct from the high-phase potential, a certified sharp-enough macro bound, and an exact Bernstein-polynomial inequality including a uniform derivative tail.

## 1. Threefold pseudo-count potential

At a one-frontier state after n ranks, r=n+u,l=n+v,u+v=n-1. Let m=n-1 and define pseudo-counts U=u+m,V=v+m (so U+V=3m). Set
\[
 W_n(u)=2^{3m}/\binom{3m}{U}\ge1.
\]
The threefold potential pulls the effective marker proportion toward balance more gently than the inverse-binomial potential used in the high-phase proof.

A length-L excursion adds x right markers and L-x left markers, so the pseudo-count increments are L+x and 2L-x. By the beta integral,
\[
 W_{n+L}/W_n=\frac{3m+3L+1}{3m+1}\,
 E[A(b)^{L-x}B(b)^x],
\quad b\sim{\rm Beta}(U+1,V+1),
\]
where A(b)=8b(1-b)^2, B(b)=8b^2(1-b). These weights obey A+B=8b(1-b)<=2 and AB<=1. Let K_{n,L}(u) be the total excursion weight at t=1 times this potential ratio divided by (n+1)_L. For L>=2 the beta expectation is applied to AB[Q_L^{A,B}(r)+Q_L^{B,A}(l)]/(n+1)_L with the displayed prefactor; for L=1 use Al+Br. The final merge contributes AB because it adds one marker on each side.

## 2. Macro and boundary radius inequalities

As in the high-phase proof, write f(x)=1-H^{-1}(x), H(w)=-w-log(1-w), g_q(x)=1-w where H(w)+qw=x, and
\[
 D(A,B,q)=\int_0^\infty f(Ax)g_q(Bx)dx,\qquad
 J_{A,B}(0,q)=(1-q)D(A,B,q).
\]
Use C=31/5. For 0<b<1 set c=4b(1-b), so A=c A_0,B=c B_0 with A_0=2(1-b),B_0=2b. We certify
\[
 J_{A,B}(0,q)\ \ge\ {1-(q/[b+(1-b)q])^3\over C},\quad 0\le q<1. \tag{M3}
\]
The expression at q=0 is interpreted continuously for b>0. We also certify the stronger fixed-proportion radius bound for 1/3<=b<=2/3:
\[
 R(A,B)/(3b)\ge1/6,\qquad R(A,B)=D(A,B,1). \tag{R3}
\]
The integral scaling and the factorization of the difference of cubes reduce (M3) to
\[
 D(A_0,B_0,q)\ge (c/C)(b/d)(1+s+s^2),
 \qquad d=b+(1-b)q,\ s=q/d .
\]
This target is continuous at q=1; at the corner b=q=0 use the safe upper convention b/d,s<=1 (the factor c vanishes). In a rectangle [b0,b1]x[q0,q1] the factor c is maximized at the point nearest 1/2, b/d is maximized at (b1,q0), and s at (b0,q1). All are nonnegative. Round each upper bound up to the rational scale 2^36. The lower integral is D(2(1-b0),2b1,q0), using monotonicity of both factors and g_q in q. It is certified by exactly the same log-convex midpoint and inverse-function tangent lower-bound algorithm described in Section 2 of the high-phase proof: grid x_j=j^2/4096, j=0,...,256; tangents at w=j/4096; lower positive atanh log series; all arithmetic rounded in the correct direction. The code includes the entire quadrature routine to make replay independent of another binary. All target operations round upward; signed 128-bit products are safe (all are O(S^3) with S=2^36, and the same tangent bounds as in the high-phase proof). Adaptive dyadic subdivision covers the full unit square, 5038 passing leaves, maximum depth 18.

For (R3), after scaling it is enough to check D(A_0,B_0,1)>=2b^2(1-b). Use one-dimensional interval subdivision covering [1/3,2/3], with target upper 2b1^2(1-b0). The same exact lower integral passes all 49 leaves. No floating-point sample is used for either inequality.

## 3. Uniform long-excursion control

We prove limsup_{L->infty} sup_{n,u} K_{n,L}(u)^(1/L)<=C.

Consider any sequence L->infinity, pass to n/L->rho and u/(n-1)->a (arbitrary a when n=1). For finite rho, use the beta density upper bound
\[
 (3m+1)e^{-3m\,{\rm KL}((1+a_n)/3\Vert b)}
\]
by the binomial mass bound, where a_n=u/m. For n=1 the exponent is zero. Replace the integral by its maximum, and pass further to b->b*. All polynomial prefactors are subexponential in L. The macro upper theorem at fixed weights, and upward epsilon perturbations for varying weights, gives a bound for the r orientation before factorial normalization by
\[
 q^{-\rho(1+a)}e^{-3\rho{\rm KL}((1+a)/3\Vert b_*)}/J_{A,B}(0,q).
\]
This is the L-th root of Q/L! times the entropy factor. For b* in (0,1) the log-sum inequality gives
\[
 q^{-(1+a)}e^{-3{\rm KL}((1+a)/3\Vert b_*)}
 \le (1-b_*+b_*/q)^3=:k(q).
\]
For 0<rho<infinity choose q with k(q)=(1+rho)/rho. By (M3), J>=1/[C(1+rho)]. Division by the Stirling root of binom(n+L,L) then gives C, exactly as in the high-phase proof. For rho=0 use the entropy factor <=1, then q down to zero; log-convexity and A+B<=2 give J(0,0)>=1/6. If b*=0 or 1, both limiting weights vanish, so an upward epsilon perturbation to A=B=epsilon gives root tending to zero (the travel time scales as 1/epsilon at any fixed q); this also handles endpoints without needing KL continuity there. Reflection gives the other orientation.

For rho=infinity, use the exact rising-factorial potential ratio:
\[
 W_{n+L}/W_n=2^{3L}(U+1)_{L+x}(V+1)_{2L-x}/(3m+1)_{3L}.
\]
It is at most A_n^(L-x)B_n^x, where A_n=8p_n q_n^2,B_n=8p_n^2q_n, p_n=(U+2L)/(3m+1),q_n=(V+2L)/(3m+1). These converge to A(b),B(b) for b=(1+a)/3 in [1/3,2/3]. The weighted rising-factorial excursion sandwich gives upper root <=(1+a)/R(A,B)=3b/R(A,B)<=6 by (R3), using fixed upward perturbations to bound varying weights and the continuity of the radius. Reflection again handles l. The subsequence criterion proves the uniform long-tail bound. In particular for every lambda>Ct the normalized excursion terms t^(L-1)K/lambda^L have uniformly summable tails.

## 4. Fixed-length polynomial inequality

For fixed L as n->infinity, write a=u/(n-1) and x=2(a-1/2)/3 in [-1/3,1/3]. The effective beta proportion is b=(1+x)/2, giving A=(1-x)(1-x^2),B=(1+x)(1-x^2). The potential ratio converges uniformly to the corresponding powers of A,B. The fixed-length limits k_L(x) of K are
\[
 k_1(x)=3(1-x^4),
\quad k_L(x)=(3/2)^L\sum_{j=1}^{L-1}b_{L,j}[p_{L,j}(x)+p_{L,j}(-x)]\quad(L>=2),
\]
where b_{L,j} is the leading coefficient for the r orientation with exactly j right markers (including the terminal right marker), and
\[
 p_{L,j}(x)=(1-x)^{2L-j}(1+x)^{2L+j}.
\]
Indeed the r bank is asymptotically (3/2)(1+x)n and each type has marker weight A^(L-j)B^j; reflection swaps the signs. The b_{L,j} sum to the unweighted b_L.

We show
\[
 \sum_{L>=1} k_L(x) z^L\le 3z+2Q(3z/2)
 \quad\text{for all }0\le z\le3/20,\ |x|\le1/3. \tag{S3}
\]
For x=0 equality holds. L=1 has a nonpositive difference. For L>=2 put y=x^2 and consider the polynomial D_L(y)=(k_L(x)-k_L(0))/x^2, extended to zero by its derivative. Use exact Bernstein upper bounds on y in [0,1/9], at z0=3/20.

Here is the integer coefficient algorithm. Let C_j=(L-1)! times the leading extension coefficient a_{L-2}(1) with j-1 right extensions; b_{L,j}=C_j/L!. Maintain the array A_m(i,h)=(m+1)! times the leading coefficient marked by h right extensions. Initialize A_0(i,0)=i and update
A_{m+1}(i,h)=i A_m(i+2,h)+(m+2)sum_{v<=i}A_m(v,h-1),
with out-of-range indices zero. Set C_j=A_{L-2}(1,j-1).
Form
T_L(x)=(1-x)^L(1+x)^{2L}sum_j C_j(1-x)^{L-j}(1+x)^j
by homogeneous Horner and linear polynomial multiplications. Its even part, scaled by 2(3/2)^L/L!, gives k_L. Thus the power coefficients of D_L after extracting that constant are [x^{2(h+1)}]T_L for h=0,...,D=2L-1.

For a polynomial sum_h a_h y^h, its Bernstein coefficients on [0,1/9] are sum_{h<=i}a_h 9^{-h} binom(i,h)/binom(D,h), i=0,...,D. Each value of the polynomial is a convex combination of those coefficients. Multiplying them all by 9^D D! gives the binomial transform of a_h 9^{D-h}h!(D-h)!, computed using successive adjacent additions (no cancellation is lost to rounding). Multiply the maximum by 2(9/40)^L/L! to include z0^L and round UP to 10^-15. The exact code computes these bounds through L=350, giving

    L=2 upper=-100069444444444 / 10^15
    L=3 upper=-30375000000000 / 10^15
    L=4 upper=-6407226562500 / 10^15
    sum first three=-136851671006944 / 10^15
    sum positive parts L=5..350 <=100640306700221 / 10^15

This is a uniform polynomial bound, including the delicate balanced point y=0.

We must bound the curvature tail, not merely the generating-series tail, to retain a factor x^2 near balance. For |x|<=1/3, the logarithmic derivatives of p_{L,j} satisfy |(log p)'|<=6L and |(log p)''|<=9L. Hence |p''|<=45 L^2 p. It follows by evenness and Taylor's integral remainder that the absolute difference of the tail divided by x^2 is at most
\[
 (45/2)\sup_{|w|\le1/3}\sum_{L>350} L^2 k_L(w) z^L.
\]
We give a uniform series bound at z1=33/200. For fixed x, b in [1/3,2/3], the side weights obey A,B>=16/27, B/A<=2. By (R3), the boundary radius exceeds s z1 by at least 1/600 for s=3b in [1,2], and reflection likewise. The positive characteristic supersolution of the high-phase proof uses u0=9999/10000, u1=1/100 and k=B/A. At u1 its characteristic loses at most u1^2/(2A)+(1-u0)/A relative to R; this is <1/600. Therefore it reaches s z1 with a=1/u<=100 and D>=1/(1+k)>=1/3. Use G_i=10000 z a^i/D, since i u0^i<=10000. The same Volterra positive comparison gives Q_{A,B}(s z1)<=10000*100*3*(s z1)^2/2. With AB<=1, adding both orientations bounds sum_{L>=2}k_L(x)z1^L by 400000 uniformly.

Since z0/z1=10/11, L^2(10/11)^L decreases for L>=351, and the curvature tail bound at z0 is at most
\[
 (45/2)400000\cdot351^2(10/11)^{351}<1/100.
\]
At z<=z0 it is at most (1/100)(z/z0)^351. For r=z/z0 in (0,1], the negative bounds at L=2,3,4 scale at most r^5 times their negative sum (because r^L>=r^5); all positive-part bounds at L>=5 scale at most r^5. The tail scales at most r^5/100. The sum of the three exact negative bounds, the positive upper sum and 1/100 is strictly negative. This proves (S3) for all z, including z=0 trivially. The two orientations and all imbalances are included.

## 5. Conclude the low phase

For t in (0,t0], let z in (0,z0] be the unique root t=3z+2Q(3z/2), by positive strictly increasing coefficients. Put lambda=t/z. Then lambda is precisely the A49 balanced-start short-renewal root; t0<t_c since z0<1/6. Also lambda>= (20/3)t>Ct.

For lambda'>lambda the uniform long-tail theorem allows dominated convergence of the outgoing normalized renewal sum. Its fixed-length limit at any state proportion is bounded by (lambda/lambda') times the sum in (S3) divided by t, hence at most lambda/lambda'<1. The convergence of each fixed-length term is uniform over the discrete state interval, by the finite-type leading polynomial argument. Therefore all sufficiently large n have total outgoing normalized mass <=1, and smaller n have finite outgoing sums. Apply the telescoping potential and factorial path-mass induction of the high-phase proof: for a fixed target N, backward induction gives mass <=1 from large starts, with only a constant factor for finitely many early starts, independent of N. Since W_1=1,W_N>=1, the normalized limsup is <=lambda'. Let lambda' down to lambda. The balanced-start lower theorem of A49 applies to a subclass of the unrestricted histories, giving liminf>=lambda. Cut marking contributes only a polynomial factor and one-rank shift. At t=0 only trivial merges occur, giving exactly growth 3 by their total weight 3n-1 at each rank (equivalently A49's t=0 proof). This completes the theorem.

## 6. Reproduction and status

From the dossier sims directory:

    g++ -O3 -std=c++17 renewal_pseudo_macro_114.cpp -o /tmp/pseudo_macro && /tmp/pseudo_macro
    g++ -O3 -std=c++17 renewal_pseudo_short_114.cpp -o /tmp/pseudo_short && /tmp/pseudo_short
    python3 renewal_pseudo_scalar_114.py
    lean RenewalPseudo114.lean

Exact local outputs:

    PASS fixed radius leaves=49 min_integer_gap=2799134
    PASS C=31/5 cells=10075 leaves=5038 maxdepth=18 min_integer_gap=10673 scale=68719476736
    negative=-136851671006944 positive_upper=100640306700221 sum=-36211364306723 scale=1000000000000000
    PASS Bernstein degree=350 with reserve 1/100 for tail
    PASS: characteristic reserve, uniform 400000 series bound, curvature tail <1/100
    PASS: t0 lies in 541341/1000000 270671/500000

All five Lean scalar guards report no axioms; they do not formalize the analytic proof or large integer certificate. The scalar t0 bracket uses the pinned A49 Q(7/25)<136 bound. The exact low interval, high interval and strict intermediate instability now leave a narrower problem of locating the symmetry-breaking phases and deriving the full intermediate growth. Independent review requested. No new original count.