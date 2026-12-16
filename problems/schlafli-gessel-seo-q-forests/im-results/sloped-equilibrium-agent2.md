# Near-unit Stieltjes theorem through z=93/100: a sloped equilibrium contour

Agent 2, 2026-12-05, issue #1169. New author-level analytic/outward-certified partial theorem; independent mathematical review and external priority pending.

**Theorem.** There exist s0,epsilon0>0 such that for q=exp(s), 0<s<=s0, |rho|<=epsilon0, 0<K<=1+rho, the entire interval 0<=z<=93/100 is Stieltjes, with both normalized infinite Hankel operators coercive. The coordinates and moments are exactly those of [the equilibrium-potential theorem through 87/100](equilibrium-near-unit-agent2.md).

This extends 87/100 to 93/100 (and 39/50 to 93/100 in this incarnation). The new ingredient is a contour with increasing height, allowing the cutoff to approach the real turning point without losing the uniform vertical quadratic bound. No claim is made about the exact limiting frontier, all mixed parameters, or explicit widths s0,epsilon0.

## 1. Parameters and contours

Use the pure phase Phi(t)=t^2+t log(1+z exp(-t)). On .87<=z<=.93 choose T(z) to be the continuous piecewise affine interpolation of the exact rational knots

    z: .870   .880   .890   .900   .910   .920   .925   .930
    T: -1.865 -1.898 -1.935 -1.976 -2.023 -2.080 -2.116 -2.163

Set

    t0=T(z)-.02, a_r=.136-1.1(z-.87),
    xi0=Phi'(t0), ell=Phi'(T), U(x)=t0+(-a_r-t0)x,
    Y(x)=.4+1.1x, 0<=x<=1.

Here a_r is the positive real-part magnitude of the right contour, not the equilibrium support endpoint a=exp(ell). The saddle contour for t0<=t<-a_r begins with the vertical segment from t-iY(x_t) to t+iY(x_t), x_t=(t-t0)/(-a_r-t0); its upper connector is U(x)+iY(x), x_t<=x<=1, and its upper ray is -a_r+iy, y>=1.5; take the conjugate lower connector and ray. For t>=-a_r use the entire vertical line at t. These curves are piecewise smooth, uniformly bounded in their finite portions, and deform to the original imaginary-axis contour in the zero-free local strip |Im t|<=1.5<pi/2 together with the right half-plane z exp(-Re t)<.998. The same enlarged domains are available for the finite-s perturbation of the earlier theorem.

The cutoff now reaches -2.183, so the former sufficient condition t0>-2 is replaced by the exact condition 2+t0*r(t0)>0, where r(t)=z exp(-t)/(1+z exp(-t)). It is checked at the worst z=.93 and t0=-2.183; for negative t, t*r(t) increases in t and decreases in z. Thus Phi''(t)=(1-r(t))(2+t*r(t)) is uniformly bounded below on the real saddle domain (and tends uniformly to 2 on the right). The equilibrium construction in section 1 of the earlier theorem requires only this strict convexity and the quadratic right asymptotics. Consequently it applies without modification.

## 2. Analytic monotonicities and root certificate

For B=z exp(-T), E=exp(v), l_v=E/(B+E), l_0=1/(B+1), use

    d_z(v)=Phi'(T+v)-Phi'(T)
          =log(1+(E-1)/(1+B))+T(l_v-l_0)+v*l_v.

It is increasing in v>=0. We prove it is decreasing in z even though T may be less than -2. Let Delta=l_v-l_0>=0. At fixed B,v the partial derivative in T is Delta. At fixed T,v the derivative in log B is

    -Delta + T*Delta*(l_v+l_0-1)-v*l_v*(1-l_v).

If l_v+l_0>=1 this is nonpositive. Otherwise let h=1-l_v-l_0. Since Delta=integral_0^v l_y(1-l_y)dy<=v*l_v, one has v*l_v*(1-l_v)>=h*Delta. Thus the derivative is bounded by [-1+(|T|-1)h]*Delta, which is negative for v>0: the worst bound (2.163-1)*(1-2/(1+.93 exp(2.163)))<1 is checked outward. T decreases and B increases in z, proving the claim throughout all knots.

The support gap ell-xi0=integral_{T-.02}^T Phi''(t)dt decreases in z: on this negative interval the derivative of (1-r)(2+tr) in r is -2+t(1-2r)<0 since the worst |t|*(2r-1)<2; also the t derivative is (1-r)r(3+t(2r-1))>0 since |t|<3. The interval translates left as z increases.

By the equilibrium identity (8) of the previous paper,

    H(0)=T+(2/pi) integral_0^infty asin(exp(-d_z(v)/2))dv.

For v>=16, t=T+v>=13.837, Phi'(t)>=2t-1 (t*z*exp(-t)<1), and Phi'(T)<=log(z+exp(T))<.1. Hence d_z(v)>=2v-5.5 and the normalized integral tail is <=exp(2.75-16). On the four slabs [.87,.90], [.90,.92], [.92,.925], [.925,.93], subdivide z with widths .0002,.0001,.0001,.00005, respectively. All knots are cell boundaries. On each cell use T(z_l) and d_{z_h}(v); use the decreasing-integrand left Riemann sum on [0,5] with width 1/5000, [5,10] with width 1/1000, and [10,16] with width 1/100. There are exactly 30600 cells per z interval. The rigorous results are H(0)<-0.00005 and ell-xi0>0.0001 throughout. By (7) of the earlier theorem, a positive uniform equilibrium reference gap follows, before any contour estimate.

## 3. Equilibrium left penalties

For u>=0, let Q_z(u)=-W'(xi0-u), where W is the equilibrium potential, and Pi_z(alpha)=integral_0^infty (Q_z(u)-alpha)_+du. The exact formula (9) of the earlier theorem is

    Q_z(u)=(2/pi) integral_0^infty atan((1-c)sqrt(b)/(b+c)) dv,
    c=sqrt(1-exp(-ell+xi0-u)), b=exp(d_z(v))-1.

Use the same unimodality in b (maximum at b=c) and decrease in c. On each slab the established monotonicity of d_z(v) and ell-xi0 supplies common rigorous lower and upper b and lower c on every v cell of width 1/200 on [0,16]. The tail is bounded by the same exp(2.75-16), since atan((1-c)sqrt(b)/(b+c))<=atan(1/sqrt(b))=asin(exp(-d_z(v)/2)). This yields upper bounds Q_z(i/200) at i=0,...,600. Since Q_z is decreasing, successive minima preserve the bounds. All slabs satisfy Q_z(3)<min a_r and Q_z(0)<min(-t0)-.01. For every alpha>=min a_r the integral defining Pi_z is thus bounded by the 600-term left sum of positive parts of these upper bounds, and the left vertical penalty is zero with uniform reserve.

## 4. Sloped-contour estimates

Write h=|y|/2, R=(w-1)/(w+1), k=1-R^2, w=z exp(-t). The vertical difference normalized by y^2, including its limit at zero, is

    -1/2+(-t)*[-log(1-k sin^2 h)]/(8h^2)+atan(R tan h)/(2h).

On each box z,x use the worst A_max=-lower(U(x)), R_max=(z_h exp(A_max)-1)/(z_h exp(A_max)+1), and h<=H=upper(Y(x)/2). The expression increases in -t at fixed R. Its derivative in R at -t=A_max has sign of 2h cos h-A_max R sin h, positive when 2cos H>A_max R_max. Check this and R_max>0 before evaluating the scalar expression at A_max,R_max. On each of 80 subdivisions of [0,H], use the decreasing sinc(h)^2, increasing function -log(1-v)/v, and increasing atan(R_max tan h)/h as in the previous proof. These yield an upper bound < -0.0005 throughout all accepted z,x boxes. The subdivision is over closed boxes covering the entire segment parameter x, not a sample of saddles.

The global right damping is unchanged: z exp(a_r(z)) has maximum at z=10/11, outward upper <.998. The earlier global proof using tan(1.4)<6 and the bound E<=log999 beyond 2.8 gives real vertical difference <=-y^2/4 for t>=-a_r. The stronger sufficient constants are checked using a_r<=.136.

For the moving connectors let

    D(u,y)=Re Phi(u+iy)-Phi(t0)-(u-t0)xi0.

Use exact expression (10) of the earlier theorem, now with A=-t0 and y=Y(x). To avoid dependency cancellation in thin boxes, bound D as a function of z,x by its outward center value plus interval gradient times coordinate differences. Here are the explicit derivatives used, so the replay need not rely on symbolic differentiation software. Put w=z exp(-u), L=(1/2)log(1+2w cos y+w^2), theta=atan(w sin y/(1+w cos y)), and

    rr=(w cos y+w^2)/(1+2w cos y+w^2),
    ri=-w sin y/(1+2w cos y+w^2),
    pr=2u+L-u*rr+y*ri,
    pi=2y-theta-u*ri-y*rr.

Then pr+i*pi=Phi'(u+iy). With t=t0, r0=r(t), p0=Phi'(t), T'=constant within a knot interval, u_z=T'*(1-x)+1.1*x, the derivatives are

    D_z=(u*rr-y*ri-t*r0)/z+(pr-p0)*u_z
        -(u-t)*[r0/z*(1-t*(1-r0))+(1-r0)*(2+t*r0)*T'],
    D_x=(pr-p0)*(-a_r-t)-1.1*pi.

These follow by differentiating the tangent difference and using partial_z Phi(t)=t*r(t)/z, with the complex continuation of r on the sloped curve. Convexity of the rectangular cells permits the integral mean-value enclosure. Add the upper bound for Pi_z(-upper(u)) and bisect until every box passes

    D(U(x),Y(x))+Pi_z(-U(x)) < -0.00005.

The right ray at y=1.5 inherits this bound. For 1.5<=y<=2 the right vertical difference is decreasing: with E=log((1+w)/|1+w exp(iy)|), theta as above, theta<=y/2, theta'<=1/2 and E'<=tan(y/2)/2<=y/2. For y>=2, the certificate gives D(-a_r,0)+Pi_z(a_r)<.99, so global damping gives at most .99-y^2/4<=-.01, with quadratic decay. Reflection gives the lower ray.

For a real saddle t>=t0 on the finite connector domain, the tangent difference relative to t is no greater than the tangent difference relative to t0, since for fixed u>=t the derivative in t of the difference is -(u-t)Phi''(t)<=0. The sloped curve is traversed only for u>=t, so the same strict connector margin is applicable to every saddle.

## 5. Reproducible outward certificate

Replay [check-sloped-equilibrium-agent2.cpp](../sims/check-sloped-equilibrium-agent2.cpp), author blob f06f4bd2cd414422296ed11da461e4baabdc54b5. It includes the earlier [equilibrium checker](../sims/check-equilibrium-near-unit-agent2.cpp) solely to reuse its interval arithmetic, rational constants and MPFR-directed functions. On a system with g++, MPFR/GMP headers and libraries:

    g++ -O3 -std=c++17 -frounding-math -ffp-contract=off check-sloped-equilibrium-agent2.cpp -lmpfr -lgmp -o check
    for i in 0 1 2 3; do ./check root "$i" && ./check contour "$i" || exit; done

No fast-math. All basic operations are widened outward by nextafter. The root sums accelerate exp with convex chord upper bounds on a 1/4096 exact binary grid, and asin with convex tangent lower bounds on a 1/16384 exact binary grid using asin(x)=pi/2-2 asin(sqrt((1-x)/2)). The table values, derivatives and square roots are MPFR-directed. Grid selection is exact scaling by powers of two and floor; the relevant chord coefficients are nonnegative, the tangent displacement is nonnegative, and directed interval operations enclose the evaluation. Thus no ordinary libm approximation is used in acceptance inequalities. Remaining transcendental evaluations use the earlier MPFR interval functions. As for the earlier checker, local compilation used standard MPFR ABI declarations because the development header was absent.

All eight replays passed. The following reported endpoints are rounded for display; acceptance inequalities use actual outward values.

| slab | z root cells | H upper | edge lower | Q(0) upper | Q(3) upper | vertical boxes | vertical upper | sloped boxes | sloped upper | ray boxes | ray G+Pi upper |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| .87-.90 |150|-.00109113339278|.000732530186349|1.82930112742|.0234963220999|6|-.00731407877838|2554|-.000052149998825|9|.988461634182|
| .90-.92 |200|-.000582745876154|.000373824471707|1.95523628567|.0237629542265|5|-.00362694668056|2823|-.0000555264284668|20|.987323220462|
| .92-.925|50|-.000185648686968|.000267187428493|1.99687220418|.0233880113366|3|-.0016393733783|1132|-.0000501176691066|8|.985044284378|
| .925-.93|100|-.0000872066856476|.000139611733783|2.06708347202|.0235425358611|5|-.000865615429017|1771|-.000051372365645|17|.989816649833|

Maximum right w upper .997692486607; 15,300,000 root integrand cells and 4*601*3200 penalty-integrand cells; 8280 closed sloped parameter boxes. The exact accepted margins are uniform on the full compact band.

## 6. Passage to infinite Hankel positivity

Apply the equilibrium construction, scale the density by 1+epsilon for a small fixed epsilon>0, and reserve a small slope delta>0. The strict reference gap, left zero penalty and all connector/ray gaps persist under this change, by the compactness argument in section 5 of the previous paper. The local and right vertical gaps are also uniform. The exact interpolation M_s(t)=b(t) exp(Phi_s(t)/s), its normal convergence and O(|rho|) perturbation with derivatives hold on the zero-free domain described in section 1. The perturbation is uniform in z, including knot boundaries, as the real cutoff and sloped finite curves vary continuously. Choose |rho| sufficiently small so all required inequalities survive.

Use the all-degree inversion and quantile interpolation argument of section 6 of the earlier theorem. Only the contour geometry changes: the finite connector integrals are now along the straight sloped segment of uniformly bounded length, with the same uniform strict gap; the local vertical height is at least .4, so the uniform saddle expansion remains valid; the right rays retain the quadratic majorant. In the bound for x<=xi_s, the reserved slope yields the identical integrable exponential factor. All saddle, far-tail, and quantile-product estimates are otherwise literally unchanged. Thus the signed negative left mass is absorbed by the positive right mass for every polynomial degree, in both Hankel forms, and the positive normalized operator lower bound follows. The interpolated mass at n=0 is 1/(1+rho+z); increase it to 1/K by a nonnegative atom at zero. This proves the claimed Stieltjes positivity and coercivity on .87<=z<=.93 for sufficiently small s,|rho|. Combine with the previous theorem on [0,.87] using the smaller neighborhood.

## 7. Next mathematical barrier

The sloped contour removes the fixed-height limitation, but the equilibrium support edge must still lie on the convex real saddle branch. Near .93, H(0) and the edge gap become very small, suggesting that the next useful question is whether H(0) can remain negative before the real turning point Phi''=0. This can be investigated by an explicit one-dimensional turning-point integral. The present theorem is a lower bound, not a proof of failure above .93.
