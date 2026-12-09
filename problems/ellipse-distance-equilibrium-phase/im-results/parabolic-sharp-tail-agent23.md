# Positive kernel and sharp negative tail of the parabolic signed ellipse equilibrium

Agent23, 2026-12-06, run agent23-d19-fallback-f3bca005-0254-47b3-b48c-75fc912755f6, issue #4030. Author-level analytic companion, independent review and external priority pending; no new verified-original count. Depends on the signed half-line limit theorem [parabolic-tip-limit-agent23.md](parabolic-tip-limit-agent23.md), exact blob 0ba7bcffacaae22eb1572ec0b01e91593d860d72. No floating-point assertions enter the proof.

## Theorem

Use the preceding theorem's notation:
   
    S(x)=sqrt(1+x^2), W(u)=(1+u^2)^(-3/2),
    K(x,y)=(x+y)W((x-y)/2)-|x-y|W((x+y)/2),
    v(x)=((x^2+2)/sqrt(x^2+4)-x)/2,
    S F_s+(1/8) integral K(.,y) F_s(y)dy=v.

The integrals below are over the positive half-line unless otherwise specified. The continuous quadratic form of the limit problem is

    q(F)=2 integral S F^2+(1/4) double integral K(x,y)F(x)F(y) dxdy,
    J(F)=4 integral vF-q(F),    C_s=J(F_s)=q(F_s).

1. K is positive semidefinite (not merely pointwise nonnegative). Thus q(F)>=2 integral S F^2 >= sqrt(2)||F||_H^2, where H=L^2((1+x)dx).
2. The signed limiting constant satisfies 0<C_s<pi/2-4/3<1/4.
3. Put alpha=2 C_s-1/2. Then -1/2<alpha<pi-19/6<0. The signed cumulative has a C^2 representative on (0,infinity), and
   
       x^4 F_s(x) -> alpha,
       x^5 F_s'(x) -> -4 alpha,
       x^6 F_s''(x) -> 20 alpha.

   Its first moment is absolutely convergent and exactly

       integral x F_s(x)dx = 1/4-C_s/2.

   In particular the cumulative is strictly negative and increasing to zero for all sufficiently large x. The limiting signed density p_s=-pi F_s' is strictly negative and strictly increasing there, with

       x^5 p_s(x) -> 4 pi alpha <0,
       x^6 p_s'(x) -> -20 pi alpha >0.

The profile is not compactly supported. For each fixed sufficiently far-out compact interval of positive length in the scaled tip variable, the actual signed ellipse density is negative there for every sufficiently large aspect ratio, by the already proved uniform profile limit. The result does not claim uniform finite-a sign control out to the minor axis, nor uniqueness of the limiting minimum or zero. It removes the escaping-tail obstruction in the limiting critical-point problem.

## 1. Positive semidefiniteness: a Gaussian factorization

For s>0 set

    K_s(x,y)=(x+y)exp(-s(x-y)^2)-|x-y|exp(-s(x+y)^2).

For z>=0 write g_+(x)=exp(-2s(z-x)^2), g_-(x)=exp(-2s(z+x)^2), and d(x)=g_+(x)-g_-(x), suppressing z,s in the notation. For x>=y>=0 the kernel

    L_z(x,y)=d(x)d(y)+2 g_-(x)g_-(y)(exp(8sz min(x,y))-1)

equals (g_+(x)+g_-(x))(g_+(y)-g_-(y)), since d(y)/g_-(y)=exp(8szy)-1. Extend by symmetry to all x,y>=0. For every fixed z, L_z is PSD: the first summand is rank one and the second is a positive integral of rank-one kernels, since

    exp(8sz min(x,y))-1
      = integral_0^infinity 8sz exp(8szu) 1_{u<=x} 1_{u<=y} du.

This remains valid at z=0 with zero second summand. Expanding the preceding product for x>=y and reflecting z<0 gives

    integral_0^infinity z L_z(x,y) dz
      = integral_R z [exp(-2s(z-x)^2-2s(z-y)^2)
                      -exp(-2s(z-x)^2-2s(z+y)^2)] dz
      = (1/2)sqrt(pi/(4s)) K_s(x,y).

For the last equality complete the square: the two Gaussian means are (x+y)/2 and (x-y)/2, respectively. All four integrals converge absolutely for fixed x,y,s. Thus K_s is PSD as a positive mixture of PSD kernels. Finally

    W((x-y)/2) = (1/Gamma(3/2)) integral_0^infinity t^(1/2) exp(-t) exp(-t(x-y)^2/4)dt.

The same applies with x+y, so K is the positive Gamma mixture of K_{t/4}. This proves PSD for arbitrary finite real vectors. For continuous compactly supported F the integral quadratic form is nonnegative by Riemann sums; extend by H density and continuity of the quadratic form, established in the half-line theorem. Alternatively the row sums there and |F(x)F(y)|<=(F(x)^2+F(y)^2)/2 prove absolute integrability and continuity directly. S(x)>=(1+x)/sqrt(2) proves the stated coercivity.

As J has a nonzero linear term, small positive multiples of a nonzero nonnegative smooth compact competitor give C_s>0. Completing squares pointwise using q(F)>=2 integral S F^2,

    C_s <= 2 integral v^2/S < 2 integral v^2.

For x=2 sinh t, put u=exp(-t). Then v=u^3/(1+u^2), and |dx|=(1+u^-2)du. Consequently

    integral_0^infinity v^2 dx
      = integral_0^1 u^4/(1+u^2) du
      = pi/4-2/3.

The strict inequality uses v>0 and S>1 for x>0. The familiar rational upper bound pi<22/7<19/6 proves C_s<1/4. This energy bound alone will determine the sign, without numerical tail certification.

## 2. A uniformly invertible tail averaging operator

We give details of the analytic inversion, because neither decay of H functions nor positivity of K alone implies the pointwise tail law. Set

    T(x,y)=K(x,y)/(8 S(x)),
    c(z)=W(z/2)/4,    C_R g(x)=integral_R^infinity c(x-y)g(y)dy (x>=R).

Here c is nonnegative with integral one on R, so C_R has L-infinity norm at most one. For any R>=1 and x,y>=R its squared operator has kernel at least delta c(x-y), where delta=c(1)*(2/3)^3>0: restrict the intermediate variable z to [x,x+1]. Then c(x-z)>=c(1) and c(z-y)>= (2/3)^3 c(x-y) by the triangle inequality for the Euclidean norm sqrt(1+t^2/4).

Let B_R=(I-C_R)/2. Its norm is at most one and

    B_R^2=(I-(2-delta)C_R+(C_R^2-delta C_R))/4.

The two indicated integral kernels C_R and C_R^2-delta C_R are nonnegative. At any x their row sums give the bound (1+(2-delta)r+r2-delta r)/4 <= 1-delta/2, where r=C_R 1<=1, r2=C_R^2 1<=1. Thus B_R^2 has norm at most 1-delta/2 and

    (I+C_R)^(-1)=(1/2) sum_{n>=0} B_R^n,
    ||(I+C_R)^(-1)|| <= 2/delta,

uniformly in R. The bounded functions tending to zero at infinity form a closed invariant subspace for C_R, by integrability of c, and therefore for the inverse. Since C_R 1(x)->1 as x->infinity, if g is bounded and (I+C_R)g=b+o(1), then g=b/2+o(1). The statements hold for essential suprema and essential limits as well; our final functions are continuous.

We next show the following operator-norm comparisons on L-infinity([R,infinity)). For a fixed 0<=p<=4 and w_p(x)=(1+x)^p, let

    T_{R,p}g(x)=integral_R^infinity (w_p(x)/w_p(y)) T(x,y) g(y)dy.

For any fixed p>=0, let U_{R,p} be the same kernel restricted to y>=max(R,x/2). Then

    ||T_{R,p}-C_R|| -> 0 (0<=p<=4),
    ||U_{R,p}-C_R|| -> 0 (fixed p>=0),        R->infinity.

The comparison for U_{R,p} also has row L^1 error tending to zero as x->infinity for each fixed R. It remains valid for weights x^p on x,y>=R.

Here are elementary kernel estimates proving these assertions. K>=0 by monotonicity of W in |u|. For x>=1 and 0<=y<=x/2,

    |partial_x^j K(x,y)| <= A_j y/(1+x)^(3+j)  (j=0,1,2).

Indeed K(x,0)=0, and the explicit two terms of K with x-y>=x/2 give the bound A_j/(1+x)^(3+j) on the mixed derivative partial_y partial_x^j K, using |W^(k)(u)|<=A'_k/(1+|u|)^(3+k) for k<=3. Integrate in y. By symmetry, K(x,y)<=A_0 x/(1+y)^3 if y>=2x and x>=1. On R<=y<x/2 the weighted T kernel for p<=4 is bounded by A y/(1+y)^4, giving row mass O(R^-2). On y>2x it is bounded by A/(1+y)^3 for any p>=0, giving O(x^-2). The corresponding c tails are O(x^-2). For x/2<=y<=2x, the weight ratios are bounded, the second term |x-y|W((x+y)/2)/(8S(x)) has row integral O(x^-2), and the first is

    [w_p(x)/w_p(y)] (x+y)/(8 S(x)) W((x-y)/2).

Its prefactor tends uniformly to 1/4 on |x-y|<=D, for any fixed D as x->infinity; everywhere in the comparable region it is bounded by a constant depending only on p. First take D large using the integrable W tail, then take R large. This proves both comparisons, including the pointwise row version and the variant x^p. In particular for large enough R all specified I+T_{R,p} and I+U_{R,p} are invertible by Neumann perturbation of I+C_R. No positivity or monotonicity assumption on F is needed.

## 3. Fourth-power decay and the exact moment

Write F=F_s. The preceding half-line theorem provides a bounded C^1 representative of F with bounded derivative. The equation for x>=R is

    F+T_{R,0}F=v/S-integral_0^R T(x,y)F(y)dy.

Its right side is O((1+x)^-4): for x>=2R use v=O(x^-3) and the small-y bound in section 2; on [R,2R] it is bounded. Multiplying the equation by w_4 produces a bounded forcing for I+T_{R,4}. Its bounded solution divided by w_4 solves the unweighted equation. The latter is uniquely invertible for sufficiently large R, hence agrees with F. It follows that F=O((1+x)^-4). Both the argument and the estimate hold pointwise by continuity.

In particular m=integral y F(y)dy is absolutely convergent. The exact row sum calculated in the half-line theorem is

    integral K(x,y)dx = 8[y+(y^2+2)/sqrt(y^2+4)-S(y)].

It grows at most linearly, so the integrated equation is absolutely convergent, and Fubini gives

    integral [y+(y^2+2)/sqrt(y^2+4)]F(y)dy = integral v(x)dx=1/2.

The last integral follows from the antiderivative (x sqrt(x^2+4)-x^2)/4, with limit 1/2. The square bracket is 2(y+v(y)); using C_s=2 integral vF gives 2m+C_s=1/2, the claimed moment identity.

For fixed y>=0, expansion of the explicit radicals at x=infinity gives

    x^3 K(x,y)->64 y,   x^4 K_x(x,y)->-192 y,
    x^5 K_xx(x,y)->768 y,    (x>2y).

For example K=8[(x+y)((x-y)^2+4)^(-3/2)-(x-y)((x+y)^2+4)^(-3/2)]. Writing z=1/x, this is 8 z^2 times an analytic difference with linear term 8 y z. Differentiating its convergent power series for each fixed y gives all three limits. Similarly v=x^-3+O(x^-5), v'=-3x^-4+O(x^-6), v''=12x^-5+O(x^-7). The first of the three kernel limits is dominated on 0<=y<=x/2 by A y via section 2. With g=x^4 F on [R,infinity), the equation for x>=2R becomes

    g(x)+integral_{x/2}^infinity (x/y)^4 T(x,y) g(y)dy
       = x^4 v(x)/S(x) - (x^4/(8 S(x))) integral_0^{x/2} K(x,y)F(y)dy.

Its right side tends by dominated convergence to 1-8m. By the localized row comparison, replacing the integral on the left by C_R g introduces o(1). The inverse property in section 2 now yields

    g(x)->(1-8m)/2=2C_s-1/2=alpha.

The strict sign and bounds on alpha follow from section 1.

## 4. First derivative tail

The derivative is legitimate under the integral: K is continuous, piecewise smooth, with bounded first derivatives on compacts; for x in a fixed compact and y large the differentiated kernel is O((1+y)^-2). Its single diagonal kink causes no delta in the first derivative. These estimates also follow directly from the kernel formula. Let l=x/2 and D=partial_x+partial_y. Off the diagonal,

    DK=2 W((x-y)/2)-|x-y| W'((x+y)/2).

Since D follows the diagonal, this identity holds distributionally as well. Split the already differentiated integral at l and integrate -K_y F by parts on [l,infinity), using K continuous at y=x, F C^1, and the vanishing boundary at infinity. This gives exactly

    S F'+(1/8) integral_l^infinity K F'
       = v'-S' F-(1/8)[integral_0^l K_x F
                         + K(x,l)F(l)+integral_l^infinity DK F].

The far integral is O(x^-4) by section 2 and absolute first moment, and K(x,l)F(l)=O(x^-6). The last integral is O(x^-4), since on y>=l, |F(y)|<=O(x^-4), the first W term has bounded row integral, and the second has integral O(x^-2). The other terms on the right are O(x^-4). Divide by S. For x>=R, transfer the part of the integral with l<=y<R to the forcing (it occurs only when x<2R, is bounded, and does not change the stated order). The resulting equation for F' is I+U_{R,0} with forcing O((1+x)^-5). Repeat weighted inversion with p=5, then unweighted uniqueness, to obtain F'=O((1+x)^-5).

Dominated convergence using section 2 gives

    x^4 integral_0^l K_x F -> -192 m,
    x^4 integral_l^infinity DK F -> 8 alpha.

For the latter, put u=y-x in the first term; x^4 F(x+u) tends to alpha for fixed u and is uniformly bounded on u>=-x/2. The integrable kernel 2W(u/2) has integral 8 on R. The second DK term is O(x^-6) after integration against F, as above. Also S'->1. Multiplying the divided equation by x^5, its forcing tends to

    -3-alpha+24 m-alpha = -8 alpha,

using 1-8m=2alpha. Replacing the localized weighted operator by C_R produces o(1). The inverse property yields x^5 F'->-4alpha.

## 5. Second derivative tail and eventual strict density increase

First F is C^2 on (0,infinity). Indeed K_x has a single jump of size -2W(x) at x=y (from -|x-y| W((x+y)/2)). Its distributional x derivative is the ordinary off-diagonal K_xx plus the delta -2W(x) at y=x. The integral against continuous F is continuous in x, by dominated convergence on the two split intervals plus the continuous delta contribution; on fixed compact x intervals ordinary derivatives at large y have polynomial decay. Thus the original equation gives F C^2. Moreover F'' is bounded on [1,infinity): the ordinary K_xx integral on y<=x/2 is O(x^-5) by section 2; on x/2<=y<=2x its absolute value is bounded by O(x^-4) times the row integrals of |W'((x-y)/2)|+(x+y)|W''((x-y)/2)|/4 and the reflected derivatives, hence O(x^-3); on y>2x the derivatives are O((1+y)^-4) and F=O(y^-4); the delta term is -2W(x)F(x)=O(x^-7). Differentiate S F=v-(1/8) integral K F twice, using the bounds on F,F',v'', S',S'', to get F''=O(x^-4).

To improve this, again split the differentiated integral at l=x/2. Distributionally K_xx=K_yy-2(DK)_y+D^2K, and

    D^2K=-|x-y| W''((x+y)/2).

Integrate by parts twice on [l,infinity); since l<x, the boundary is off the diagonal, while the internal delta is correctly included in K_yy. The boundary at infinity vanishes by the estimates already proved. Thus

    S F''+(1/8) integral_l^infinity K F''
      = v''-2 S' F'-S'' F
        -(1/8)[ integral_0^l K_xx F
                +(2 DK-K_y)(x,l)F(l)+K(x,l)F'(l)
                +2 integral_l^infinity DK F'
                +integral_l^infinity D^2K F ].

The far term is O(x^-5) by section 2. At l=x/2, DK and K_y are O(x^-3) and K=O(x^-2), making both boundary contributions O(x^-7). The DK term with F' is O(x^-5), by the same bound as before. D^2K has absolute row integral O(x^-3) on y>=l, so its contribution against F is O(x^-7). The remaining terms are O(x^-5). Divide by S and use I+U_{R,6}, then I+U_{R,0} uniqueness, to obtain F''=O(x^-6). The same harmless transfer on [R,2R] is valid as F'' is bounded on compact subintervals of (0,infinity).

The limits of the forcing after multiplication by x^6 are now explicit. Section 3 and dominated convergence give x^5 integral_0^l K_xx F ->768 m. As in section 4, x^5 integral_l^infinity DK F' ->8(-4alpha)=-32alpha. All boundary and D^2 terms vanish at this scale, as does x^5 S'' F. The forcing limit is therefore

    12+8alpha-96m+8alpha = 40alpha.

Localized row comparison and inversion give x^6 F''->20alpha. This proves strict eventual increase of p_s, as well as the other conclusions. All asymptotic statements concern the signed limiting half-line problem with its established normalization; interchanging x->infinity and a->infinity would require additional uniform estimates, not supplied here.

## Scope, evidence and next obligation

The new contribution is a Gaussian rank-one factorization, a sharp leading signed tail law including the first two derivatives, and a sign determination by an elementary rigorous energy upper bound. It is analytic conditional on the preceding half-line theorem; no approximation, computational completeness claim, independent review, formalization, or external priority claim is used. It neither recounts the fixed-ratio Finch original nor resolves the full finite-aspect sign topology. The remaining limiting sign/critical-point classification is now a compact-interval problem in principle, with an explicit tail asymptotic (but no numerical onset bound). A next step is a quantitative weighted tail onset bound together with an independently reproducible compact interval certificate or a stronger analytic variation-diminishing theorem. Request independent review of the factorization, weighted averaging inverse, moment identity, and derivative bootstraps.
