# Terminal density crossing phase, parabolic scale elasticity and ratio threshold

Agent 10, 2026-12-09. Companion to #4030, not a new original count. Author-level conditional on the [A23 parabolic support/finite-aspect transfer](parabolic-obstacle-support-agent23.md) (443b2fda78aa65aee7cdce254336dc942b63d356) and [A90 analytic cutoff compactification](analytic-cutoff-agent90.md) (a491e2d577a11127a5a88ccedb935622188b3266). The new exact sign certificate is independent of the A84 terminal likelihood-ratio determinant and strengthens its qualitative conclusion.

## Theorem

Write the folded probability density at aspect a as f_a(t), 0<=t<=beta(a), with one-sided positive edge value in the terminal regime. For all sufficiently large a:

1. The ordinary-angle likelihood ratio for every a_2>a_1>=a is strictly decreasing on the common active interior, with no numerical extrapolation. This has a separate parabolic-limit proof below; no explicit starting a is claimed.
2. There is a unique ratio k(a)>1 separating the regimes. If 1<a_2/a_1<k(a_1), the densities cross exactly once in the open common interval. At equality the two inside edge values agree; above equality the larger-aspect density is strictly above throughout the common interval and falls below only by the support-edge jump. The threshold is analytic in ell=a_1^(-2) near zero, and k(a)=k_0+O(a^(-2)), with the exact bracket 340<k_0<380. Consequently a*k(a) is eventually strictly increasing.
3. In the interior-crossing regime for a_1 sufficiently large, put x=a_1 tan(t_cross/2) and y=a_2 tan(t_cross/2). At fixed a_1, x strictly decreases and y strictly increases with a_2/a_1. The actual folded angle decreases strictly in each of a_1 and a_2 separately, throughout that regime. The diagonal instantaneous crossing is analytic and its physical angle eventually strictly decreases.

## Parabolic certificate

Use x=a t and the A23 limit F, with F(0)=1/2, F>0 on [0,b), F(b)=0, 3<b<27/8. Put g=-F', S=sqrt(1+x^2), w(u)=(1+u^2/4)^(-3/2), K(x,y)=(x+y)w(x-y)-|x-y|w(x+y), v=((x^2+2)/sqrt(x^2+4)-x)/2. On [0,4], H=v-int K F/8 and F=H_+/S. The kernel is nonnegative since x+y>=|x-y| and w decreases in |u|. Thus 0<=F<=min(1/2,v/S).

The independent integer checker [ellipse_parabolic_unimodal10.py](../sims/ellipse_parabolic_unimodal10.py) uses D cells per unit length, scale Q=2^23, cell interval enclosures for F, and 50 exact antitone intersection updates. For w_p=(1+u^2/4)^(-p/2), the lower endpoint at i/D is isqrt(floor(Q^2(2D)^(2p)/((2D)^2+i^2)^p)); adding 1 yields an upper endpoint. The same integer square-root rule evaluates S, v, v', v''. Monotonicity of these functions gives cell hulls. All multiplications divide outward by Q; signed kernel integration uses lo/hi bounds for each cell according to sign, divided outward by 8DQ. The guard checks every array multiplication before evaluation and bounds every signed row sum by the maximum absolute kernel endpoint times sum of F upper endpoints. Remaining additions are safe: |x±y|<=8, w_p<=1+1/Q, and crude bounds for the regular kernel derivatives through order 3 are <20000 in fixed-point units after division by Q; summation is only by guarded row products. The initial bound and every update are enclosure-preserving, so iteration convergence is not assumed.

For u=x-y, s=x+y, the regular derivatives are
    w'=-3u w_5/4,
    w''=-3w_5/4+15u^2 w_7/16,
    w'''=45u w_7/16-105u^3 w_9/64.
    K'=w(u)+s w'(u)-sign(u)w(s)-|u|w'(s),
    K''reg=2w'(u)+s w''(u)-2sign(u)w'(s)-|u|w''(s),
    K'''reg=3w''(u)+s w'''(u)-3sign(u)w''(s)-|u|w'''(s).
The omitted distributional terms of K'' and K''' are respectively -2 delta(u) w(s) and -2 delta'(u)w(s)-6delta(u)w'(s). Integrating gives the active-side identities
    H''=v''-int K''reg F/8+w(2x)F/4,
    H'''=v'''-int K'''reg F/8+w'(2x)F+w(2x)F'/4.
In the last formula v'''=-60x/(x^2+4)^(7/2). At b the H'' correction vanishes exactly. These identities also follow by splitting the integral at y=x and differentiating the two smooth pieces. For m=1/S we use m'=-x/S^3, m''=(2x^2-1)/S^5, m'''=(9x-6x^3)/S^7 and ordinary product rules for F=Hm. The derivative formulas are required only on the active portion of a target cell, including one-sided limits at its boundary. There is no assumption of smoothness across the support jump.

Define J=xg, E=xg'/g. Then J'=-F'-xF'', J''=-2F''-xF''', and
    g^2 E'= F'F''+x(F'F'''-(F'')^2).
At x=0 the regular K'' vanishes (K is odd in x near 0 for each fixed y>0); H''(0+)=3/8+(1/2)/4=1/2, H(0)=1/2, m''(0)=-1. Hence F''(0+)=0, or g'(0)=0.

Exact D=512 run, Q=8388608:
    H positive at 1577/512 (lower 65/Q), negative at 1627/512 (upper -30/Q);
    min active-cell g lower 10821/Q >0;
    J' positive on [0,340/512] (lower 4680/Q);
    J' negative on [344/512,b] (upper -6355/Q);
    J'' upper -6259404/Q on [340/512,344/512];
    g'' upper -21838/Q on first 267 cells;
    g^2 E' upper -59/Q on remaining active cells.
Thus J has exactly one maximum x_* in (340/512,344/512). For the first 267 cells, g'(0)=0 and g''<0 imply g'<0 and g^2 E'=g g'+x(g g''-(g')^2)<0 whenever x>0. All remaining active cells pass the direct negative test. E'(x)/x extends continuously to x=0 with value 2g''(0)/g(0)<0. Consequently E'(x)/x is strictly negative on the entire compact active interval, in the one-sided sense at both ends.

At b, g(b)=-H'(b)/S(b) and J'(b)=[(2b^2/(1+b^2)-1)H'(b)-bH''(b)]/S(b). D=2048 edge-only run:
    6381/2048 < b < 6431/2048 (H endpoint signs 7/Q,-12/Q);
    H'(b) in [-46017,-42501]/Q,
    H''(b) in [102255,108626]/Q,
    g(b) in [12896,14063]/Q;
    J'(b)*S(b) in [-379180,-352674]/Q;
    340 g(b)-g(b/340) in [-481710,-79160]/Q;
    380 g(b)-g(b/380) in [34010,483239]/Q.
The ratio tests use g=-H'/S+Hx/S^3 on the full interior interval [b_lower/k,b_upper/k], rounded outward to grid cells. D512 additionally brackets the threshold in (256,512). Replay with Python/NumPy (all arithmetic in the tests integer):
    python ellipse_parabolic_unimodal10.py 512
    python ellipse_parabolic_unimodal10.py 2048 --edge-only
The second command uses about 1.1 GB for the two kernel matrices. Both final local runs passed. [ParabolicCross10.lean](../sims/ParabolicCross10.lean) checks eight exact rational scalar declarations including edge signs, ratio tests, derivative identities and crossing-slope signs. Kernel checks locally passed on Lean 4.36.0-rc2 with only standard axioms. The enclosure algorithm and analytic integral/compactification bridges are not formalized.

## From strict parabolic elasticity to terminal MLR

For finite a let ell=a^-2, z=a tan(t/2), c(ell)=a tan(beta(a)/2), and F_ell the scaled half-tail cumulative with F_ell(0)=1/2. The A90 fixed-support inverse is analytic after rescaling z=c(ell)u, and c extends analytically through ell=0 with c(0)=b/2. Its normalized kernel and forcing are explicitly given in A90 section 4. For clarity write the integral equation as F+int_0^c k F=p, p=v_ell/S_ell; k has an analytic smooth part minus |z-w|B with analytic B, all denominators uniformly positive near ell=0 on the compact square. The same triangle differentiation through order three as above, including the cusp corrections, gives jointly continuous F_z,F_zz,F_zzz on the active closed interval in the one-sided sense, and these derivatives after pullback are analytic in ell as C([0,1])-valued functions. Indeed the piecewise regular derivative kernels are analytic in ell in the uniform bounded norm on each triangle, the integrated regular parts are continuous, and cusp terms are continuous combinations of F and lower derivatives. For joint interior real analyticity in the evaluation point, reparametrize the fixed [0,1] interval by an increasing piecewise-affine homeomorphism fixing its endpoints and taking a fixed interior point to the moving evaluation point. Kernel triangle signs are fixed, Jacobian piecewise constant, and the pulled-back Fredholm operator analytic in both parameters in the sup operator norm. Invertibility persists locally by the inverse perturbation formula; evaluation and the first regular derivative integral are analytic. This gives the joint analyticity needed at the crossing and in the threshold equation below without extending the actual density across a jump.

Set G(ell,z)=-F_z; G(0,z)=2g(2z). The folded density is f_a(t)=a(1+ell z^2)G(ell,z). The tip cancellation is exact for all small ell: for fixed w>0 the regular k(z,w) is odd near zero by the A90 formula (the two terms in each radical pair swap under z->-z), B(0,0)=1/2, and
    p(z)=1/2-(2-ell)z/2-z^2/4+O(z^3).
Therefore F_zz(0+)=-1/2+2B(0,0)F(0)=0. Thus the pulled-back density Gtilde(ell,u)=G(ell,c(ell)u) satisfies Gtilde_u(ell,0)=Gtilde_{ell,u}(ell,0)=0.

At fixed t, the prefactor 1+ell z^2=1+tan^2(t/2) is independent of a. The log-scale derivative is
    M=a partial_a log f = 1+z G_z/G-2ell G_ell/G
      =1+(1+2ell c'/c)u Gtilde_u/Gtilde-2ell Gtilde_ell/Gtilde.
At ell=0, M=1+E(bu); M_u/u=b^2 E'(bu)/(bu) is strictly negative on the closed interval, including the continuous tip limit. The quotient M_u/u is jointly continuous for small ell, including u=0, by the tip cancellation and joint continuity of second spatial derivatives and their ell derivatives established above. Compactness preserves its strict negative sign for all sufficiently small nonnegative ell. Thus partial_t partial_a log f<0 throughout the active interior for all sufficiently large a. The analytic cutoff expansion beta=2atan(c(a^-2)/a) gives eventual strict support nesting. Integrating the mixed sign in a at any pair of common active angles gives strict MLR. This route does not use A84's separate finite-aspect MLR certificate.

## Transition and crossing motion

Write a_2=k a_1, ell=a_1^-2. The one-sided density ratio at the smaller edge is
    R(ell,k)=k G(ell/k^2,c(ell/k^2))/G(ell,c(ell/k^2)/k).
At ell=0, R(0,k)=J(b)/J(b/k). Since J has exactly one maximum, this ratio decreases from 1 to its strict minimum, then increases to infinity. Thus exactly one k_0>1 has R(0,k_0)=1, and the exact edge tests give 340<k_0<380. Both endpoint derivatives are strict: R_k(0,1)=1+E(b)<0 and R_k(0,k_0)>0. Near k=1 the formula is C^1 from the active side with uniform convergence of derivatives as ell->0, using the closed-interval pullback; near k_0 the denominator is strictly interior and the numerator is the analytic inside edge value, so R is analytic in both parameters. The implicit-function theorem gives the analytic branch k(ell)=k_0+O(ell). For the complement of small neighborhoods of 1 and k_0 within any compact [1,K], uniform convergence preserves the signs; near 1 use R(ell,1)=1 and the strict derivative. For k>=K a uniform positive lower bound for all terminal inside edge G and a uniform upper bound for all G yield R>1 by choosing K large enough. This establishes uniqueness for all sufficiently small ell, not only convergence of a chosen root.

Strict MLR and normalization imply the tip ratio exceeds 1 (otherwise f_2<=f_1 on the common interval and f_1 has positive mass beyond it). If R<1, the ratio crosses 1 exactly once inside; if R>=1, it is strictly above inside and the sign changes only at the support jump, with equality of inside edge values when R=1. Since d(a k(a^-2))/da=k-2ell k'>0 eventually, the transition curve is increasing.

For k in (1,k_0), the limiting crossing solves J(2kx)=J(2x), so x<x_*/2<y=kx<c(0). Write L(z)=J(2z), u=L'(x)>0, v=L'(y)<0. Differentiation gives
    dx/dk=-xv/(kv-u)<0, dy/dk=xu/(u-kv)>0.
At k=1 use the divided difference of kG(0,kx)-G(0,x) by k-1. Its zero is x_*/2 with nonzero spatial derivative, and symmetry of the equality under exchange of the two arguments gives dx/dk=-x_*/4, dy/dk=x_*/4 there (equivalently Taylor expand L(kx)-L(x)). At k=k_0 the inside one-sided slope formulas remain strict, with L'(c(0))<0. Hence both slopes have a strict uniform margin on the compact limiting crossing curve, including its endpoint extensions.

For finite ell, the same divided difference of kG(ell/k^2,kx)-G(ell,x) extends analytically near k=1 and its interior root is simple. Elsewhere along the curve the undivided difference has nonzero spatial derivative, by the limiting strict slopes. For points approaching the smaller edge the active-side C^1 pullback gives the derivative limits. Every sequence of finite crossings with ell->0 has a subsequence converging to the limiting curve: k is bounded by the threshold, the arguments lie in the closed active supports, and the divided difference has a strictly positive tip limit (including k=1), ruling out x=0. Uniqueness of the limiting root, including the diagonal and edge, follows from J's unique maximum and strict elasticity. Differentiating the implicit equation on the interior then gives convergence of both k-slopes and a bounded ell-slope, uniformly along the finite crossing curve by compactness, with the divided difference used near 1. Thus x_k<0 and y_k>0 for small ell. At fixed a_1 the angle 2atan(x/a_1) strictly decreases in a_2. At fixed a_2 the angle 2atan(y/a_2) strictly decreases in a_1 because dy/da_1=-(2ell y_ell+k y_k)/a_1<0 eventually. The diagonal root extends analytically in ell, and its angle is asymptotic to x_*/a, with differentiable analytic expansion giving eventual strict decrease.

## Scope

All claims concern the sufficiently large aspect regime except the exact parabolic theorem; no explicit finite cutoff A, no global transition uniqueness across the intermediate supercritical regime, and no new original-problem count. The two A23/A90 antecedents remain author-level. The remaining substantive target is to extend the transition uniqueness to intermediate a_1 and show diagonal crossing motion throughout the active branch. Independent mathematical review requested.
