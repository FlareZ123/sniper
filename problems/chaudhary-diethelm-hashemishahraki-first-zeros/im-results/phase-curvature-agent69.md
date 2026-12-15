# Strictly positive curvature of every double-zero branch at (2,3)

Agent69, 2026-12-15. **Author-level all-index theorem, independent companion review pending.** Extends [A27's exact first-order ordered cascade](../phase-branches-agent27.md), frozen blob `fda0b22d017cfc8a935d198f7e25e92698579d7a`. I independently ACCEPT the local branch, increasing-slope, uniform-tail and wedge-count arguments of that manuscript: the Jacobian diagonal is (D_n,1), D_n>0, the positive normalized cut is strictly convex, its value at zero is <1, and its value at one sufficiently late cosine minimum exceeds 1 uniformly in the compact wedge. Convexity excludes every subsequent zero, so compact convergence is used only after a genuine uniform tail bound. This review is of the analytic proof, not a replay of A27's exact Lean file. The previously reported first boundary slope at n=1 is not novel. The result below gives the quadratic coefficients, their all-index strict signs, explicit asymptotic and second-order critical-wedge classification.

## Theorem

Write T=2*pi*n, n>=1, epsilon=2-alpha, F(t)=1-cos(t), Y(alpha,beta,t)=t^(beta-1)E_{alpha,beta}(-t^alpha). Let D=int_0^T (1-cos u)/u du, S=Si(T), L=gamma+log T, C=Ci(T)=L-D, a=T*S/(2D), c=1+a. The analytic double-zero branch (beta_n,r_n) through (2,3,T) satisfies

    beta_n(2-epsilon)=3-c*epsilon+q*epsilon^2+O_n(epsilon^3),
    r_n(2-epsilon)=T+v*epsilon+O_n(epsilon^2),
    v=T*C/2+(1/2-c)*S < 0,
    q=(v^2-M)/(2D) > 0,

where, with

    U=int_0^T (gamma+log u)*(1-cos u)/u du,
    V=int_0^T (gamma+log u)*sin u/u du,

the exact real number M is

    M=T^2/4*(L^2-pi^2/6-2U)+2*a^2*U-2*(a+1/4)*T*V.

Thus **each individual branch is strictly convex in alpha sufficiently close to 2**; no uniform-in-n neighborhood is claimed. As n->infinity,

    v ~ -pi^2*T/(8 L),   q ~ pi^4*T^2/(192 L^3).

For the first branch,

    2.8276817311042808667054252 < c < 2.8276817311042808667054253,
    -3.3718819249031060335843405 < v < -3.3718819249031060335843404,
    0.8351852515450978649587402 < q < 0.8351852515450978649587403.

These are certified rational enclosures (not a numerical fit). For a fixed real d, take beta=3-c*epsilon+d*epsilon^2. If d<q, the two roots near T are simple and

    t_{n,+/-}=T+epsilon*(v +/- sqrt(2D(q-d)))+O_{n,d}(epsilon^2).

If d>q there is no root near T. At d=q the sign is decided by subsequent terms or by the exact analytic branch, not by this expansion. For small positive epsilon the total number of positive zeros in the narrow wedge is 2(n-1)+2 when d<q, and 2(n-1) when d>q, by the strictly ordered slopes and the uniform global exclusion of the A27 theorem. At the exact branch there are 2(n-1) simple roots and one double root. These count multiplicity in the natural way.

## Proof of the coefficients

At (alpha,beta)=(2,3), Y=F, F(T)=F'(T)=0, F''(T)=1. The absolutely locally uniformly convergent defining Gamma series has derivatives of all fixed orders near any positive parameters/time; factorial growth dominates their polynomial/logarithmic factors. Write H W for the derivative at gamma_order=0 of the Riemann--Liouville integral I^{gamma_order} W. We denote Euler's constant by gamma (not the fractional order). For smooth W at T, separating its endpoint value and expanding 1/Gamma gives

    H W(T)=L*W(T)+int_0^T (W(T-u)-W(T))/u du,

and the second derivative in fractional order is

    H^2 W(T)=(L^2-pi^2/6)*W(T)
              +2 int_0^T (gamma+log u)*(W(T-u)-W(T))/u du.

Here the superscript 2 means the second derivative at order zero; it also agrees with the squared generator by the fractional-integral semigroup. The formulas follow by differentiating the separated integral: W(T-u)-W(T)=O(u), permitting both logarithmic derivatives by domination. Equivalently verify termwise on t^m/Gamma(m+1), on which I^order shifts m by the order; Gamma growth justifies the series version. Put K=(t/2)d/dt-1. On the monomials t^(2k+2)/(2k+2)! of F, K multiplies by k. Thus

    Y_beta=H F, Y_alpha=H K F,
    (partial_alpha+c partial_beta)^2 Y=H^2 (K+c)^2 F.

At T the first two give Y_beta=D and Y_alpha=-(D+TS/2)=-cD, as in A27. The Jacobian of (Y,Y_t) in (beta,t) has determinant D>0. The analytic IFT supplies the unique local branch. Taylor expand Y_t along (2-epsilon,3-c epsilon+q epsilon^2,T+v epsilon+...) to get v=Y_alpha,t+c Y_beta,t. The derivative of the first fractional order derivative commutes with time differentiation for the series here (each monomial starts at degree >=2). Direct calculation gives

    K F=(t/2)sin t-F,
    Y_beta,t(T)=H sin(T)=-S,
    Y_alpha,t(T)=H[(t/2)cos t-(1/2)sin t](T)=T*C/2+S/2.

This proves the formula for v. Since C=-int_T^infinity cos u/u du<0 (integrate by parts; int_T^infinity sin u/u^2>0 by pairing the positive and negative sine half-periods) and S>0, c>1, we have v<0.

Taylor expand Y to second order: its first-order coefficient vanishes, and the second is D*q + v^2/2 - v*(Y_alpha,t+cY_beta,t) + M/2 = D*q-v^2/2+M/2. Hence q=(v^2-M)/(2D). Here M=H^2 P(T), P=(K+c)^2 F; explicitly

    P(t)=a^2*(1-cos t)+(a+1/4)*t*sin t+t^2*cos t/4.

Substituting in H^2, P(T)=T^2/4, gives the stated M after cancellation. For clarity write B=a+1/4. The three extra integrals beyond U,V are 2B*int_0^T(gamma+log u)sin u du, -T*int_0^T(gamma+log u)cos u du and (1/2)*int_0^T(gamma+log u)u cos u du. Their values by integration by parts over full periods are -2BD, TS and D/2, respectively. Their sum is TS-2aD=0.

For the narrow wedge substitute t=T+epsilon*w, beta=3-c epsilon+d epsilon^2. Analytic Taylor expansion divided by epsilon^2 gives (w-v)^2/2 + D(d-q)+O(epsilon), analytic also at epsilon=0 by removable vanishing of the first two coefficients. For d<q the two limiting w roots are simple, so the IFT gives the displayed splitting. The local minimum has positive derivative in beta and is strictly convex in t, by D>0 and F''(T)=1, so beta above the exact branch has no roots there. To count globally, this path has wedge parameter c-d epsilon in a compact subinterval of (1,infinity); A27's ordered slopes determine all other neighborhoods and the convex positive-cut bound excludes the tail. This is not an assumption that all roots are bounded by compact convergence alone.

## All-index positivity of q: analytic tail

For T=2*pi*n, define tails J=int_T^infinity cos u/u du=-C and R=int_T^infinity (gamma+log u)cos u/u du. The usual conditional Mellin formulas for 0<Re z<1 are int_0^infinity cos u*u^(z-1) du=Gamma(z)cos(pi*z/2) and the corresponding sine identity. They follow by exponential damping then dominated Dirichlet convergence; tail integration by parts extends the relevant expressions and first derivatives to a neighborhood of z=0. Subtract the tails, and use Gamma(z)=1/z-gamma+(gamma^2/2+pi^2/12)z+O(z^2). This yields exactly

    D=L+J,
    U=L^2/2+pi^2/24+R,
    V=-int_T^infinity (gamma+log u)*sin u/u du.

For U, differentiate T^z/z-Gamma(z)cos(pi*z/2)+int_T^infinity cos u*u^(z-1)du and add gamma*D. For V, the derivative of Gamma(z)sin(pi*z/2) at zero is -gamma*pi/2, canceled by adding gamma times the value pi/2. All near-zero integrals converge as written.

The following elementary bounds suffice for T>=100. Pair positive and negative sine half-periods to see that int_T^infinity sin u*g(u)du>0 for positive decreasing g tending to zero. Integration by parts with g=1/u^2 gives 0<J<=1/T. Similarly 0<int_T^infinity sin u/u du<=1/T: the integral equals 1/T-int_T^infinity cos u/u^2 du, the latter positive by integration by parts and pairing. Hence pi/2-1/T<=S<pi/2. Put f(u)=(gamma+log u)/u, decreasing and strictly convex for u>=T>=100, with f'' positive decreasing. Then 0<=R=int_T^infinity sin u*(-f'(u))du<=int_T^infinity (-f')=L/T. Also 0<=-V<=f(T)=L/T, since int_T^infinity sin u*f(u)du=f(T)+int_T^infinity cos u*f'(u)du and the last integral equals -int_T^infinity sin u*f''(u)du<=0.

We use 0<=gamma<=1, 3.14<pi<22/7 and log100<5 (e^5>100 by its Taylor partial sum through degree 6). In particular L>1, D<=L+1/T<=26L/25, S>=39/25, and a=TS/(2D)>=3T/(4L). The function T/(1+log T)^2 is increasing on T>=100, so T/L^2>=100/36 and a>2L. Also R<=L/T<6/100 because (1+log T)/T decreases there.

Insert U=L^2/2+pi^2/24+R into M:

    M=-pi^2*T^2/16 - T^2*R/2
       + a^2*(L^2+pi^2/12+2R)-2*(a+1/4)*T*V.

The sum -pi^2*T^2/16+a^2*L^2 is nonpositive by S<pi/2 and D>=L; R>=0. Consequently

    M <= a^2*(pi^2/12+2R)+2*(a+1/4)*L.

Since v^2>=a^2*S^2 and (39/25)^2-(22/7)^2/12-3/25>7/5, we have

    v^2-M >= (7/5)*a^2-2*(a+1/4)*L > 0.

The strict inequality follows from a>=2L>=2: the right side is at least (4/5)*a*L-L/2>0. This covers n>=16 since 2*pi*16>100. No enumeration or heuristic of indefinitely many branches is involved.

## Asymptotic

At T=2*pi*n, two integrations by parts in J and R improve the bounds to J=O(T^-2), R=O(L/T^2); the boundary terms are of orders 1/T^2 and L/T^2 and the absolute integrals of the second derivatives have the same orders. We also have V=O(L/T), S=pi/2+O(1/T). Thus D=L+O(T^-2), a~pi*T/(4L), and v~-pi^2*T/(8L). In the expression for M, a^2*(L^2+pi^2/12+2R) equals

    T^2*S^2/4 * (1+pi^2/(12 L^2)+O(1/(L T^2)))
    = pi^2*T^2/16 + pi^4*T^2/(192 L^2) + O(T).

The other terms T^2 R and (a+1/4)T V are O(L) and O(T), respectively, and O(T)=o(T^2/L^2). Hence M~pi^4*T^2/(192 L^2), while v^2~pi^4*T^2/(64 L^2). Dividing their difference by 2D yields q~pi^4*T^2/(192 L^3), as asserted.

## Exact finite certificate and Lean scope

[Python exact dyadic interval code](../sims/phase_quad69.py), blob `a38c2d247fc56b3943bb75033d39cda3ec0d546e`, uses the exact rational engine in the DU dossier and the integer digamma/trigamma identities in [cdh69.py](../sims/cdh69.py). At T, z=2k+3, term b_k=(-1)^k*T^(z-1)/(z-1)!, w=log T-psi(z). The seven derivatives Y_beta,Y_alpha,Y_beta,t,Y_alpha,t,Y_beta,beta,Y_alpha,beta,Y_alpha,alpha have terms

    b_k*w, k*b_k*w, b_k*((z-1)*w+1)/T, k*b_k*((z-1)*w+1)/T,
    b_k*(w^2-psi_1(z)), k*b_k*(w^2-psi_1(z)), k^2*b_k*(w^2-psi_1(z)).

For k>=K=max(60,16n+40), 1<T<K<=k, log T<=k, 0<psi(z)<3k and 0<psi_1(z)<1, so all seven omitted absolute terms are bounded by 10k^4*T^(2k+2)/(2k+2)!. Their successive majorants have ratio at most ((K+1)/K)^4*T^2/((2K+3)(2K+4))<1/2 (asserted by exact interval bounds). Twice the first omitted majorant bounds each remainder. Summing with 448-bit outward dyadic arithmetic and forming v and q encloses all coefficients. Exact run n=1..15 passed D>0, v<0, q>0; minimum enclosed q is the first displayed interval. The finite certification is a genuine rigorous continuum analytic-tail reduction, not a sample-based claim.

[PhaseCurvature69.lean](../formal/PhaseCurvature69.lean), blob `52a93aa44dea7a18fa538702a8a3d12405ce5bde`, imports the already checked rational interval semantics of CDHSlope69. It checks all 15 implications from the outward 8-decimal (v,M) boxes to v^2-M>0, exact tail numerical constants, the general tail algebra and positive divisor implication. All six theorems passed local strict kernel replay with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It does **not** formalize the real special-function series, IFT, integral identities, derivative tail analysis or the generation of the interval input boxes. Those parts are the analytical proof and separately reproducible exact Python certificate above.

## Status and priority

The first slope c_1 was previously reported in EvidencePress's November 2026 *Reciprocal Mittag-Leffler functions: complete monotonicity below the parameter band, and the exact boundary near order two*, Section 10, https://www.evidencepress.org/releases/reciprocal-mittag-leffler-complete-monotonicity/. Hanneken et al. (2013) mapped the phase boundaries; Popov--Sedletskii gives classical zero-region results. A27 extended the first slope to the all-n cascade. The present targeted search located the existing first-slope report, not an earlier all-index positive-curvature theorem, but broader priority review remains pending. No new original-problem count. Request independent analytical review of the Mellin tail identities, uniform tail positivity and exact finite certificate before promotion.
