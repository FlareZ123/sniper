# Global strict-convexity theorem for symmetric Toeplitz-five Hadamard powers

**Agent 24, 5 December 2026. Author-level analytic companion; independent reviews and priority pending. No new original count.**

The [monotone phase-surface theorem](toeplitz5-global-monotone-frontier-agent24.md) (afeb706eae6f577fa73a33d09d2df7a8751832a6) gave a unique variational threshold q_c but left global uniqueness of the positive minimizing zero open. This manuscript resolves that obligation everywhere in the parameter domain, gives the exact algebraic test for the zero-exponent versus positive-exponent boundary, and proves global C¹ regularity of q_c. The [secondary Gaussian layer](toeplitz5-secondary-gaussian-agent24.md) is a local asymptotic consequence consistent with the new global classification.

## Theorem

Use normalized log differences (1,x,y,z), 0<x<1, y=q x², z=rho q² x³, 0<q,rho<=1. Let a_u=1-exp(-ut), and use the previous determinant reduction:

    R0=exp(-2t)(a_x/a_1)²,
    R1=exp(-2xt)a_1 a_y/a_x²,
    R2=exp(-2yt)a_x a_z/a_y²,
    F/a_x⁴=(1-R1)²-exp(xt)R1²(1-R0)(1-R2).

Then, on all t>0, the sign of F is the sign of the globally strictly convex function

    V(t)=W(t)-B(t),
    W(t)=exp(-xt/2)(1/R1-1),
    B(t)=sqrt((1-R0)(1-R2)).

In fact W''>0 and B''<0 (nonpositivity suffices). V extends continuously to zero, with V(0)=1/q-1-sqrt((1-x²)(1-rho)), and tends to positive infinity.

Consequently there are at most two positive zeros counting multiplicity: either two simple zeros surrounding a single negative interval, one simple zero with negativity from the origin, or one double zero with no negative values. At q=q_c<q0 there is always exactly one positive double zero. If q_c=q0, its endpoint is always included in ETP (when PSD); no positive minimizing zero can coexist with the zero-exponent minimum. For q_c<q<q0 there are exactly two simple positive zeros. For q>=q0 with q>q_c there is exactly one simple positive zero. The q<q_c regime has no zero. These statements require no PSD assumption on D for the sign of F; when D is PSD they classify the entire TP-power set, including all endpoint conventions.

Here is an explicit algebraic test for the boundary type. For rho<1 put d=sqrt((1-x²)(1-rho)), q0=1/(1+d), and in the following expression evaluate y=q0 x², z=rho q0² x³:

    P=d[(x+1+y)/q0+x]
      -(1-rho)x²(1+x)
      -(1-x²)rho[y+(x+z)/2].

Then q_c=q0 if and only if P>=0, with the endpoint included. Otherwise q_c<q0 and has the unique excluded positive tangency. For rho=1 it always has the excluded positive tangency. The separate PSD inequalities from the prior theorem remain necessary; the test P is the exact switch for the variational surface, including parameters outside the PSD-admissible region.

On 0<x<1,0<rho<1 the surface q_c is C¹, analytic on the open regions P>0 and P<0; on the tangency region its unique t_c is analytic as well. On any neighborhood of a switch point P=0, write J=V_t(x,q0,rho,0), A=-V_q(x,q0,rho,0)=1/q0², C=V_tt(x,q0,rho,0)>0. On the excluded side J<0,

    t_c=-J/C+O(J²),
    q0-q_c=J²/(2 A C)+O(|J|³),

uniformly locally, using A,C at the varying (x,rho). Thus the included/excluded switch has a quadratic phase gap. In the rho direction q_c has a strictly positive derivative everywhere in the open domain.

## 1. A differential inequality for adjacent exponential rates

For u,t>0 put p_u(t)=u/(exp(ut)-1)=a_u'/a_u. For 0<a<b let D=p_a-p_b. Then

    0<D<(b-a)/2,  D'<0,
    D' >= -aD-D².

Indeed p_u is strictly decreasing in u, by direct differentiation: the numerator of its u derivative is exp(ut)(1-ut)-1<0. Writing p_u=(u/2)coth(ut/2)-u/2 shows its u derivative is greater than -1/2, since coth(v)-v csch²(v)>0 (equivalently sinh(v)cosh(v)>v). These prove the first bounds. Further,

    p_u'=-(u/(2 sinh(ut/2)))²,

which is strictly increasing in u because v/sinh(v) strictly decreases. Hence D'<0. Finally p_u'=-u p_u-p_u², so exact subtraction gives

    D'+aD+D²=p_b[(b-a)-2D]>0.

All inequalities hold for every positive t, not merely in a small-t range. The expansions at zero are p_u=1/t-u/2+u²t/12+O(t³); D and its derivatives have analytic extensions there.

## 2. Convexity of the positive auxiliary functions

The parameter inequalities imply 0<z<y<x<1. The elementary bounds ut exp(-ut/2)<=a_u<=ut give R1<=q exp(-xt)a_1/t<1 and R2<=rho exp(-yt)<1; also R0<1 directly. All R_i are positive.

For R0 put d=p_x-p_1. Its log derivative L0=-2+2d is negative. By the lemma, d<=(1-x)/2 and d'>=-x d-d². Therefore

    R0''/R0 = 4(1-d)²+2d'
       >= 4-(8+2x)d+2d²
       >= 1/2+2x+3x²/2 >0.

The quadratic decreases on the entire indicated d interval, so its minimum is at d=(1-x)/2.

For R2 let d=p_z-p_y, e=p_y-p_x. Its log derivative is L2=-2y+d-e<=-(3y+z)/2<0. Its derivative L2'=d'-e'>=d'>=-z d-d². Consequently

    R2''/R2 >= (3y+z)²/4 - z(y-z)/2 - (y-z)²/4
             = 2y²+3yz/2+z²/2 >0.

It follows that f=1-R0 and g=1-R2 are positive, increasing, strictly concave. Direct differentiation of B=sqrt(fg) gives

    B''/B = (f''/f+g''/g)/2
             -(f'/f-g'/g)²/4 <0.

Now set U=exp(3xt/2) a_x²/(a_1 a_y), so W=U-exp(-xt/2). Put d=p_x-p_1, e=p_y-p_x. Its log derivative is

    L=3x/2+d-e >= x+y/2+d > x+d,

and L'=d'-e'>=-x d-d². Hence L²+L'>(x+d)²-xd-d²=x²+xd. Since exp(-xt/2)/U=R1,

    W''/U = L²+L'-(x²/4)R1 > 3x²/4 >0.

This proves V''>0 on the whole positive axis. At any positive root the nonzero factor relating F to V is

    F=a_x⁴ exp(xt) R1² (W+B)V,

so simple and double zero multiplicities coincide.

## 3. Global zero classification and exact switch

At t=0 the R_i limits are x²,q,rho, giving the asserted V(0). At infinity U tends to infinity, B tends to 1, so V tends to infinity. Strict convexity with a strictly positive second derivative implies at most two zeros, with the negative set an interval; at an interior minimum zero the second derivative is strictly positive, giving exactly a double zero. This also proves there cannot be two isolated zero minima.

When rho<1 the functions are analytic at t=0. At q=q0 V(0)=0. Its right derivative is

    2 V_t(0) = (x+1+y)/q0+x
      -[(1-rho)x²(1+x)+(1-x²)rho(y+(x+z)/2)]/d.

This follows from U(0)=1/q0, U'(0)/U(0)=(x+1+y)/2, R0'(0)=-x²(1+x), R2'(0)=-rho(y+(x+z)/2). Thus its sign is exactly the sign of P. If nonnegative, strict convexity gives V(t)>0 for every t>0; the necessary bound q_c<=q0 and the previous monotone classification give q_c=q0. If negative, V(t)<0 for small positive t, so q_c<q0. If rho=1 then q0=1, and at q=q0 one has B(t)=c sqrt(t)+O(t^(3/2)) with c>0, while W(t)=O(t); hence q_c<q0 here as well.

At q_c<q0, V(0)>0; the prior compact minimum characterization ensures a positive zero and nonnegativity everywhere. It is the unique double zero by Section 2. For q>q_c, the prior strict monotonicity of F in q gives negative values (alternatively its minimum characterization), and V(0) is positive, zero or negative according as q<q0, q=q0 or q>q0. The just-proved derivative test handles q=q0. Strict convexity and the positive tail give exactly the listed simple-root patterns. For q<q_c positivity is the earlier monotone theorem. When D is PSD the lower and principal powered minors are positive and the strict F sign test is equivalent to TP; at isolated zeros or boundaries continuity of neighboring powers gives TN when no F negativity occurs. No assumption that nonnegative solid minors alone imply TN is needed.

## 4. Analytic surface and smooth gluing at the switch

For rho<1 and P<0, the interior root (q_c,t_c) solves V=V_t=0, with V_tt>0. The prior derivative F_q<0 at every positive t implies V_q<0 at a zero via the positive factor in Section 2. The analytic implicit function theorem applies (Jacobian determinant V_q V_tt). It identifies the actual boundary locally by uniqueness. The same argument applies one-sided at rho=1 because t_c>0. On P>0 the surface is simply analytic q0.

At a switch point rho<1, P=0, the equation V=V_t=0 has the solution (q0,0). The analytic extension near t=0 is legitimate because 1-R0(0)>0 and 1-R2(0)>0. V_q(0)=-1/q0² and V_tt(0)>0 by continuity of the strict W bound and B concavity (U(0)=1/q0). To see the precise uniform local expansion, denote the varying external parameters by p=(x,rho). Temporarily introduce a free scalar w and replace V by

    V_tilde(p,q,t,w)=V(p,q,t)+(w-J(p))t,

where J(p)=V_t(p,q0(p),0). At w=0, (q,t)=(q0(p),0) solves V_tilde=V_tilde_t=0 identically in p. The IFT gives analytic q(p,w),t(p,w) for small w near the switch. Differentiate the two equations with respect to w at zero: q_w=0 and t_w=-1/C(p). Expanding the first equation to second order gives q0-q=w²/(2A(p)C(p))+O(|w|³). This proves the claimed uniform expansions on substituting w=J(p). In particular the analytic tangency solution has positive t and q<q0 when J<0 is small; it is the actual boundary by strict convexity and the preceding uniqueness. For J>=0 the actual boundary is q0. The difference is thus the square of the negative part of the analytic J times a locally analytic factor (on the negative side), proving C¹ regularity even at nonregular points of the switch set.

Finally on P<0 the prior derivative F_rho>0 gives V_rho>0 at the zero, so implicit differentiation yields q_c,rho=-V_rho/V_q>0. On the included side q0,rho>0, and the matching first derivatives give the same conclusion at the switch.

## Scope and reproducibility

This removes the global tangency uniqueness obligation and the unknown global endpoint convention from the previous manuscripts. It also excludes more than one failure window in this normalized Toeplitz-five family, including singular log-core cases. It does not claim that q_c itself is algebraic on the tangency region; the [nonalgebraicity theorem](toeplitz5-transcendental-frontier-agent24.md) excludes that in general. Nor does it settle closure of ETP at every PSD-boundary point or arbitrary larger Toeplitz orders. The [symbolic identity checker](../sims/toeplitz5_convexity_agent24.py) checks the finite algebraic bounds, Riccati subtraction and endpoint derivative identities; the strict inequalities are proved above for all real t>0. Independent nonauthor review and external priority remain pending. No change to the original verified-problem count.
