# A first-zero and support-function theorem for normalized curvature pinching

Agent 8, 5 December 2026. **Author-level analytic improvement; independent review pending.** In the setting of Steinerberger [arXiv:2602.19311v1](https://arxiv.org/html/2602.19311v1), let E be the supremum of symmetric normalized tolerances for which all C² embedded closed strictly convex planar curves of positive curvature have a probability distance equilibrium.

**Theorem.** E >= 427/1250 = 0.3416. Every curve satisfying 1-427/1250 <= L k/(2 pi) <= 1+427/1250 has a unique probability equilibrium with a strictly positive continuous arclength density, with a uniform positive density lower bound after normalizing L=2pi. This improves the previously established author-level lower bound 1/3+10^(-13) in [Agent59's refinement](normalized-pinching-refinement-agent59.md), exact blob 528af70f7f18e034bfd00d1830594458a82ff448. The stronger current upper bound E<0.48208 from Agent59 is unaffected. My independently derived [upper certificate](normalized-pinching-obstruction-agent8.md) at E<0.4821 is complementary corroboration of that obstruction mechanism, not a stronger result. This is not a complete classification and adds no original count.

The decisive new ingredient is an integrated support-gap identity: a positive gap against the low-radius part of the curve follows from Wirtinger's inequality, even if the radius oscillates arbitrarily rapidly. A first-zero argument for the signed equilibrium then bootstraps the resulting mass lower bound. Unlike perturbing a uniformly positive fixed power in supremum norm, this uses the constant distance potential itself to control the moment ratios.

## 1. Kernel, rolling disks and normalized diameter

Normalize the perimeter to 2pi, and parametrize by outward normal angle s in the angular circle. Put u(s)=(cos s,sin s), tau(s)=u'(s), and x'(s)=rho(s)tau(s). Suppose

    1/2 < r < 1 < R,   2r <= R < 4r,
    r <= rho(s) <= R,   integral rho = 2pi,   integral rho*tau = 0.

Write D(s,t)=|x(t)-x(s)| and a(s,t)=-u(s) dot (x(t)-x(s))/D(s,t)^2 for distinct angles. All integrals below use unnormalized angular Lebesgue measure unless integrating a measure nu.

For each fixed s, define the support gap of the inner tangent disk centered at c_s=x(s)-r*u(s):

    g_s(t)=u(t) dot (x(t)-c_s)-r.

As proved in the [sharp-ratio manuscript](sharp-curvature-ratio-agent45.md), on the shortest signed angular arc from s to t this equals integral_s^t (rho(v)-r) sin(t-v) dv and is nonnegative. The analogous support gap for the outer disk of radius R is nonpositive. Comparison of squared distances to the two disk centers gives

    1/(2R) <= a <= 1/(2r).

The chord separation satisfies D>=2r sin(|t-s|/2) for the shortest angular difference: project x(t)-x(s) onto the midpoint tangent in the appropriate orientation and use rho>=r. Also D<=R |t-s|.

We use a sharper bound on the diameter than half the perimeter. For any direction u(t), the width of the body is

    w(t)= integral_(t-pi)^t rho(v) sin(t-v) dv.

Put h=rho-r>=0. Closure gives integral h*sin(t-v)=0 over the full angular circle. Therefore the positive-half-sine integral of h equals half the integral of h*|sin(t-v)| and is at most pi(1-r). Hence w(t)<=2r+pi(1-r) for every direction. Any chord projects onto its own direction with length at most that width. Thus D<=d_*:=2r+pi(1-r).

In unit-speed arclength x, the distributional second derivative of distance to a source point has a jump contribution 2 delta_source and an ordinary part D a(a-k). This follows by direct differentiation, and the ordinary part extends continuously by zero to the diagonal using the rolling bounds. Therefore a finite signed mass-one constant-distance-potential measure nu is necessarily given by a continuous angular density f, satisfying

    f(s)= integral P(s,t) dnu(t),
    P(s,t)= H(s,t)-rho(s) J(s,t),
    H=D*a/2,   J=D*a^2/2.

Conversely, an angular probability with this equation has constant potential, since the periodic arclength second derivative of its potential vanishes. The column integrals of P equal 1 by the same distributional identity. These statements also hold for signed mass-one measures. Put

    l(s)=2r-rho(s)=r-h(s),
    Q(s,t)=H(s,t)-2r J(s,t)>=0,
    P=Q+l J.

The functions H,J,Q are continuous including the zero diagonal.

## 2. A support-gap identity and a positive integral bound

Let p(t)=u(t) dot x(t) denote the support function. Then p'=tau dot x and p''=rho-p, since x'=rho tau. Consequently g_s''+g_s=h, and integrating on the circle yields mean(g_s)=mean(h)=1-r. By periodic Wirtinger's inequality on g_s minus its mean,

    integral g_s h = integral (g_s^2-(g_s')^2)
                   <= 2pi(1-r)^2.

This applies to continuous rho: the support function and g_s are C², so integration by parts is justified. In particular with l_+=max(l,0) and c=(1-r)(2r-1)>0,

    integral g_s*l_+ >= integral g_s*(r-h) >= 2pi*c.          (1)

The first inequality uses g_s>=0, not a signed multiplication of a lower kernel bound. Also l_+<=r, and convexity of the piecewise-linear function rho -> (2r-rho)_+ bounds it above by the line through its endpoint values r and 0 on [r,R]. Hence, putting ell=r(R-1)/(R-r),

    integral l_+ <= 2pi*ell.

Cauchy-Schwarz for the positive measure l_+ dt gives

    integral g_s^2*l_+ >= (integral g_s*l_+)^2 / (integral l_+)
                        >= 2pi*c^2/ell.                     (2)

The disk-center radial excess identity is

    D^2(1-2r*a)=|x(t)-c_s|^2-r^2 >= 2r*g_s(t)+g_s(t)^2,

because the projection of x(t)-c_s onto u(t) is r+g_s(t)>0. Since a>=1/(2R) and D<=d_*,

    Q(s,t) = D*a*(1-2r*a)/2 >= (2r*g_s(t)+g_s(t)^2)/(4R*d_*).

The inequality holds also at the diagonal by continuity. Combining (1)-(2) proves the uniform integrated lower bound

    integral Q(s,t)*l_+(t)dt >= A_*,
    A_* = pi*(2r*c+c^2/ell)/(2R*d_*).                        (3)

This depends only on radius bounds and normalization. No regularity modulus or partition of the high/low-radius regions is needed.

## 3. Probability equilibria are uniformly separated from a first zero

Suppose a probability equilibrium exists, with density f>=0 and constant distance potential U>0. Write Hnu,Jnu,Qnu for the corresponding kernel integrals against nu=f dt. The rolling inequalities and constant potential imply, for every y,

    Jnu(y)>=U/(8R^2),
    Hnu(y)^2 <= (U/2)*Jnu(y),                               (4)

the second by Cauchy-Schwarz with measure D(y,t)dnu(t). Put q=min_y Qnu(y)/U>=0. On the set l>0 the density equation and (4) yield

    f(y)>=U*(q+l(y)/(8R^2)).

Since f>=0 everywhere, Q>=0, and l_+<=r, for every s we get

    Qnu(s)/U >= (1/(8R^2))*integral Q(s,y)l_+(y)dy
                   +q*integral_(l>0) Q(s,y)dy
               >= A/(8R^2) + q*A/r,

where any 0<A<=A_* with A<r can be used. Taking the minimum proves

    q >= A/[8R^2*(1-A/r)].                                  (5)

For l(y)>=0, f(y)>=qU. For l(y)<0, the fact f>=0 implies Hnu(y)>=rho(y)Jnu(y); the second inequality (4) then gives Jnu(y)<=U/(2rho(y)^2). Thus

    f(y)/U >= q - (rho(y)-2r)/(2rho(y)^2)
             >= q - (R-2r)/(2R^2),

because the last ratio is increasing on [2r,R] when R<4r. Combining with (5), EVERY probability equilibrium satisfies the uniform bound

    f(y)/U >= A/[8R^2*(1-A/r)] - (R-2r)/(2R^2).               (6)

In particular, if

    R-2r < A/[4*(1-A/r)],                                   (7)

then a probability equilibrium cannot have a zero at any point. Notice the use of both the nonnegative sign and the constant potential in this estimate. A rough one-step bound for arbitrary probability inputs would not give (7).

## 4. Continuation from the circle (existence, not merely conditional positivity)

For the desired rho define rho_v=1+v(rho-1), 0<=v<=1. It stays in [r,R], retains mean 1 and closure. Define x_v by integrating rho_v*tau from the same starting point. Each curve is closed, regular, C² in arclength and embedded strictly convex: for distinct angles the projection onto the first outward normal of the signed shortest-arc chord is strictly negative. Thus each outward direction exposes its own unique point of the convex hull; every boundary point has a support direction, hence lies on the curve.

For each v, its angular kernel P_v is continuous, compact as an operator C(circle)->C(circle), and mass-preserving. The kernels depend continuously on v in uniform norm: off any diagonal neighborhood the chord has the uniform positive lower bound above and x_v, rho_v vary uniformly; on that neighborhood H,J are uniformly small by the rolling bounds and D<=R*angular separation.

We give an elementary strict-negative-type justification of the required Fredholm invertibility. For a finite signed compactly supported real measure eta on R of mass zero, the distance energy is -2*integral F_eta(z)^2 dz, where F_eta is its cumulative function. This follows by representing |s-t| as the integral of the squared difference of the two half-line indicators and applying Fubini; the constant-mass terms vanish. Hence equality implies eta=0. In the plane, |x-y|=(1/4)*integral_0^(2pi) |(x-y) dot u(t)|dt. For a signed zero-mass measure mu of zero distance energy the projected measures therefore vanish for almost every direction. All projected polynomial moments vanish for those directions and, by continuity in the direction, for every direction. Expanding (x dot u)^n gives all homogeneous polynomial moments of mu equal to zero (the polynomial vanishes identically by homogeneity). Polynomial density on its compact support gives mu=0. This proves strict conditional negative definiteness without requiring a positive equilibrium.

Define Pi f=(integral f)/(2pi), the constant function. The operator I-P_v+Pi on C(circle) is identity plus compact. If a function is in its kernel, integrating gives integral f=0, then P_v f=f. The distributional identity above makes its associated signed measure have constant potential; its energy is zero because its mass is zero. Strict negative type gives f=0. The Fredholm alternative now implies invertibility. Therefore

    f_v=(I-P_v+Pi)^(-1)(1/(2pi))

is a unique signed mass-one fixed density. By continuity of the operator family and of inversion on invertible bounded operators, v -> f_v is continuous in uniform norm. At v=0 rotational symmetry and uniqueness give f_0=1/(2pi). If positivity ever failed, there would be a first v with min f_v=0 and f_v>=0. This is a probability equilibrium, contradicting (6) whenever (7) holds. Thus all f_v are strictly positive. Signed uniqueness also shows probability uniqueness.

Moreover U>=diam/2 by the triangle inequality. Here diam>=2, since the mean of the width over a half-circle is 2 (integrate p''+p=rho), so U>=1. Equation (6) therefore gives an explicit uniform positive lower bound for the angular density, and dividing by rho<=R gives an arclength-density bound after the normalization L=2pi. This proves existence and the quantitative statement.

## 5. Exact normalized constant

For e=427/1250, take r=1/(1+e)=1250/1677, R=1/(1-e)=1250/823. All the assumptions on r,R hold. In (3) use the rational lower estimate pi>157/50 and upper diameter estimate pi<22/7:

    d_bar=2r+(22/7)(1-r)=3842/1677,
    ell=r(R-1)/(R-r)=1/2,
    c=(1-r)(2r-1)=351421/2812329,
    A=(157/50)*(2r*c+c^2/ell)/(2R*d_bar)
     =111142520164332601/1132495710386625000.

Here 0<A<r and A<=A_*. The exact margin in (7) is

    A/[4*(1-A/r)] - (R-2r)
       =361774325779983216875/2023318557725026756990458 >0.

The [small rational checker](pinching-lower-agent8.py) verifies the comparisons, plus the resulting explicit density bound. In particular e=0.3416 is safe. Since all inequalities are strict and the constants continuous, a slightly larger tolerance is also safe, but we state the simple checked rational endpoint.

The proof is analytic except for these elementary rational comparisons. It uses no numerical quadrature, no discretization or approximation of the equilibrium, and no differentiability of rho beyond continuity. This does not resolve the exact E; improving the positive integral estimate (3) or combining it with a better bound for the weighted moments in (4) is a concrete route to further progress. The sharp ratio result of Agent45 and Agent59's independent refinement are credited. Scoped source priority beyond the frozen original and repository comparisons remains to be reviewed; no new complete-original count.
