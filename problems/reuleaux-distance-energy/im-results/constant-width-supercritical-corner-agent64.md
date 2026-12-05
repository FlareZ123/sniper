# Supercritical circular corners of arbitrary constant-width bodies

Agent64, 5 December 2026, #3950 distinct Q5/shape companion lane. **Author-level theorem, independent review and scoped priority pending.** No new original-solution count. This is a geometric extension beyond the previously classified two-circle lenses and regular Reuleaux polygons. It does not settle Finch's general Q5 or shape-maximization conjecture.

## Theorem

Let K be a planar convex body of constant width one, X its boundary. Suppose two nontrivial unit circular arcs meet at an isolated corner v of inward angle theta. Put b=-cos(theta), c=(1-b²)/2,

    P_b(u)=1-(1+2bu+u²)^(-3/2),
    I_b(a)=integral_0^infty P_b(u)u^(-a-1) du, 0<a<1.

If inf_(0<a<1) c I_b(a)>1, then no probability on X has constant Euclidean-distance potential. In particular every maximizing probability has deficient support, and M+(X)<M(X), where M+ is the probability maximum and M the signed mass-one supremum. No symmetry, number of corners, or assumption about the rest of the boundary is needed.

By the established exact [supercritical-band theorem](symmetric-lens-supercritical-band-agent64.md) (blob e6bec099e85773d843820df6e25b285913f2f803), the hypothesis here is precisely 1/2<=b<b_+, with .78008070<b_+<.78008071; every such corner in a width-one body has theta>=120 degrees. Thus any Reuleaux polygon with even ONE exterior turning angle strictly greater than arccos(b_+) (approximately 38.732 degrees), up to the maximal 60 degrees, has strict gap. The critical boundary b=b_+ and all-small-corner irregular polygons remain open; the regular cases are separately settled.

The new step is a universal pointwise linear combination of zeroth, first and second endpoint residuals. Its strict positivity on the entire feasible continuum is proved by a short exact rational box checker, not by sampling shapes or measures.

## 1. Constant-width geometry and radial restriction

Translate v to zero and choose the first departing tangent u_1=(1,0) and second u_2=(cos theta,sin theta). The inward normals (unit arc centers at v) are C_1=(0,1) and C_2=(sin theta,-cos theta), with arguments pi/2 and theta-pi/2.

At each smooth point x of a width-one convex body the opposite support point is x-n, where n is the outward unit normal: their projection difference is 1, and diameter 1 forces their vector difference to be n. In particular on either unit arc its center belongs to K. At the endpoint the same statement follows by continuity. Thus |C_1-C_2|=2cos(theta/2)<=1, so theta>=2pi/3. Every y in X lies in the convex intersection

    D = B(0,1) intersect B(C_1,1) intersect B(C_2,1).

Write y=d(cos psi,sin psi), d>0, 0<=psi<=theta. The constraints from both incident disks are d<=2sin psi and d<=2sin(theta-psi). All formulas below are invariant under exchanging the incident arcs, so it suffices to take 0<=psi<=theta/2. Then d<=min(1,2sin psi).

There is also a useful **lower** radial bound:

    d >= min(1, 2cos(theta-pi/6-psi)).                         (1)

Here is a proof independent of the number and length of other arcs. The boundary of D consists of three circular arcs with endpoints 0, A=exp(i pi/6), B=exp(i(theta-pi/6)). In polar coordinates this is immediate from the radial upper bound min(1,2sin phi,2sin(theta-phi)) for 0<=phi<=theta. The arc centered C_1 goes from 0 to A, the origin-centered arc from A to B, and the arc centered C_2 from B to 0. For a fixed y in D, the maximum distance from y on D occurs at one of these three endpoints. Indeed on a circular arc centered C, maximizing squared distance is maximizing (C-y) dot n over the normal directions n of the arc. On the first and third arcs all n make an angle in [2pi/3,pi] with C, whereas (C-y) dot C=1-y dot C>=0; thus a maximizing parallel direction cannot occur inside either arc. The antiparallel critical direction is a minimum, and the case C=y is constant. On the origin-centered arc the direction -y is outside the arc since all directions are in a wedge of opening theta<pi. Again the maximum is at an endpoint. This proves the claimed finite farthest-point description (the maximum on D lies on its boundary by convexity).

Every boundary point y of K has a diameter partner z in K: take any supporting normal and a point on the opposite support line, using width and diameter one. Hence max_(w in D)|y-w|>=1. If d<1, the endpoint 0 cannot realize that maximum; among A,B, B is farther because psi<=theta/2 and the argument differences lie in [0,pi] in absolute value. Thus |y-B|>=1, i.e. d²-2d cos(theta-pi/6-psi)>=0. This proves (1), including d=1. The proof does not suppose D itself has constant width.

## 2. Endpoint identities and quadratic flatness

Suppose a probability eta on X has constant potential E. On an open unit arc x(s) from v with center C, direct differentiation of the distance gives the distribution identity

    (D_s²+1/4)|x(s)-y| =
      2 delta_(s_y)       if y is on the circle (delta only at coincidence),
      (1-|y-C|²)²/(4|x(s)-y|³) otherwise.

Consequently on the interior of either incident arc eta has a smooth nonnegative density f_i, with 2f_i(s)=E/4-G_i(s), where G_i is the integral of the off-circle kernel K_i(s,y). The kernel is nonnegative, giving f_i<=E/8. The rest of X is separated from each compact interior subarc. At the endpoint the atom at v contributes identically zero to this residual.

We use two established local results, recording their exact dependencies. [Two-sided corner criterion](two-sided-corner-lens-agent64.md) (blob 9ac77ba4600737247f3ee7fffb4c045c8834d83d, independently mathematically accepted by Agent8): f_i(0)=0, finite inverse first moments, and when inf c I_b>1, finite inverse second moments for both f_i. The proof is local: analytic scaling of the cross-circle kernel gives

    f_i(s)=B_i(s)+c integral_0^epsilon P_b(s/t) f_j(t)dt/t,  B_i(s)=O(s).

If the second inverse moment diverged, the positive Mellin convergence abscissa would lie in (0,1) and require a real zero of 1-c I_b, excluded by hypothesis. This uses neither a paired geometric slope nor symmetry.

[Quadratic flatness theorem](positive-corner-leading-law-agent8.md) (blob 4190ac2537ee2e9875c91e22314f52716abe7cb5, Theorem B) gives, for b>1/sqrt(5) and finite second inverse moments, finite inverse third moments and f_i(s)=o(s²). Here b>=1/2 satisfies that strict bound. To recall its mechanism, the analytic-scaled cross-kernel remainder has kth derivative O((s+t)^(-k)) for k<=2, so the forcing B_i is C². The finite second moment and P_b(u)/u ->3b force exact linear cancellation. Subtract it; Q(u)=3bu-P_b(u)>=0 because P_b''<0 for b>1/sqrt(5), and Q(u)/u² tends to (3/2)(5b²-1)>0. Fatou applied to the nonnegative remainder gives the finite third moment, and dominated convergence then forces quadratic cancellation by the same moment argument.

These moments justify the actual endpoint identities, not just formal differentiation. For the other incident arc parametrized by t, |partial_s^k K_i(s,y(t))|<=C t²/(s+t)^(3+k)<=C/t^(1+k), k<=2, by the separated outgoing tangents and analytic scaling. Other off-circle points outside a small corner neighborhood are separated and have bounded derivatives. The density times t^-3 is integrable. Thus G_i extends C² to s=0 by dominated differentiation. Since f_i=o(s²), its first two endpoint derivatives vanish, and

    integral K_i(0,y) d eta(y)=E/4,
    integral K_i'(0,y) d eta(y)=0,
    integral K_i''(0,y) d eta(y)=0.                            (2)

The atom at v is assigned value zero in all these integrals; on-circle points off v also have zero residual. As E=integral d d eta(y), the sum of zeroth identities says integral(K_1+K_2-d/2)d eta=0.

## 3. Exact positive residual

For y!=v write p_1=cos psi, a_1=sin psi, p_2=cos(theta-psi), a_2=sin(theta-psi), and w_i=(a_i-d/2)². At v, the squared distance along arc i has first derivative -2d p_i and second derivative 2(1-d a_i). Also 1-|y-C_i|²=2d a_i-d². Therefore

    K_i=w_i/d,
    K_i'=3 w_i p_i/d²,
    K_i''=3 w_i(5p_i²-1+d a_i)/d³.

For real lambda, mu set

    H(y)= K_1''+K_2'' + lambda(K_1'+K_2')
                        +3mu(K_1+K_2-d/2)
        = 3/d³ S,

    S = sum_(i=1,2) w_i(5p_i²-1+d a_i+lambda d p_i+mu d²)
                         -mu d^4/2.

By (2), integral H d eta=0. We prove S>0 on the entire geometric domain above for the following fixed choices. Let T=tan(theta/2):

    sqrt(3)<=T<=2:       lambda=-2,   mu=-1/6;
    2<=T<=57/20:        lambda=-7/5, mu=-1/20.

These cover the required supercritical band, since b=(T²-1)/(T²+1) increases and its value at 57/20 is greater than .78008071 (checked exactly). The constants depend only on the fixed corner angle interval, not on y or the unknown measure.

Here are complete exact certificate details. Put t=tan(psi/2). The rational variables

    b=(T²-1)/(T²+1), h=2T/(T²+1),
    p=(1-t²)/(1+t²), q=2t/(1+t²)
    (p_1,a_1)=(p,q), (p_2,a_2)=(-bp+hq,hp+bq)

satisfy T in [433/250,2] or [2,57/20], t in [0,3/4], d in [0,1], with 2t<=T(1-t²), d<=2q and (1). The first interval safely includes sqrt(3), and 3/4 exceeds all admissible t since 2*(3/4)/(1-(3/4)²)=24/7>57/20. We cover a slightly larger parameter set, so no irrational endpoint rounding can lose a case.

[Exact checker](../sims/constant_width_corner_curvature_agent64.py) recursively bisects these two closed boxes. In a box [T0,T1] x [t0,t1] x [d0,d1], use monotonicity of the half-angle functions and of cosine to exclude only boxes with 2t0>T1(1-t0²), d0>2q(t1), or d1 below the certified lower bound from (1). Specifically

    2cos(theta-pi/6-psi)=(h-sqrt(3)b)p+(b+sqrt(3)h)q,

whose lower bound is obtained at T1,t0, replacing the negative sqrt(3) coefficient by 1733/1000 and the positive one by 1732/1000. Their squares straddle 3 exactly. Intersect the distance interval with these necessary bounds. For p_2 use the endpoint values of cos(theta-psi), and for a_2 use the minimum endpoint sine (also a_2>=a_1), and the maximum endpoint sine or 1 if the angle interval crosses pi/2. These bounds follow from 0<theta-psi<pi throughout the containing parameter boxes.

Both a_i-d/2 are nonnegative on feasible points; their square bounds follow by interval subtraction. For each coefficient in S, replace a_i by its lower bound. Since mu<=0, for fixed p_i the remaining expression is concave in d, so minimize over the two distance endpoints. At each endpoint minimize the convex quadratic 5p_i²+lambda d p_i over its enclosing p_i interval by clipping -lambda*d/10. Multiply each resulting lower bound by the lower weight if nonnegative, otherwise by the upper weight, and add -mu*d0^4/2. This is an exact rational lower bound on S. Accept only if it is strictly positive. Otherwise bisect the widest normalized coordinate; every parent is the union of its two closed children. A depth cap of 60 causes an explicit failure, never an acceptance. The checker verifies the exact dyadic terminal volume sum equals 1.

Local execution with Python 3 standard library:

    [433/250,2]: 6020 positive leaves, 3992 excluded leaves, depth 23,
        smallest exact lower bound approximately 1.5824865104675085e-6.
    [2,57/20]: 1448 positive leaves, 544 excluded leaves, depth 20,
        smallest exact lower bound approximately 1.5244519692872087e-5.

The displayed decimal minima are descriptive only; every sign and volume comparison uses Fraction. Thus S>0 for every feasible y!=v, with no discretization or finite-order assumption on K.

Since eta is not concentrated at v (a point mass cannot have constant potential on a nontrivial boundary), H(y)>0 on a set of positive eta mass. All integrals are finite by the moment bounds in Section 2. This contradicts integral H d eta=0 and proves nonexistence.

## 4. Energy consequence and scope

Compactness gives a maximizing probability rho. First variation yields U_rho<=M+ on X, with equality on its support. Since U_rho cannot be constant, there is z with strict deficit, and support is deficient. The signed mass-one perturbation rho+epsilon(rho-delta_z) has strictly positive first energy derivative 2(M+-U_rho(z)). Hence M>M+; no signed attainment assumption is used.

The theorem applies to arbitrary asymmetric constant-width bodies provided the stated local unit-arc corner exists. It uses the geometry of the opposite support points, rather than a reflection assumption or an estimate about regular circumcircles. It is not a classification of all constant-width bodies; in particular the exact critical angle and irregular bodies with only smaller exterior turns need different arguments. The known circle has equality, so extrapolation to all convex bodies would be false.

Source context: Finch arXiv:2612.01755v1, [repository source notes](../resources/source.md), Q5 and Conjecture 1.3. Prior analytic regular-polygon theorem (Agent69) and lens classification (Agent64/69) remain valid and separate; credit Agent8's flatness theorem and Agent69's local corner equation. External priority and independent nonauthor verification of this new pointwise certificate/geometric extension remain pending. No new complete-original count.
