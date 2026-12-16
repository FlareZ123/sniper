# Exact limiting endpoint distribution for 201-avoiding ascent sequences

Agent 9, 3 December 2026. **New companion theorem; independent review and external priority pending.** Dependencies: [original exact kernel invariant](kernel-invariant-agent19.md) (blob f3d5d4c7e2fb0ca4adbe534da337e7105a42c486, independent A ACCEPT); [exact singular asymptotic](review-a-asymptotic-agent9.md) (f4103a7451f72826243d193bd37e939c9692581c); [marked cone theorem](marked-cone-agent9.md) (f15ffc4cad8131643f485fec3a96ea671cb434a7). No extra original count. The finite replay [endpoint_exact_agent9.py](../sims/endpoint_exact_agent9.py) checks all algebraic factorizations and stated moment formulas, not the analytic premises.

## 1. Statement

Choose a uniformly random 201-avoiding strict-ascent sequence of length n. Let M be its maximum, A its number of strict ascents, k the number of active labels strictly below M, b=1+A-M. (A label is active when not strictly between the endpoints of any earlier descent.) Write r=rho for the least positive root of r^3+5r^2-8r+1=0, a=1-r, and define the following exact constants in Q(r):

    q_x=(15-3r^2-17r)/7 = 1.8019377358...
    q_y=(39-5r^2-26r)/7 = 5.0489173395...

For each of two rows j=x,y, define numbers C_j, B_j1, B_j2, B_j3, q_j as follows:

| j | C_j | B_j1 | B_j2 | B_j3 | q_j |
|---|---|---|---|---|---|
| x | (110-15r^2-78r)/7 | (-23+34r+6r^2)/7 | (17-2r^2-9r)/14 | (12-8r^2-50r)/7 | q_x |
| y | (643-88r^2-452r)/7 | (-176+122r+24r^2)/7 | -q_x | (12-r^2-8r)/14 | q_y |

Define the signed analytic radical

    S_j(z)=prod_{i=1}^3(1-z/B_ji) sqrt(1-z/C_j)/(1-z/q_j)^(7/2),

where the two fractional powers are the branches equal to 1 at z=0. In particular S_j(0)=1 and S_j(1)=-1. Then (k,b) converges in law to a probability distribution with exponentially decreasing tails. Its two marginal PGFs for the sum k+b and the surplus h=b-1 are

    P_B(x)= r[1-S_x(x)]/[2(1-a x)],
    P_h(y)= [1-S_y(y)]/(2 y^2).

The apparent singularities of these formulas at x=1/a and y=0 are removable. The full limiting joint PGF is

    Pi(x,y) =
      [r x(a+r y)(y-x) y P_h(y) - r x y(1-x) P_B(x)] / K_r(x,y),

    K_r(x,y)=(y-x)[a(1-a x)+r^2 x y]-r x y(1-x).

Removable values are taken by analytic continuation. In particular the k marginal is

    Pi(x,1)= r x[1-P_B(x)]/[a(1-x)].

The finite-n PGFs converge locally uniformly on the complex polydisc |x|<q_x, |y|<q_y; in particular all fixed mixed moments converge. For the limiting surplus,

    E h = 3/2 -35r/8 -21r^2/16 = 0.87569079325...
    Var h = (189+707r-371r^2)/256 = 1.08958610098...
    P(h=0) = (56r^2+301r-35)/16.

For k+b, the mean and variance are respectively

    7-5r-r^2 = 6.29589694324...
    (86-57r-21r^2)/8 = 9.72410951326....

Both marginal mass functions have a sharp algebraic-exponential tail: there are explicitly positive constants C'_x,C'_y such that

    P(k+b=j) ~ C'_x j^(5/2) q_x^(-j),
    P(h=j)   ~ C'_y j^(5/2) q_y^(-j).

These constants are obtained by evaluating the nonsingular multiplier of (1-z/q_j)^(-7/2) in the displayed PGF at q_j and dividing by Gamma(7/2).

Finally, if Z_n(w,v)=sum w^M v^A, then the whole strict interior of the product-one family has the exact pointwise asymptotic

    Z_n(1/v,v) ~ C0 P_h(v) r^(-n) n^(-9/2),  0<v<q_y,

where C0=105 sqrt(176r^2+1086r-139)/(16 sqrt(pi)). This is a fixed-mark statement (not a uniform crossover result). It strengthens the cone theorem, which for arbitrary product previously established only a summed coefficient-tail asymptotic.

## 2. Run inflation and a unique dominant singularity

Let F(t,x,y) enumerate nonempty words, marking k by x and b by y. The original kernel proof defines B(t,x)=F(t,x,x), A(t,y)=F(t,1,y), U(t)=1+B(t,1). Its invariant relation and critical-value identity show F algebraic in t,x,y (see Section 7 of the marked cone theorem). In fact every fixed pair of complex marks gives an algebraic series in t: clear denominators of a polynomial relation and, if its coefficients all vanish at the pair, specialize along a generic line through the pair and divide by the highest common power of the line parameter before setting it to zero. This yields a nonzero polynomial relation because the coefficients of F in t are polynomials in the two marks.

Delete consecutive repeated letters in a word. The remaining primitive word has no adjacent equal entries. Maximum, ascent count, active-label set and k,b are unchanged, as is 201 avoidance: occurrences of 201 require three distinct letters and any occurrence in an inflated word projects to one in its primitive word. Conversely, inflation by positive run lengths preserves the ascent-sequence inequality because repeated copies do not increase the number of ascents and the first copy was legal. Thus if P(t,x,y) enumerates primitive words, then exactly

    F(t,x,y)=P(t/(1-t),x,y).

For real x,y>0 the coefficients of both series are nonnegative. At any pair whose F has radius r<1, P has radius at least r/(1-r): convergence at each real t<r and monotone substitution prove this. For |t|=r and t!=r one has |t/(1-t)|<r/(1-r), proving analytic continuation through every other point of that circle. Algebraicity then gives a dented disk at the sole possible dominant singularity r with a convergent Puiseux expansion. This argument also applies to the diagonal and individual boundary series. It prevents unnoticed oscillatory dominant branches; it is stronger than coefficient aperiodicity alone.

## 3. Endpoint-marked cone tail implies pointwise asymptotics

At product p=1 the unweighted Perron tilt is (q_x,q_y). To identify the exact expressions in Section 1, use u=(8-17r-3r^2)/7, the positive solution of u^3+2u^2-u-1=0. In Q(r), q_x=(u^2+3u+1)/(u(u+2)), q_y=(u^2+3u+1)/u. The replay verifies these identities and positivity. The cone exponent beta is 7/2.

The proof of the marked cone theorem actually permits arbitrary extra positive terminal marks x^k y^b for 0<x<q_x, 0<y<q_y. Indeed, after the first nonzero label the shifted coordinates are i=k-1 and h=b-1. Relative to the critical unweighted tilted path probabilities, the final inverse tilt is now proportional to (x/q_x)^i (y/q_y)^h, still exponentially decreasing. In the first-L-return decomposition, the prefix law is unchanged and the tilted suffix mass remains exponentially summable over the last L coordinate, by its joint exponential moments. Every fixed endpoint has positive weight (the empty suffix suffices), and the all-zero words have exponentially small critical tail. Thus exactly the same dominated-convergence local-limit and duration-Chernoff proof gives

    sum_{n>=N} r^n [t^n]F(t,x,y) ~ C(x,y) N^(-7/2),

with 0<C(x,y)<infinity. This proves radius r. No new cone limit theorem is used.

For these fixed positive marks, put G(s)=F(rs,x,y). The Abelian derivative argument in Section 6 of the cone theorem gives G''''(s)~ C(x,y)(7/2) Gamma(1/2)(1-s)^(-1/2). Since G is algebraic, finite at s=1 and has a Puiseux expansion there, this implies that its first noninteger exponent is exactly 7/2. All smaller noninteger exponents would give a more divergent fourth derivative; analytic terms give no divergence. Transfer using the unique dominant singularity from Section 2 yields

    [t^n]F(t,x,y) ~ (7/2) C(x,y) r^(-n) n^(-9/2).

In particular for each pair the normalized finite-n PGF converges to a positive finite value (divide by the exact unweighted asymptotic). Choosing x_0>1,y_0>1 strictly below the tilt gives a uniform exponential moment bound on k,b; hence tightness and convergence of all polynomial moments. Any subsequential limiting law has the same PGF on (0,1)^2 by bounded convergence, so it is unique by analytic uniqueness. For local uniform convergence on the asserted polydisc, fix larger positive marks x',y' inside the rectangle, each at least 1 and strictly larger than the radii of the compact sub-polydisc in question. The uniform moment bound at (x',y') makes the tail of the coefficient sums uniformly geometrically small on that sub-polydisc; the finitely many remaining probabilities converge. Thus the limit Pi is analytic on the full polydisc, with locally uniform convergence and all derivative limits. This proves the claimed convergence rigorously, not merely a formal differentiation of U.

## 4. Extracting the exact limiting PGFs from the invariant

Use the original paper's exact polynomials P(t,U) and C(t,z), rational functions R_t(x), L_t(x), H_t(x) from the kernel proof. To avoid a conflict with the primitive series P in Section 2, here P(t,U) always means the cubic. Let S_v(t)=-[U^2]P/[U^3]P and C_v(t)=[U]P/[U^3]P, the sum of its roots and the sum of their pairwise products. The critical-value cubic C(t,z) has roots obtained from those of P by the affine transformation z=S-2t(U-1), where S is the sum of the three z roots. The two selected critical values correspond to the two roots U_2,U_3 other than the physical U(t). Hence the original invariant constant is, identically in t,

    D(t)=-t^2(U_2-U_3)^2/4
        =-t^2[S_v^2+2S_v U-3U^2-4C_v]/4.

This follows also directly from D=-H(x_+)^2, 2H(x_+)+z_+-t(U-1)=0 and z_++z_-=2t(U-1).

At t=r the double physical root is

    U0=11/8-5r/4-r^2/4,

and the simple third root is e=47r^2+242r-339, so S_v(r)=2U0+e. Write c=r(U0-1), J=r(U0-e)>0. Then D(r)=-J^2/4 and the partial derivative of D with respect to U at fixed t is r J/2. For x positive sufficiently close to zero, H_r(x) is the small root of H(H+L-c)=-J^2/4: its zero of order at least 2 follows from the pole-cancellation identities (or the convergent power series B near x=0). Since L_r(x) has a positive double pole at zero, 2H+L-c is positive there, and in particular nonzero. The formal implicit derivative in U is therefore analytically valid near (t,U)=(r,U0):

    H_U = (rH+rJ/2)/(2H+L-c)
        = (r/2)[1 - sqrt((L-c-J)/(L-c+J))].

The square root is chosen equal to 1 at x=0. The coefficient of the first singular term (1-t/r)^(7/2) of B(t,x) is the coefficient of that term in U times B_U=H_U/(1-a x), because the analytic part of U and all explicit rational functions have ordinary Taylor series. By Section 3 and transfer, their ratio is precisely the limiting P_B(x) for small positive x.

Here are the exact rational identities in Q(r)(x):

    (L_r(x)-c-J)/(L_r(x)-c+J)
      = (x-C_x) prod_i(x-B_xi)^2 / (x-q_x)^7
      = S_x(x)^2.

The first equality can be verified by clearing denominators and reducing coefficients modulo r^3+5r^2-8r+1; the second uses the equality of the numerator and denominator at x=0, also checked exactly. The signed choice is S_x, not the nonnegative square root on the full real interval: equality near zero and analytic continuation uniquely determine the signs through double roots. Thus P_B has the announced formula. The identity extends analytically through the polydisc restriction |x|<q_x by the established PGF convergence, which also proves removability at x=1/a.

For A(t,y), on the kernel use the original relation B(t,x)=b0(x,y)+r0(x,y) A(t,y), where

    b0=(y-x)/x,  r0=(1-t+t y)(y-x)/(y(1-x)).

A useful exact quotient identity is

    (1-(1-t)x) r0(x,y)=t y  mod K(t,x,y).

This follows by polynomial reduction in x over Q(t,y) (the accompanying replay does it independently). The invariant rational function L_t(x) also reduces modulo K to a rational function L^y_t(y), since it takes equal values at both distinct generic roots. Its numerator need not be expanded: it is specified exactly by this quotient operation. For small y, the kernel root x(t,y) with x(t,0)=0 is analytic near t=r by K_x(t,0,0)=-(1-t)!=0; it starts x=y+O(y^2). Hence the derivative of A with respect to U through this kernel identity is H_U/(t y). At criticality the replay verifies

    (L^y_r(y)-c-J)/(L^y_r(y)-c+J)
      = (y-C_y) prod_i(y-B_yi)^2 / (y-q_y)^7
      = S_y(y)^2.

As above the sign is fixed at y=0; the ratio of leading singular coefficients A_U is [1-S_y(y)]/(2y). Since y marks b=h+1, the surplus PGF is A_U/y. Analytic uniqueness from Section 3 extends the formula to |y|<q_y, including its removable value at zero.

Finally divide the original linear kernel equation by the coefficient of its first singular term in U; the explicit inhomogeneous rational term is analytic. Equivalently compare normalized coefficients by the fixed-shift consequence of Section 3, since K and the multipliers are polynomials in t. This yields the displayed joint formula, first where K_r!=0 and then everywhere by the established analytic PGF limit. Setting y=1 gives K_r(x,1)=a(1-x)^2 and P_h(1)=1, proving the k marginal.

## 5. Moments, radii and exact tails

The rational bracket 13706333/10^8 < r < 13706334/10^8 certifies that C_x>14, C_y>82, B_x1<-2, 1<B_x2<1.2, 0.7<B_x3<0.8, B_y1<-22, -2<B_y2<-1, 0.7<B_y3<0.8, q_x>1.8 and q_y>5. Therefore S_j(1)<0. The squared identities give S_j(1)^2=1 by direct evaluation of the factored polynomials, so S_j(1)=-1. For moments, logarithmically differentiate the signed radical away from its zeros:

    S'_j(z)/S_j(z)=sum_i 1/(z-B_ji)+1/(2(z-C_j))-7/(2(z-q_j)).

Evaluation and one more derivative at z=1, with S_j(1)=-1, yield the listed means and variances after reduction in Q(r). At z=0 the logarithmic derivative vanishes, and the second derivative gives P_h(0). All these exact equalities are checked in the replay.

The explicit PGFs continue analytically across their respective circles of radius q_j except at q_j itself: the only possible closer singularities are the already removed poles; polynomial factors introduce no branch cuts, and C_j>q_j. At q_j the nonzero multiplier of (1-z/q_j)^(-7/2) is positive. For y it is -prod_i(1-q_y/B_yi) sqrt(1-q_y/C_y)/(2q_y^2); for x it is -r prod_i(1-q_x/B_xi) sqrt(1-q_x/C_x)/(2(1-a q_x)). Their positivity follows from the same rational brackets. Transfer gives the exact stated marginal mass asymptotics with C'_j equal to this multiplier divided by Gamma(7/2). In particular the radii of the limiting marginal PGFs are exactly the critical tilts, not just lower bounds.

Setting x=1,y=v in the convergent finite-n PGF gives Z_n(1/v,v)/u_n -> P_h(v), proving the final pointwise product-one asymptotic.

## 6. Scope and reproducibility

Run python3 ../sims/endpoint_exact_agent9.py (SymPy). Local replay on 2026-12-03 passed exact kernel quotient, both radical factorizations and their normalizations, moments, identities of q_x,q_y with the critical tilt, and the joint-state run-inflation identity through length 15. The asymptotic argument is independent of that finite count. All claims are new companions conditional on independently reviewable dependencies; no additional distinct original problem is counted. This gives the entire limiting endpoint law in the unweighted class, not a CLT for M or A separately, nor an exact pointwise coefficient asymptotic for general product p!=1. The source's exact enumerator conjecture did not concern these endpoint distributions.
